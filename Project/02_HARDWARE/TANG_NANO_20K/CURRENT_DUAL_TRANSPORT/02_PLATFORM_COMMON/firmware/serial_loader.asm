; CePrUgna R4A32 Reference Firmware 0.4 + standalone UART BREAK v0.1 RC1
; BREAK cause is hardware-latched in UART CTRL.bit1 and survives the short CPU reset.
; Target: Tang Nano 20K reference platform, 27 MHz
; ISA: CPU16-R4A32 ISA 3.0 Final 1.0
;
; SDRAM physical-memory profile v0.1.0 RC1 (loader protocol unchanged):
;   00000000-0000EFFF  firmware ROM / reserved firmware address space
;   0000F000-0000FFFF  firmware workspace + firmware stack (RAM)
;   00010000-0001EFFF  application image (max 0xF000 bytes)
;   0001F000-0001FFFF  application stack
;   01000000-017FFFFF  physical SDRAM / module and dynamic memory
;   FFFFFF00-FFFFFF05  UART MMIO
;   FFFFFF10-FFFFFF1B  timer MMIO
;
; The complete first 64 KiB (00000000-0000FFFF) are reserved to firmware.
; Application addresses are therefore fixed from 00010000 upward.
;
; Loader interaction:
;   host -> target: CPR4 + LEN16 + SUM16
;   target -> host: GO
;   host -> target: LEN bytes
;   target -> host: LOADED + "R=run"
;   host/user -> target: R or r
;   target -> host: RUN, then execution transfers to 00010000
;
; A valid image and its validity marker survive S2 reset because RAM is preserved.
; Thus S2 returns to the resident loader and R can re-run the last valid image.
;
.equ UART_BASE,       0xFFFFFF00
.equ APP_BASE,        0x00010000
.equ APP_BREAK_MAGIC, 0x000100D0
.equ APP_BREAK_VECTOR,0x000100E0
.equ BREAK_MAGIC0,    0x5242          ; little-endian bytes "BR"
.equ BREAK_MAGIC1,    0x314B          ; little-endian bytes "K1"
.equ APP_ILL_VECTOR,  0x00010020
.equ APP_IRQ_VECTOR,  0x00010040
.equ APP_MAX_BYTES,   0x0000F000
.equ APP_STACK_TOP,   0x00020000
.equ FW_STACK_TOP,    0x00010000
.equ RX_LENGTH,       0x0000F000
.equ EXPECTED_SUM,    0x0000F002
.equ IMAGE_VALID,     0x0000F004
.equ VALID_MAGIC,     0xC3A5

.org 0x0000
reset_vector:
    JMP loader_start

; ILL/IRQ must reach application vectors without clobbering registers.  Because
; APP_BASE is 64 KiB away and JMP rel16 has signed-16 reach, sparse firmware-ROM
; trampolines bridge the gap using only PC-relative JMP instructions.
.org 0x0020
ill_vector:
    JMP ill_hop1

.org 0x0040
irq_vector:
    JMP irq_hop1

; CPM1 describes physical regions; the existing OS discovers these at boot.
; Its resident image and ABI stay in BRAM. Module-relative offsets remain U16.
.org 0x0060
platform_memory_info:
    .word 0x5043, 0x314D, 1, 2
    .dword 0x01000000, 0x01800000
    .word 1, 0
    .dword 0x0001F000, 0x00020000
    .word 2, 0

.org 0x0100
loader_start:
    MOV A3,#FW_STACK_TOP
    MOV A1,#UART_BASE

    ; Hardware BREAK path. CTRL.bit1 is a reset-cause latch that is not
    ; cleared by the short BREAK reset. Clear it first, then transfer only
    ; to an image carrying the explicit BRK1 handshake at 0x000100D0.
    MOV R0,[A1+4]
    MOV R1,R0
    MOV R0,#0x0002
    NAND R1,R0
    NAND R1,R1
    JZ R1,loader_normal_start

    MOV R0,#0x0002
    MOV [A1+4],R0

    MOV A0,#IMAGE_VALID
    MOV R0,[A0]
    MOV R1,#VALID_MAGIC
    SUB R0,R1
    JZ R0,break_check_magic0
    JMP loader_normal_start

break_check_magic0:
    MOV A0,#APP_BREAK_MAGIC
    MOV R0,[A0]
    MOV R1,#BREAK_MAGIC0
    SUB R0,R1
    JZ R0,break_check_magic1
    JMP loader_normal_start

break_check_magic1:
    MOV R0,[A0+2]
    MOV R1,#BREAK_MAGIC1
    SUB R0,R1
    JZ R0,break_enter_shell
    JMP loader_normal_start

