/* Owned-process observation shim. It forwards each ioctl unchanged and copies
 * bounded NVIDIA arguments before/after using process_vm_readv on itself.
 * Never inject into an unrelated process or load this globally. */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <sys/uio.h>
#include <unistd.h>

#define CAP 4096
static size_t copy_memory(void *out, const void *source, size_t size) {
    if (!source || !size) return 0;
    if (size > CAP) size = CAP;
    struct iovec local = {out, size}, remote = {(void *)source, size};
    long count = syscall(SYS_process_vm_readv, getpid(), &local, 1, &remote, 1, 0);
    return count < 0 ? 0 : (size_t)count;
}
static void emit(const char *line, size_t length) {
    const char *path = getenv("NVRS_IOCTL_TRACE");
    if (!path) return;
    int fd = (int)syscall(SYS_openat, AT_FDCWD, path, O_WRONLY|O_APPEND|O_CLOEXEC, 0600);
    if (fd >= 0) { (void)syscall(SYS_write, fd, line, length); (void)syscall(SYS_close, fd); }
}
void nvrs_trace_mark(const char *stage) {
    int error = errno;
    char line[160];
    size_t length = (size_t)snprintf(line, sizeof line, "{\"stage\":\"%.80s\"}\n", stage);
    emit(line, length); errno = error;
}
static char *hex(char *out, const unsigned char *data, size_t count) {
    static const char digits[] = "0123456789abcdef";
    for (size_t i = 0; i < count; ++i) {
        *out++ = digits[data[i] >> 4]; *out++ = digits[data[i] & 15];
    }
    return out;
}
int ioctl(int fd, unsigned long request, ...) {
    va_list args; va_start(args, request);
    void *argument = va_arg(args, void *); va_end(args);
    if (_IOC_TYPE(request) != 'F') return (int)syscall(SYS_ioctl, fd, request, argument);
    unsigned char before[CAP], after[CAP], payload_before[CAP], payload_after[CAP];
    size_t declared = _IOC_SIZE(request), nb = copy_memory(before, argument, declared);
    uint64_t pointer = 0; uint32_t size = 0;
    unsigned nr = _IOC_NR(request);
    if (nr == 0x2a && nb == 32) {
        memcpy(&pointer, before + 16, 8); memcpy(&size, before + 24, 4);
    } else if (nr == 0x2b && (nb == 32 || nb == 48)) {
        memcpy(&pointer, before + 16, 8); memcpy(&size, before + (nb == 48 ? 32 : 24), 4);
    }
    uint32_t declared_payload_size = size;
    if (nr == 0x2b && nb >= 16 && size == 0 && pointer) {
        uint32_t object_class; memcpy(&object_class, before + 12, 4);
        if (object_class == 0x80) size = 56;
        else if (object_class == 0x2080 || object_class == 0x2081) size = 4;
    }
    size_t npb = copy_memory(payload_before, (void *)(uintptr_t)pointer, size);
    int result = (int)syscall(SYS_ioctl, fd, request, argument), error = errno;
    size_t na = copy_memory(after, argument, declared);
    size_t npa = copy_memory(payload_after, (void *)(uintptr_t)pointer, size);
    char line[CAP * 8 + 1024], *cursor = line;
    cursor += sprintf(cursor, "{\"fd\":%d,\"request\":%lu,\"nr\":%u,\"declared_size\":%zu,\"payload_declared_size\":%u,\"payload_capture_size\":%u,\"return\":%d,\"errno\":%d,\"before\":\"", fd, request, nr, declared, declared_payload_size, size, result, result < 0 ? error : 0);
    cursor = hex(cursor, before, nb); cursor += sprintf(cursor, "\",\"after\":\"");
    cursor = hex(cursor, after, na); cursor += sprintf(cursor, "\",\"payload_before\":\"");
    cursor = hex(cursor, payload_before, npb); cursor += sprintf(cursor, "\",\"payload_after\":\"");
    cursor = hex(cursor, payload_after, npa); cursor += sprintf(cursor, "\"}\n");
    emit(line, (size_t)(cursor - line)); errno = error;
    return result;
}
