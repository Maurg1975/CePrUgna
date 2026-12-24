#!/usr/bin/env python3
"""Patch only CPM6 command entry shim; add APP2 ABI request, reassemble with official SDK."""
from pathlib import Path
root=Path(__file__).parent
s=(root/'FILES.asm').read_text()
s=s.replace('    .word 10\n    .word 0x060F', '    .word 12\n    .word 0x060F',1)
old='''cmd_run_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
'''
new='''cmd_run_return:
    ; APP2 shim: called after CePr RUN exits, never from within its event loop.
    LEA A0,cepl_files_data_handoff_pending
    MOV R0,[A0]
    JZ R0,cmd_run_done
    ; Prepare a PIC request descriptor in this module's own data.
    LEA A0,app_request_data
    LEA A1,app_target_name
    MOV [A0],A1
    ADD A0,#4
    LEA A1,app_command_name
    MOV [A0],A1
    ADD A0,#4
    LEA A1,cepl_files_data_handoff_id
    MOV R0,[A1]
    MOV [A0],R0
    MOV R0,[A1+2]
    MOV [A0+2],R0
    LEA A0,app_request_data
    MOV R0,#1
    MOV A1,#0x00010118
    LEA A2,cmd_run_app_return
    JMP A1
cmd_run_app_return:
    JZ R2,cmd_run_app_accepted
    LEA A0,app_request_error
    MOV A1,#ABI_WRITE
    LEA A2,cmd_run_app_failed
    JMP A1
cmd_run_app_failed:
    LEA A0,cepl_files_data_resume_pending
    MOV R0,#0
    MOV [A0],R0
cmd_run_app_accepted:
    ; Clear the *one-shot* request; preserve RESUME_PENDING only on success.
    LEA A0,cepl_files_data_handoff_pending
    MOV R0,#0
    MOV [A0],R0
cmd_run_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
'''
assert s.count(old)==1
s=s.replace(old,new)
assert s.count('module_end:')==1
s=s.replace('module_end:', '''; APP2 runtime request (relocatable pointers initialized by the shim).
app_request_data: .dword 0,0,0
app_target_name: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0  ; EDITOR
app_command_name: .byte 0x4F,0x50,0x45,0x4E,0 ; OPEN
app_request_error: .byte 0x46,0x49,0x4C,0x45,0x53,0x3A,0x20,0x41,0x50,0x50,0x32,0x20,0x72,0x65,0x71,0x75,0x65,0x73,0x74,0x20,0x72,0x65,0x6A,0x65,0x63,0x74,0x65,0x64,0x0A,0
module_end:''')
(root/'FILES.asm').write_text(s)
