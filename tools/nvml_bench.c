/* Native timing loop: dlopen only the explicitly selected NVML implementation.
 * No Python/ctypes call overhead in timed loops. No GPU settings are changed. */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <inttypes.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include "nvidia_userspace_re.h"

typedef struct {
    int32_t (*init)(void), (*shutdown)(void);
    const char *(*error)(int32_t);
    int32_t (*nvml_version)(char *, uint32_t), (*driver_version)(char *, uint32_t);
    int32_t (*count)(uint32_t *), (*by_index)(uint32_t, nvmlDevice_t *);
    int32_t (*by_uuid)(const char *, nvmlDevice_t *), (*by_pci)(const char *, nvmlDevice_t *);
    int32_t (*name)(nvmlDevice_t, char *, uint32_t), (*uuid)(nvmlDevice_t, char *, uint32_t);
    int32_t (*vbios)(nvmlDevice_t, char *, uint32_t), (*pci)(nvmlDevice_t, nvmlPciInfo_t *);
    int32_t (*index)(nvmlDevice_t, uint32_t *), (*minor)(nvmlDevice_t, uint32_t *);
    int32_t (*process_name)(uint32_t, char *, uint32_t);
} Api;

static Api api;
static nvmlDevice_t device, found;
static uint32_t word, device_index, fixture_pid;
static char buffer[4096], gpu_uuid[96], gpu_name[128], bus_id[32];
static nvmlPciInfo_t pci;
static const char *error_string;

static uint64_t now(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC_RAW, &t)) { perror("clock_gettime"); exit(1); }
    return (uint64_t)t.tv_sec * UINT64_C(1000000000) + (uint64_t)t.tv_nsec;
}

static void string_json(const char *value) {
    putchar('"');
    for (const unsigned char *p = (const unsigned char *)value; *p; ++p) {
        if (*p == '"' || *p == '\\') printf("\\%c", *p);
        else if (*p < 32 || *p >= 127) printf("\\u%04x", *p);
        else putchar(*p);
    }
    putchar('"');
}

static void check(int32_t status, const char *operation) {
    if (status) {
        fprintf(stderr, "%s failed: %s (%d)\n", operation, api.error(status), status);
        exit(1);
    }
}

/* Each timed iteration includes the same native harness dispatch and status
 * branch. Raw times include that overhead; it is never subtracted or hidden. */
static int32_t invoke(int test) {
    switch (test) {
    case 0: error_string = api.error(2); return error_string ? 0 : -1;
    case 1: return api.nvml_version(buffer, sizeof buffer);
    case 2: return api.driver_version(buffer, sizeof buffer);
    case 3: return api.count(&word);
    case 4: return api.by_index(device_index, &found);
    case 5: return api.by_uuid(gpu_uuid, &found);
    case 6: return api.by_pci(bus_id, &found);
    case 7: return api.name(device, buffer, sizeof buffer);
    case 8: return api.uuid(device, buffer, sizeof buffer);
    case 9: return api.vbios(device, buffer, sizeof buffer);
    case 10: return api.pci(device, &pci);
    case 11: return api.index(device, &word);
    case 12: return api.minor(device, &word);
    case 13: return api.process_name(fixture_pid, buffer, sizeof buffer);
    case 14: {
        int32_t status = api.init();
        return status ? status : api.shutdown();
    }
    default: return -1;
    }
}

static uint64_t batch(int test, uint64_t iterations) {
    uint64_t start = now();
    for (uint64_t i = 0; i < iterations; ++i) {
        int32_t status = invoke(test);
        if (status) check(status, "timed call");
    }
    return now() - start;
}

static void result_json(int test) {
    switch (test) {
    case 0: string_json(error_string); break;
    case 1: case 2: case 7: case 8: case 9: case 13: string_json(buffer); break;
    case 3: case 11: case 12: printf("%u", word); break;
    case 4: case 5: case 6: {
        char value[96] = {0};
        check(api.uuid(found, value, sizeof value), "lookup UUID validation");
        string_json(value); break;
    }
    case 10:
        printf("{\"bus_id\":"); string_json(pci.busId);
        printf(",\"domain\":%u,\"bus\":%u,\"device\":%u,\"device_id\":%u,\"subsystem_id\":%u}",
               pci.domain, pci.bus, pci.device, pci.pciDeviceId, pci.pciSubSystemId);
        break;
    case 14: printf("0"); break;
    }
}

static unsigned number(const char *text, unsigned low, unsigned high) {
    char *end;
    unsigned long value = strtoul(text, &end, 10);
    if (!*text || *end || value < low || value > high) {
        fprintf(stderr, "invalid numeric argument: %s\n", text); exit(2);
    }
    return (unsigned)value;
}

