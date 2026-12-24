; TIMERRAW v0.1 RC1: native TIMER ABI, no browser and no LINK required.
; Format 5, ABI 0.11 + native feature 0x0800; old OS rejects before RUN.
; RUN arms a 2-second one-shot and awaits it. ESC in RAW is ordinary input;
; it is deliberately not consumed here. Hardware BREAK remains available.
.org 0
module_base:
    .word 0x5043,0x354D,5,1
    .word module_descs-module_base,module_name-module_base,module_end-module_base
    .word 0,11,0x080F,0,1,0
module_descs:
    .word name_run-module_base,cmd_run-module_base,0,0,sig_run-module_base
cmd_run:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,msg_wait
    MOV A1,#0x000100A4
    LEA A2,raw_request
    JMP A1
raw_request:
    MOV R1,#1
    MOV R2,#0
    CALL A2,raw_send
    JZ R2,raw_caps
    JMP raw_fail
raw_caps:
    CALL A2,raw_await
    JZ R2,raw_caps_ep
    JMP raw_fail
raw_caps_ep:
    ADD R0,#-8
    JZ R0,raw_caps_op
    JMP raw_fail
raw_caps_op:
    ADD R1,#-2
    JZ R1,raw_caps_size
    JMP raw_fail
raw_caps_size:
    ADD R3,#-12
    JZ R3,raw_caps_flags
    JMP raw_fail
raw_caps_flags:
    LEA A0,rx
    MOV R0,[A0+2]
    ADD R0,#-0x0708
    JZ R0,raw_arm
    JMP raw_fail
raw_arm:
    MOV R1,#3
    MOV R2,#10
    CALL A2,raw_send
    JZ R2,raw_wait_armed
    JMP raw_fail
raw_wait_armed:
    CALL A2,raw_await_status
    JZ R2,raw_armed_kind
    JMP raw_fail
raw_armed_kind:
    LEA A0,rx
    MOV R0,[A0]
    ADD R0,#0-0x0100
    JZ R0,raw_wait_fired
    JMP raw_fail
raw_wait_fired:
    CALL A2,raw_await_status
    JZ R2,raw_fired_kind
    JMP raw_fail
raw_fired_kind:
    LEA A0,rx
    MOV R0,[A0]
    ADD R0,#0-0x0200
    JZ R0,raw_fired_sequence
    JMP raw_fail
raw_fired_sequence:
    MOV R0,[A0+4]
    ADD R0,#-1
    JZ R0,raw_fired_high
    JMP raw_fail
raw_fired_high:
    MOV R0,[A0+6]
    JZ R0,raw_ok
    JMP raw_fail
raw_ok:
    LEA A0,msg_ok
    JMP raw_print
raw_fail:
    LEA A0,msg_fail
raw_print:
    MOV A1,#0x000100A4
    LEA A2,raw_return
    JMP A1
raw_return:
    ; Intentionally rely on automatic command-return cleanup.
    MOV A2,[A3]
    ADD A3,#4
    RET A2
raw_send:
    MOV R0,#8
    LEA A0,arm_payload
    MOV A1,#0x0001010C
    JMP A1
raw_await:
    LEA A0,rx
    MOV R2,#12
    MOV A1,#0x00010108
    JMP A1
raw_await_status:
    ADD A3,#-4
    MOV [A3],A2
raw_status_next:
    CALL A2,raw_await
    JZ R2,raw_status_ep
    JMP raw_status_return
raw_status_ep:
    ADD R0,#-8
    JZ R0,raw_status_op
    ; In LINK tolerate unrelated keyboard/video events.
    JMP raw_status_next
raw_status_op:
    ADD R1,#-6
    JZ R1,raw_status_size
    JMP raw_status_bad
raw_status_size:
    ADD R3,#-10
    JZ R3,raw_status_code
    JMP raw_status_bad
raw_status_code:
    LEA A0,rx
    MOV R0,[A0+2]
    JZ R0,raw_status_return
raw_status_bad:
    MOV R2,#1
raw_status_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
arm_payload: .byte 0,0
    .dword 2000,0
rx: .dword 0,0,0,0
module_name: .byte 84,73,77,69,82,82,65,87,0
name_run: .byte 82,85,78,0
sig_run: .byte 82,85,78,0
msg_wait: .byte 84,73,77,69,82,82,65,87,58,32,119,97,105,116,32,50,32,115,101,99,111,110,100,115,10,0
msg_ok: .byte 84,73,77,69,82,32,82,65,87,32,79,75,10,0
msg_fail: .byte 69,82,82,32,84,73,77,69,82,32,82,65,87,10,0
module_end:
