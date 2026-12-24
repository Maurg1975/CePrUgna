# CePrUgna TIMER — Endpoint Contract v0.1.0 RC1

## Transport and ownership

Endpoint **8**, carried by the existing LINK/ABI 0.9 `EVENT PUBLISH` and
`EVENT AWAIT`. Browser-side producer only. The application owns **one**
`EVENT AWAIT` dispatcher and calls `TIMER DECODE` for EP8 responses.
The TIMER receiver owns no LINK CLOSE, no KEYBOARD, no AUDIO, no VECTOR, and
no OS memory. No change to the OS, hardware, firmware or SDK is required.

## Wire format

Each command uses existing CePrUgna LINK framing and checksum.
All multi-byte fields are **little endian**; payload lengths are exact.

| Op | Name | Direction | Payload |
|---|---|---|---|
| 1 | REQUEST | Target → browser | empty |
| 2 | CAPABILITIES | Browser → target | `major:u8, minor:u8, maxTimers:u8, features:u8, minDelayMs:u16, minPeriodMs:u16, maxDelayMs:u32` (12 bytes) |
| 3 | ARM | Target → browser | `id:u8, mode:u8, delayMs:u32, periodMs:u32` (10 bytes) |
| 4 | CANCEL | Target → browser | `id:u8` (1 byte) |
| 5 | CANCELALL | Target → browser | empty (idempotent, no response) |
| 6 | STATUS | Browser → target | `id:u8, event:u8, status:u8, reserved:u8, sequence:u32, missed:u16` (10 bytes) |

Modes: `0` one-shot (`periodMs=0`); `1` periodic (`periodMs>=20`).
Ids: `0..7`. Delay `1..60000ms`, period `20..60000ms` for mode 1.
Feature flags 0x03: bit0 one-shot, bit1 periodic. Max 8 simultaneous ids.

Events: `0 REJECTED` (status nonzero), `1 ARMED`, `2 FIRED`, `3 CANCELLED`.
Status=0 for accepted events. Errors: `1 bad size`, `2 bad id`, `3 bad mode`,
`4 bad delay`, `5 bad period`, `6 busy id`, `7 unknown opcode`. The `REJECTED`
status is returned without modifying existing timers (including duplicate-id ARM).
CANCEL is idempotent and yields one CANCELLED status for the chosen id.
CANCELALL is silent so it can be used as the last command before module RET.

For each periodic timer, the monotonic scheduled tick index starts at 1
(`sequence`) and may jump when the browser or transport is late. `missed` is
the number of skipped scheduled periods since the previous **transmitted**
FIRED event, saturated at 65535. Events are not queued repeatedly while a
previous FIRED frame is pending in the host write queue. A one-shot fires once.

## Lifetime and limitations

Every timer is cancelled on LINK session reset/close, host disconnect, or page
unload. Pending writes carry an epoch + timer identity guard rechecked before
the host begins its LINK write. A write already underway cannot be undone.
Applications should CANCELALL before returning from their module; the present
ABI does not provide general per-module unload notifications to the host.

Timers use the browser's monotonic `performance.now()` plus `setTimeout`.
They are **not hard real-time**. In background tabs, under CPU load, or with
saturated UART/TCP, events can arrive late; `sequence/missed` make this visible.
`ARM` is asynchronous in the sense it does not wait for the deadline, while
`EVENT AWAIT` remains blocking. No OS task scheduling was added.

## CePr API

`TIMER REQUEST ST`  → send capabilities request

`TIMER ARM ST ID MODE DELAY PERIOD` → asynchronous arm (u32 milliseconds)

`TIMER CANCEL ST ID`; `TIMER CANCELALL ST`

`TIMER DECODE ST EP OP RX LEN` → decode EP8 CAPABILITIES/STATUS

Getters: `READY`, `KIND` (1 CAP, 2 STATUS), `ID`, `EVENT`, `STATUS`,
`SEQUENCE`, `MISSED`, `MAXTIMERS`, `MINPERIOD`, `MAXDELAY`.

Import `09_LIBRARIES/TIMER_v0.1.0_STABLE/TIMER.cpl.json` when compiling programs
using `USE TIMER 0` and `TIMER <function>` calls. The demo's `.bin` and
`_PASTE.txt` were compiled using the unmodified 0.17.2 language/0.5.0 SDK.