break_enter_shell:
    MOV A0,#APP_BREAK_VECTOR
    JMP A0

loader_normal_start:
    LEA A0,msg_banner
    CALL A2,puts
    LEA A0,msg_ready
    CALL A2,puts

    ; If a valid application survived reset, advertise the one-key rerun path.
    MOV A0,#IMAGE_VALID
    MOV R0,[A0]
    MOV R1,#VALID_MAGIC
    SUB R0,R1
    JZ R0,announce_loaded
    JMP wait_command

announce_loaded:
    LEA A0,msg_image_preserved
    CALL A2,puts

wait_command:
    CALL A2,uart_getc
    MOV R3,R0

    ; Ignore CR/LF so a terminal Enter key is harmless.
    MOV R1,R3
    MOV R0,#0x000D
    SUB R1,R0
    JZ R1,wait_command
    MOV R1,R3
    MOV R0,#0x000A
    SUB R1,R0
    JZ R1,wait_command

    ; R/r = run preserved/loaded image.
    MOV R1,R3
    MOV R0,#0x0052                  ; 'R'
    SUB R1,R0
    JZ R1,run_if_valid
    MOV R1,R3
    MOV R0,#0x0072                  ; 'r'
    SUB R1,R0
    JZ R1,run_if_valid

    ; C begins the binary CPR4 header.
    MOV R1,R3
    MOV R0,#0x0043                  ; 'C'
    SUB R1,R0
    JZ R1,magic_p

    LEA A0,msg_hint
    CALL A2,puts
    JMP wait_command

run_if_valid:
    MOV A0,#IMAGE_VALID
    MOV R0,[A0]
    MOV R1,#VALID_MAGIC
    SUB R0,R1
    JZ R0,run_app
    LEA A0,msg_err_noimg
    CALL A2,puts
    JMP wait_command

magic_p:
    CALL A2,uart_getc
    MOV R1,R0
    MOV R0,#0x0050                  ; P
    SUB R1,R0
    JZ R1,magic_r
    JMP error_header
magic_r:
    CALL A2,uart_getc
    MOV R1,R0
    MOV R0,#0x0052                  ; R
    SUB R1,R0
    JZ R1,magic_4
    JMP error_header
magic_4:
    CALL A2,uart_getc
    MOV R1,R0
    MOV R0,#0x0034                  ; 4
    SUB R1,R0
    JZ R1,header_length
    JMP error_header

header_length:
    CALL A2,read_u16_le
    MOV A0,#RX_LENGTH
    MOV [A0],R0

    ; Require 1 <= LEN <= 0xF000.
    JZ R0,error_length
    MOV R3,R0
    MOV R1,#0xF001
    LT R3,R1
    JZ R3,error_length

    CALL A2,read_u16_le
    MOV A0,#EXPECTED_SUM
    MOV [A0],R0

    ; Receiving a new image invalidates the old one until checksum succeeds.
    MOV A0,#IMAGE_VALID
    MOV R0,#0
    MOV [A0],R0

    LEA A0,msg_go
    CALL A2,puts

    MOV A0,#RX_LENGTH
    MOV R3,[A0]
    MOV R2,#0
    MOV A0,#APP_BASE

receive_loop:
    CALL A2,uart_getc               ; R0 = low byte
    ADD R2,R0

    ADD A3,#-2
    MOV [A3],R0

    MOV R1,#1
    SUB R3,R1
    JZ R3,receive_odd_final

    CALL A2,uart_getc               ; R0 = high byte
    ADD R2,R0

    ; R0 <<= 8 using eight doublings.
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0

    MOV R1,[A3]
    ADD A3,#2
    ADD R1,R0
    MOV [A0],R1
    ADD A0,#2

    MOV R1,#1
    SUB R3,R1
    JZ R3,verify_sum
    JMP receive_loop

receive_odd_final:
    MOV R1,[A3]
    ADD A3,#2
    MOV [A0],R1

verify_sum:
    MOV A0,#EXPECTED_SUM
    MOV R1,[A0]
    SUB R2,R1
    JZ R2,image_ok

    LEA A0,msg_err_sum
    CALL A2,puts
    LEA A0,msg_ready
    CALL A2,puts
    JMP wait_command

image_ok:
    MOV A0,#IMAGE_VALID
    MOV R0,#VALID_MAGIC
    MOV [A0],R0

    LEA A0,msg_loaded
    CALL A2,puts
    JMP wait_command

run_app:
    LEA A0,msg_run
    CALL A2,puts

    ; Deterministic application entry state.
    MOV R0,#0
    MOV R1,#0
    MOV R2,#0
    MOV R3,#0
    MOV A1,#0
    MOV A2,#0
    MOV A3,#APP_STACK_TOP
    MOV A0,#APP_BASE
    JMP A0

error_header:
    LEA A0,msg_err_header
    CALL A2,puts
    LEA A0,msg_ready
    CALL A2,puts
    JMP wait_command

error_length:
    LEA A0,msg_err_length
    CALL A2,puts
    LEA A0,msg_ready
    CALL A2,puts
    JMP wait_command

; -----------------------------------------------------------------------------
; UART routines. A1 = UART_BASE while loader is active.
; -----------------------------------------------------------------------------
uart_getc:
uart_getc_wait:
    MOV R0,[A1+2]
    MOV R1,#0x0001
    NAND R0,R1
    NAND R0,R0
    JZ R0,uart_getc_wait
    MOV R0,[A1]
    RET A2

uart_putc:
uart_putc_wait:
    MOV R1,[A1+2]
    MOV R2,#0x0002
    NAND R1,R2
    NAND R1,R1
    JZ R1,uart_putc_wait
    MOV [A1],R0
    RET A2

puts:
    ADD A3,#-4
    MOV [A3],A2
puts_loop:
    MOV R0,[A0]
    JZ R0,puts_done
    CALL A2,uart_putc
    ADD A0,#2
    JMP puts_loop
puts_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

read_u16_le:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,uart_getc
    MOV R3,R0
    CALL A2,uart_getc
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R3
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; -----------------------------------------------------------------------------
; Strings in firmware ROM.
; -----------------------------------------------------------------------------
.org 0x0900
msg_banner: .word 0x0043,0x0065,0x0050,0x0072,0x0055,0x0067,0x006E,0x0061,0x0020
            .word 0x0052,0x0034,0x0041,0x0033,0x0032,0x0020,0x0053,0x0065,0x0072,0x0069
            .word 0x0061,0x006C,0x0020,0x004C,0x006F,0x0061,0x0064,0x0065,0x0072,0x0020
            .word 0x0030,0x002E,0x0033,0x000D,0x000A,0
msg_ready: .word 0x0052,0x0045,0x0041,0x0044,0x0059,0x000D,0x000A,0
msg_go: .word 0x0047,0x004F,0x000D,0x000A,0
msg_loaded: .word 0x004C,0x004F,0x0041,0x0044,0x0045,0x0044,0x000D,0x000A
            .word 0x0052,0x003D,0x0072,0x0075,0x006E,0x000D,0x000A,0
msg_run: .word 0x0052,0x0055,0x004E,0x000D,0x000A,0
msg_image_preserved: .word 0x0049,0x004D,0x0041,0x0047,0x0045,0x0020,0x004C,0x004F,0x0041,0x0044,0x0045,0x0044
                     .word 0x0020,0x007C,0x0020,0x0052,0x003D,0x0072,0x0075,0x006E,0x000D,0x000A,0
msg_hint: .word 0x0052,0x003D,0x0072,0x0075,0x006E,0x0020,0x007C,0x0020,0x0075,0x0070,0x006C,0x006F,0x0061,0x0064
          .word 0x0020,0x0077,0x0069,0x0074,0x0068,0x0020,0x0073,0x0065,0x006E,0x0064,0x005F,0x0070,0x0072,0x006F,0x0067,0x0072,0x0061,0x006D,0x002E,0x0070,0x0079,0x000D,0x000A,0
msg_err_noimg: .word 0x0045,0x0052,0x0052,0x0020,0x004E,0x004F,0x0049,0x004D,0x0047,0x000D,0x000A,0
msg_err_header: .word 0x0045,0x0052,0x0052,0x0020,0x0048,0x0044,0x0052,0x000D,0x000A,0
msg_err_length: .word 0x0045,0x0052,0x0052,0x0020,0x004C,0x0045,0x004E,0x000D,0x000A,0
msg_err_sum: .word 0x0045,0x0052,0x0052,0x0020,0x0053,0x0055,0x004D,0x000D,0x000A,0

; -----------------------------------------------------------------------------
; Sparse, register-transparent ILL/IRQ bridge through the reserved firmware
; address space. All hops are within signed-16 PC-relative reach.
; -----------------------------------------------------------------------------
.org 0x4000
ill_hop1:
    JMP ill_hop2
.org 0x4040
irq_hop1:
    JMP irq_hop2
.org 0x8000
ill_hop2:
    JMP ill_hop3
.org 0x8040
irq_hop2:
    JMP irq_hop3
.org 0xC000
ill_hop3:
    JMP APP_ILL_VECTOR
.org 0xC040
irq_hop3:
    JMP APP_IRQ_VECTOR
