cepl_build_fn_compile:
    ADD A3,#-60
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#0
    MOV [A3+40],R0
    MOV R0,#0
    MOV [A3+44],R0
    MOV R0,#0
    MOV [A3+48],R0
    MOV R0,#1
    MOV [A3+52],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_build_data_build_output
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_build_data_build_bytes
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_build_data_build_remote_status
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_build_data_build_message_size
    MOV [A1],R0
    LEA A0,cepl_build_array_build_message
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_build_u32_eq_zero_6
    MOV R0,#0
    JMP cepl_build_u32_eq_done_7
cepl_build_u32_eq_zero_6:
    MOV R0,#1
cepl_build_u32_eq_done_7:
    JZ R0,cepl_build_if_end_5
    MOV R0,#1
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_5:
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    JZ R0,cepl_build_eq_zero_true_9
    JMP cepl_build_if_end_8
cepl_build_eq_zero_true_9:
    MOV R0,#1
    LEA A1,cepl_build_data_build_seq
    MOV [A1],R0
cepl_build_if_end_8:
    LEA A0,cepl_build_array_build_tx
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    LEA A1,cepl_build_data_build_seq
    MOV R0,[A1]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#2
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,#11
    MOV R1,#3
    MOV R2,#6
    MOV R3,#6
    LT R3,R2
    JZ R3,cepl_build_event_bounded_10
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_11
cepl_build_event_bounded_10:
    LEA A0,cepl_build_array_build_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_build_abi_after_12
    JMP A1
cepl_build_abi_after_12:
cepl_build_event_done_11:
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_13
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_13:
cepl_build_while_begin_14:
    MOV R0,[A3+52]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_build_eq_true_16
    JMP cepl_build_while_end_15
cepl_build_eq_true_16:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_build_event_bounded_17
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_18
cepl_build_event_bounded_17:
    LEA A0,cepl_build_array_build_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_build_abi_after_19
    JMP A1
cepl_build_abi_after_19:
cepl_build_event_done_18:
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R3
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_20
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_20:
    MOV R0,[A3+8]
    JZ R0,cepl_build_eq_zero_true_22
    JMP cepl_build_if_end_21
cepl_build_eq_zero_true_22:
    MOV R0,[A3+12]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_build_eq_true_24
    JMP cepl_build_if_end_23
cepl_build_eq_true_24:
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_23:
cepl_build_if_end_21:
    MOV R0,[A3+8]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_build_eq_true_26
    JMP cepl_build_if_end_25
cepl_build_eq_true_26:
    MOV R0,[A3+12]
    MOV R1,#128
    SUB R0,R1
    JZ R0,cepl_build_eq_true_28
    JMP cepl_build_if_end_27
cepl_build_eq_true_28:
    MOV R0,[A3+16]
    MOV R1,#13
    LT R0,R1
    JZ R0,cepl_build_if_end_29
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_29:
    LEA A0,cepl_build_array_build_events
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+24]
    LEA A1,cepl_build_data_build_seq
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_build_eq_true_31
    JMP cepl_build_if_end_30
cepl_build_eq_true_31:
    LEA A0,cepl_build_array_build_events
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+48]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_build_if_end_32
    MOV R0,#6
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_32:
    LEA A0,cepl_build_array_build_events
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    LEA A1,cepl_build_data_build_remote_status
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#4
    MOV A1,[A0]
    LEA A0,cepl_build_data_build_output
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#8
    MOV A1,[A0]
    LEA A0,cepl_build_data_build_bytes
    MOV [A0],A1
    LEA A0,cepl_build_array_build_events
    ADD A0,#12
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV R0,#160
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_build_if_end_33
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_33:
    MOV R0,[A3+32]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,#13
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+16]
    SUB R0,R1
    JZ R0,cepl_build_if_end_34
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_34:
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#13
    MOV [A3+44],R0
cepl_build_while_begin_35:
    MOV R0,[A3+36]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_build_while_end_36
    LEA A0,cepl_build_array_build_events
    MOV R1,[A3+44]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    LEA A0,cepl_build_array_build_message
    MOV R1,[A3+36]
    ADD A0,R1
    MOV R0,[A3+48]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A0,A3
    ADD A0,#36
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_build_while_begin_35
cepl_build_while_end_36:
    LEA A0,cepl_build_array_build_message
    MOV R1,[A3+36]
    ADD A0,R1
    MOV R0,#0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R0,[A3+32]
    LEA A1,cepl_build_data_build_message_size
    MOV [A1],R0
    MOV R0,[A3+28]
    JZ R0,cepl_build_if_end_37
    MOV R0,[A3+28]
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_37:
    LEA A0,cepl_build_data_build_output
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_build_u32_eq_zero_39
    MOV R0,#0
    JMP cepl_build_u32_eq_done_40
cepl_build_u32_eq_zero_39:
    MOV R0,#1
cepl_build_u32_eq_done_40:
    JZ R0,cepl_build_if_end_38
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_38:
    MOV R0,#0
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_30:
cepl_build_if_end_27:
cepl_build_if_end_25:
    JMP cepl_build_while_begin_14
