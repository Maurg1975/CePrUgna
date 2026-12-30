; SPDX-License-Identifier: Apache-2.0
; Standalone CPR4 diagnostic at 0x10000. No OS, stack or interrupts.
; The loader no longer needs RX_LENGTH (0xF000) after RUN.
.org 0x10000
    JMP start
.org 0x10010
start:
    MOV A3,#0x10000
    MOV R3,[A3]             ; Save entry word before exercising both boundaries.
    MOV A0,#0x1FFFF
    MOV R0,#0xBEEF
    MOV [A0],R0
    MOV R1,[A3]
    SUB R1,R3
    JZ R1,app_read
    JMP fail
app_read:
    MOV R1,[A0]
    MOV R2,#0x00EF
    SUB R1,R2
    JZ R1,rom
    JMP fail
rom:
    MOV A0,#0xEFFF
    MOV A1,#0xF000
    MOV R1,#0
    MOV [A1],R1
    MOV [A0],R0             ; Only BE should reach the workspace.
    MOV R1,[A1]
    MOV R2,#0x00BE
    SUB R1,R2
    JZ R1,rom_read
    JMP fail
rom_read:
    MOV R1,[A0]
    MOV R2,#0xBE00
    SUB R1,R2
    JZ R1,workspace
    JMP fail
workspace:
    MOV A0,#0xFFFF
    MOV R0,#0x1234
    MOV [A0],R0
    MOV R1,[A3]
    MOV R2,#0x1012          ; JMP start is F1 10 00 before the write.
    SUB R1,R2
    JZ R1,workspace_guard
    JMP fail
workspace_guard:
    MOV R1,[A1]
    MOV R2,#0x00BE
    SUB R1,R2
    JZ R1,pointer
    JMP fail
pointer:
    MOV A0,#0xFFFD
    MOV A1,#0x87654321
    MOV [A0],A1             ; Second 16-bit transfer starts at 0xFFFF.
    MOV A2,[A0]
    MOV A1,#0x1F000
    MOV [A1],A2
    MOV R1,[A1+2]
    MOV R2,#0x8765
    SUB R1,R2
    JZ R1,pointer_low
    JMP fail
pointer_low:
    MOV R1,[A1]
    MOV R2,#0x4321
    SUB R1,R2
    JZ R1,wrap
    JMP fail
wrap:
    MOV A0,#0xFFFFFFFF
    MOV R1,[A0]
    MOV R2,#0xF100          ; Reset ROM begins with JMP.
    SUB R1,R2
    JZ R1,success
fail:
    LEA A0,bad
    JMP report
success:
    LEA A0,good
report:
    MOV [A3],R3
    MOV A1,#0xFFFFFF00
send:
    MOV R0,[A0]
    JZ R0,done
    MOV [A1],R0
    ADD A0,#2
    JMP send
done:
    JMP done
good: .word 82,52,32,79,75,13,10,0
bad:  .word 82,52,32,70,65,73,76,13,10,0