int main(int argc, char **argv) {
    if (argc != 7) {
        fprintf(stderr, "usage: helper LIBRARY SAMPLES SAMPLE_MS WARMUP_MS GPU_INDEX FIXTURE_PID\n");
        return 2;
    }
    unsigned samples = number(argv[2], 3, 1000);
    uint64_t target = (uint64_t)number(argv[3], 1, 5000) * 1000000;
    uint64_t warmup = (uint64_t)number(argv[4], 0, 5000) * 1000000;
    device_index = number(argv[5], 0, UINT_MAX);
    fixture_pid = number(argv[6], 1, UINT_MAX);
    void *library = dlopen(argv[1], RTLD_NOW | RTLD_LOCAL);
    if (!library) { fprintf(stderr, "dlopen: %s\n", dlerror()); return 1; }
#define LOAD(field, symbol) do { \
    *(void **)(&api.field) = dlsym(library, symbol); \
    if (!api.field) { fprintf(stderr, "missing required API: %s\n", symbol); return 1; } \
} while (0)
    LOAD(init, "nvmlInit_v2"); LOAD(shutdown, "nvmlShutdown"); LOAD(error, "nvmlErrorString");
    LOAD(nvml_version, "nvmlSystemGetNVMLVersion"); LOAD(driver_version, "nvmlSystemGetDriverVersion");
    LOAD(count, "nvmlDeviceGetCount_v2"); LOAD(by_index, "nvmlDeviceGetHandleByIndex_v2");
    LOAD(by_uuid, "nvmlDeviceGetHandleByUUID"); LOAD(by_pci, "nvmlDeviceGetHandleByPciBusId_v2");
    LOAD(name, "nvmlDeviceGetName"); LOAD(uuid, "nvmlDeviceGetUUID"); LOAD(vbios, "nvmlDeviceGetVbiosVersion");
    LOAD(pci, "nvmlDeviceGetPciInfo_v3"); LOAD(index, "nvmlDeviceGetIndex");
    LOAD(minor, "nvmlDeviceGetMinorNumber"); LOAD(process_name, "nvmlSystemGetProcessName");
#undef LOAD
    Dl_info location;
    if (!dladdr((void *)api.init, &location)) { fprintf(stderr, "dladdr failed\n"); return 1; }
    char resolved[PATH_MAX];
    if (!realpath(location.dli_fname, resolved)) { perror("realpath library"); return 1; }
    uint64_t initial_start = now();
    check(api.init(), "NVML initialization (real NVIDIA device access required)");
    uint64_t initial_ns = now() - initial_start;
    uint32_t count = 0;
    check(api.count(&count), "GPU count");
    if (device_index >= count) { fprintf(stderr, "GPU index %u out of range (count %u)\n", device_index, count); return 1; }
    check(api.by_index(device_index, &device), "GPU index");
    if (!device) { fprintf(stderr, "backend returned a null GPU handle\n"); return 1; }
    check(api.name(device, gpu_name, sizeof gpu_name), "GPU name");
    check(api.uuid(device, gpu_uuid, sizeof gpu_uuid), "GPU UUID");
    check(api.pci(device, &pci), "GPU PCI");
    memcpy(bus_id, pci.busId, sizeof bus_id);
    printf("{\"library\":"); string_json(resolved);
    printf(",\"initial_init_ns\":%" PRIu64 ",\"identity\":{\"gpu_index\":%u,\"gpu_count\":%u,\"name\":", initial_ns, device_index, count);
    string_json(gpu_name); printf(",\"uuid\":"); string_json(gpu_uuid);
    printf(",\"pci_bus_id\":"); string_json(bus_id);
    check(api.driver_version(buffer, sizeof buffer), "driver version");
    printf(",\"driver_version\":"); string_json(buffer);
    printf("},\"benchmarks\":[");
    const char *names[] = {
        "nvmlErrorString", "nvmlSystemGetNVMLVersion", "nvmlSystemGetDriverVersion",
        "nvmlDeviceGetCount_v2", "nvmlDeviceGetHandleByIndex_v2", "nvmlDeviceGetHandleByUUID",
        "nvmlDeviceGetHandleByPciBusId_v2", "nvmlDeviceGetName", "nvmlDeviceGetUUID",
        "nvmlDeviceGetVbiosVersion", "nvmlDeviceGetPciInfo_v3", "nvmlDeviceGetIndex",
        "nvmlDeviceGetMinorNumber", "nvmlSystemGetProcessName", "init_shutdown_cycle"
    };
    for (int test = 0; test < 15; ++test) {
        if (test == 14) check(api.shutdown(), "release query session before lifecycle timing");
        check(invoke(test), names[test]);
        printf("%s{\"name\":", test ? "," : ""); string_json(names[test]);
        printf(",\"unit\":"); string_json(test == 14 ? "ns/cycle" : "ns/call");
        printf(",\"result\":"); result_json(test);
        uint64_t start = now();
        do { (void)batch(test, 64); } while (now() - start < warmup);
        uint64_t iterations = 1, elapsed = 0;
        for (int attempt = 0; attempt < 10; ++attempt) {
            elapsed = batch(test, iterations);
            if (elapsed >= target * 9 / 10 || iterations == 100000000) break;
            double factor = (double)target / (double)(elapsed ? elapsed : 1);
            if (factor < 1.2) factor = 1.2;
            if (factor > 100) factor = 100;
            double proposed = (double)iterations * factor;
            iterations = proposed >= 100000000 ? 100000000 : (uint64_t)proposed + 1;
        }
        printf(",\"iterations_per_sample\":%" PRIu64 ",\"samples_ns_per_operation\":[", iterations);
        for (unsigned sample = 0; sample < samples; ++sample) {
            elapsed = batch(test, iterations);
            printf("%s%.6f", sample ? "," : "", (double)elapsed / (double)iterations);
        }
        printf("]}");
    }
    printf("]}\n");
    dlclose(library);
    return 0;
}
