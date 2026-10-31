#ifndef NVIDIA_USERSPACE_RE_H
#define NVIDIA_USERSPACE_RE_H
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Reconstructed stateless APIs from NVIDIA 595.99.02. This is a partial API. */
const char *nvmlErrorString(int32_t code);
int32_t nvmlSystemGetNVMLVersion(char *buffer, uint32_t length);
int32_t cuGetErrorName(int32_t code, const char **output);
int32_t cuGetErrorString(int32_t code, const char **output);
int32_t cuDriverGetVersion(int32_t *output);
int32_t NvEncodeAPIGetMaxSupportedVersion(uint32_t *output);
int32_t NvOFGetMaxSupportedApiVersion(uint32_t *output);

/* Independent scalar helpers only; ELF TLS data/dispatch ABI is not provided. */
const char *_nv023tls(const char *version);
void _nv021tls(void);
uint32_t _nv028tls(void);

/* Project-specific test entry point for a recovered internal NVENC helper. */
uint32_t nvrsNvencDecodeApiVersion(uint32_t packed, uint32_t *encoding_accepted);

#ifdef __cplusplus
}
#endif
#endif