cepl_build_while_end_15:
    MOV R0,#7
cepl_build_fn_compile_return_0:
    MOV A2,[A3]
    ADD A3,#60
    RET A2
cepl_build_fn_last_id:
    LEA A1,cepl_build_data_build_output
    MOV A0,[A1]
cepl_build_fn_last_id_return_1:
    RET A2
cepl_build_fn_last_size:
    LEA A1,cepl_build_data_build_bytes
    MOV A0,[A1]
cepl_build_fn_last_size_return_2:
    RET A2
cepl_build_fn_print_diag:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_build_data_build_message_size
    MOV R0,[A0]
    JZ R0,cepl_build_if_end_41
    LEA A0,cepl_build_array_build_message
    MOV A1,#ABI_WRITE
    LEA A2,cepl_build_abi_after_42
    JMP A1
cepl_build_abi_after_42:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_build_abi_after_43
    JMP A1
cepl_build_abi_after_43:
cepl_build_if_end_41:
cepl_build_fn_print_diag_return_3:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_build_fn_queue_load:
    ADD A3,#-40
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_build_u32_eq_zero_45
    MOV R0,#0
    JMP cepl_build_u32_eq_done_46
cepl_build_u32_eq_zero_45:
    MOV R0,#1
cepl_build_u32_eq_done_46:
    JZ R0,cepl_build_if_end_44
    MOV R0,#1
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_44:
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    JZ R0,cepl_build_eq_zero_true_48
    JMP cepl_build_if_end_47
cepl_build_eq_zero_true_48:
    MOV R0,#1
    LEA A1,cepl_build_data_build_seq
    MOV [A1],R0
cepl_build_if_end_47:
    LEA A0,cepl_build_array_build_tx
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    LEA A1,cepl_build_data_build_seq
    MOV R0,[A1]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    ADD A0,#2
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,#11
    MOV R1,#2
    MOV R2,#6
    MOV R3,#6
    LT R3,R2
    JZ R3,cepl_build_event_bounded_49
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_50
cepl_build_event_bounded_49:
    LEA A0,cepl_build_array_build_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_build_abi_after_51
    JMP A1
cepl_build_abi_after_51:
cepl_build_event_done_50:
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_52
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_52:
cepl_build_while_begin_53:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_build_event_bounded_55
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_56
cepl_build_event_bounded_55:
    LEA A0,cepl_build_array_build_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_build_abi_after_57
    JMP A1
cepl_build_abi_after_57:
cepl_build_event_done_56:
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R3
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_58
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_58:
    MOV R0,[A3+8]
    JZ R0,cepl_build_eq_zero_true_60
    JMP cepl_build_if_end_59
cepl_build_eq_zero_true_60:
    MOV R0,[A3+12]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_build_eq_true_62
    JMP cepl_build_if_end_61
cepl_build_eq_true_62:
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_61:
cepl_build_if_end_59:
    MOV R0,[A3+8]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_build_eq_true_64
    JMP cepl_build_if_end_63
cepl_build_eq_true_64:
    MOV R0,[A3+12]
    MOV R1,#128
    SUB R0,R1
    JZ R0,cepl_build_eq_true_66
    JMP cepl_build_if_end_65
cepl_build_eq_true_66:
    MOV R0,[A3+16]
    MOV R1,#2
    LT R0,R1
    JZ R0,cepl_build_if_end_67
    MOV R0,#6
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_67:
    LEA A0,cepl_build_array_build_events
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+24]
    LEA A1,cepl_build_data_build_seq
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_build_eq_true_69
    JMP cepl_build_if_end_68
cepl_build_eq_true_69:
    MOV R0,#6
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_68:
cepl_build_if_end_65:
    MOV R0,[A3+12]
    MOV R1,#129
    SUB R0,R1
    JZ R0,cepl_build_eq_true_71
    JMP cepl_build_if_end_70
cepl_build_eq_true_71:
    MOV R0,[A3+16]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_build_if_end_72
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_72:
    LEA A0,cepl_build_array_build_events
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+24]
    LEA A1,cepl_build_data_build_seq
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_build_eq_true_74
    JMP cepl_build_if_end_73
cepl_build_eq_true_74:
    LEA A0,cepl_build_array_build_events
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_build_if_end_75
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_75:
    LEA A0,cepl_build_array_build_events
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_73:
cepl_build_if_end_70:
cepl_build_if_end_63:
    JMP cepl_build_while_begin_53
cepl_build_while_end_54:
    MOV R0,#7
cepl_build_fn_queue_load_return_4:
    MOV A2,[A3]
    ADD A3,#40
    RET A2
; ---- language scalar data ----
cepl_build_data_build_seq: .word 0
cepl_build_data_build_output: .word 0,0
cepl_build_data_build_bytes: .word 0,0
cepl_build_data_build_remote_status: .word 0
cepl_build_data_build_message_size: .word 0
; ---- language arrays ----
cepl_build_array_build_tx: .byte 0,0,0,0,0,0
cepl_build_array_build_events: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_build_array_build_message: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
