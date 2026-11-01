//! Recovered ordinary RM-control retry layers (595.99.02 ELF 0x13d7e0,
//! 0x9c780). Injected clock/delay callbacks permit bounded policy tests.
use std::ffi::c_int;

#[repr(C)]
#[derive(Default, Clone, Copy)]
struct Timespec {
    seconds: i64,
    nanoseconds: i64,
}
unsafe extern "C" {
    fn time(output: *mut i64) -> i64;
    fn nanosleep(request: *const Timespec, remaining: *mut Timespec) -> c_int;
}
pub(crate) fn now() -> i64 {
    // SAFETY: time accepts a null output pointer. Pinned Linux amd64 time_t.
    unsafe { time(std::ptr::null_mut()) }
}
pub(crate) fn delay(milliseconds: u64, resume_on_interrupt: bool) {
    let mut request = Timespec {
        seconds: (milliseconds / 1000) as i64,
        nanoseconds: ((milliseconds % 1000) * 1_000_000) as i64,
    };
    loop {
        let mut remaining = Timespec::default();
        // SAFETY: both timespec objects have the Linux amd64 C ABI and remain
        // alive for the call. Inner busy sleeps intentionally do not resume.
        let result = unsafe { nanosleep(&request, &mut remaining) };
        if result == 0
            || !resume_on_interrupt
            || std::io::Error::last_os_error().kind() != std::io::ErrorKind::Interrupted
        {
            return;
        }
        request = remaining;
    }
}

pub(crate) fn control(
    mut call: impl FnMut(bool) -> Result<u32, i32>,
    mut clock: impl FnMut() -> i64,
    mut sleep: impl FnMut(u64, bool),
) -> Result<u32, i32> {
    for outer in 0..3 {
        let start = clock();
        let mut reset = true;
        let status = loop {
            let status = call(reset)?;
            reset = false;
            if status != 3 {
                break status;
            }
            let elapsed = clock().wrapping_sub(start);
            if elapsed > 86_399 {
                break 101;
            }
            sleep(
                if elapsed <= 3 {
                    100
                } else if elapsed <= 59 {
                    1000
                } else {
                    10_000
                },
                false,
            );
        };
        if !matches!(status, 3 | 102) || outer == 2 {
            return Ok(status);
        }
        sleep(100, true);
    }
    unreachable!("three bounded outer attempts return")
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::cell::Cell;
    #[test]
    fn busy_backoff_timeout_and_payload_reuse() {
        let mut calls = 0;
        let clock = Cell::new(0i64);
        let mut phases = Vec::new();
        let result = control(
            |reset| {
                calls += 1;
                assert_eq!(reset, calls == 1);
                Ok(3)
            },
            || clock.get(),
            |ms, resume| {
                assert!(!resume);
                phases.push(ms);
                clock.set(
                    clock.get()
                        + if ms == 100 {
                            4
                        } else if ms == 1000 {
                            56
                        } else {
                            86_340
                        },
                );
            },
        );
        assert_eq!(result, Ok(101));
        assert_eq!(phases, [100, 1000, 10_000]);
        assert_eq!(calls, 4);
    }
    #[test]
    fn outer_retry_and_success_after_busy() {
        let mut calls = 0;
        let mut sleeps = Vec::new();
        assert_eq!(
            control(
                |reset| {
                    assert!(reset);
                    calls += 1;
                    Ok(102)
                },
                || 0,
                |ms, resume| sleeps.push((ms, resume))
            ),
            Ok(102)
        );
        assert_eq!(calls, 3);
        assert_eq!(sleeps, [(100, true), (100, true)]);
        let mut replies = [3, 3, 0].into_iter();
        assert_eq!(
            control(|_| Ok(replies.next().unwrap()), || 0, |_, _| {}),
            Ok(0)
        );
        assert_eq!(
            control(|_| Err(17), || 0, |_, _| panic!("unexpected delay")),
            Err(17)
        );
    }
}
