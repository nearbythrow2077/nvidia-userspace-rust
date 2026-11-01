#include "nvidia_userspace_re.h"
#include <stdio.h>

_Static_assert(sizeof(nvmlPciInfo_t) == 68, "PCI ABI size");

static int check(int32_t status, const char *operation) {
    if (status) fprintf(stderr, "%s: %s (%d)\n", operation, nvmlErrorString(status), status);
    return status;
}

int main(void) {
    uint32_t count = 0;
    int result = 1;
    if (check(nvmlInit_v2(), "initialize")) return result;
    if (check(nvmlDeviceGetCount_v2(&count), "enumerate")) goto finish;
    printf("GPUs: %u\n", count);
    for (uint32_t i = 0; i < count; ++i) {
        nvmlDevice_t device = NULL;
        nvmlPciInfo_t pci = {0};
        char name[128] = {0}, uuid[96] = {0}, vbios[64] = {0};
        if (check(nvmlDeviceGetHandleByIndex_v2(i, &device), "handle") ||
            check(nvmlDeviceGetName(device, name, sizeof name), "name") ||
            check(nvmlDeviceGetUUID(device, uuid, sizeof uuid), "UUID") ||
            check(nvmlDeviceGetVbiosVersion(device, vbios, sizeof vbios), "VBIOS") ||
            check(nvmlDeviceGetPciInfo_v3(device, &pci), "PCI")) goto finish;
        printf("GPU %u: %s\n  UUID: %s\n  PCI: %s\n  VBIOS: %s\n",
               i, name, uuid, pci.busId, vbios);
        nvmlMemory_v2_t memory = {.version = NVML_MEMORY_V2_VERSION};
        nvmlBAR1Memory_t bar1 = {0};
        if (check(nvmlDeviceGetMemoryInfo_v2(device, &memory), "framebuffer memory") ||
            check(nvmlDeviceGetBAR1MemoryInfo(device, &bar1), "BAR1 memory")) goto finish;
        printf("  Framebuffer bytes: total=%llu reserved=%llu free=%llu used=%llu\n"
               "  BAR1 bytes: total=%llu free=%llu used=%llu\n",
               (unsigned long long)memory.total, (unsigned long long)memory.reserved,
               (unsigned long long)memory.free, (unsigned long long)memory.used,
               (unsigned long long)bar1.bar1Total, (unsigned long long)bar1.bar1Free,
               (unsigned long long)bar1.bar1Used);
        uint32_t temperature = 0;
        if (check(nvmlDeviceGetTemperature(device, 0, &temperature), "GPU temperature")) goto finish;
        printf("  GPU temperature: %u C\n", temperature);
        uint32_t pstate = 32;
        if (check(nvmlDeviceGetPerformanceState(device, &pstate), "performance state")) goto finish;
        if (pstate == 32) printf("  Performance state: unknown\n");
        else printf("  Performance state: P%u\n", pstate);
    }
    result = 0;
finish:
    if (check(nvmlShutdown(), "shutdown")) result = 1;
    return result;
}
