/* Build with the command in README.md. This loads only the Rust reconstruction. */
#include "nvidia_userspace_re.h"
#include <assert.h>
#include <stdio.h>
#include <string.h>

int main(void) {
    char version[64] = {0};
    const char *name = NULL, *message = NULL;
    int32_t cuda_version = 0;
    uint32_t nvenc_version = 0, opticalflow_version = 0;
    assert(nvmlSystemGetNVMLVersion(version, sizeof version) == 0);
    assert(strcmp(version, "13.595.99.02") == 0);
    assert(cuGetErrorName(1, &name) == 0);
    assert(cuGetErrorString(1, &message) == 0);
    assert(cuDriverGetVersion(&cuda_version) == 0);
    assert(NvEncodeAPIGetMaxSupportedVersion(&nvenc_version) == 0);
    assert(NvOFGetMaxSupportedApiVersion(&opticalflow_version) == 0);
    printf("NVML: %s; error 2: %s\n", version, nvmlErrorString(2));
    printf("CUDA driver interface: %d; error 1: %s (%s)\n", cuda_version, name, message);
    printf("NVENC packed version: 0x%x; optical flow packed version: 0x%x\n", nvenc_version, opticalflow_version);
    name = (const char *)1;
    assert(cuGetErrorName(-1, &name) == 1 && name == NULL);
    assert(cuGetErrorName(0, NULL) == 1);
    assert(nvmlSystemGetNVMLVersion(NULL, 0) == 2);
    assert(_nv028tls() == 0);
    _nv021tls();
    assert(_nv028tls() == 1);
    assert(_nv023tls("595.99.02") == NULL);
    assert(strcmp(_nv023tls(NULL), "595.99.02") == 0);
    return 0;
}
