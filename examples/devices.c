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
    }
    result = 0;
finish:
    if (check(nvmlShutdown(), "shutdown")) result = 1;
    return result;
}
