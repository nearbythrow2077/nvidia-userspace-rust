/* Synthetic replies confined to an explicitly armed, owned validation child.
 * No synthetic control is sent to the driver. Never preload this globally. */
#define _GNU_SOURCE
#include <stdint.h>
#include <stdarg.h>
#include <sys/syscall.h>
#include <unistd.h>
#include <time.h>
struct control { uint32_t client, object, command, flags; uint64_t params; uint32_t size, status; };
_Static_assert(sizeof(struct control) == 32, "RM control ABI");
static uint32_t active, reply_status, reply_mask, calls, bad_request;
static uint64_t virtual_ns;
static uint32_t fail_count;
void nvrs_pstate_reply(uint32_t enabled, uint32_t status, uint32_t mask) {
    active = enabled; reply_status = status; reply_mask = mask; calls = 0; bad_request = 0; virtual_ns = 0;
    fail_count = UINT32_MAX;
}
void nvrs_pstate_transient(uint32_t count) { fail_count = count; }
uint64_t nvrs_pstate_virtual_ns(void) { return virtual_ns; }
time_t time(time_t *out) {
    time_t value = active ? (time_t)(virtual_ns / 1000000000ULL) : (time_t)syscall(SYS_time, NULL);
    if (out) *out = value;
    return value;
}
int nanosleep(const struct timespec *req, struct timespec *rem) {
    if (!active) return (int)syscall(SYS_nanosleep, req, rem);
    virtual_ns += (uint64_t)req->tv_sec * 1000000000ULL + (uint64_t)req->tv_nsec;
    if (rem) { rem->tv_sec = 0; rem->tv_nsec = 0; }
    return 0;
}
uint32_t nvrs_pstate_calls(void) { return calls; }
uint32_t nvrs_pstate_bad_request(void) { return bad_request; }
int ioctl(int fd, unsigned long request, ...) {
    va_list args; va_start(args, request); void *arg = va_arg(args, void *); va_end(args);
    if (active && request == 0xc020462aUL && arg) {
        struct control *c = arg;
        if (c->command == 0x20802068 && c->size == 4 && c->params) {
            uint32_t *p = (void *)(uintptr_t)c->params;
            if (*p != (calls ? reply_mask : 0) || c->flags != 0) ++bad_request;
            ++calls;
            *p = reply_mask; c->status = calls <= fail_count ? reply_status : 0;
            return 0;
        }
    }
    return (int)syscall(SYS_ioctl, fd, request, arg);
}
