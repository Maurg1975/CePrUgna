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
    MOV R1,#1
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
    JZ R0,cepl_build_if_end_32
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_32:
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
    JZ R0,cepl_build_if_end_33
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_33:
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#13
    MOV [A3+44],R0
cepl_build_while_begin_34:
    MOV R0,[A3+36]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_build_while_end_35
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
    JMP cepl_build_while_begin_34
cepl_build_while_end_35:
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
    JZ R0,cepl_build_if_end_36
    MOV R0,[A3+28]
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_36:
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
    JZ R0,cepl_build_u32_eq_zero_38
    MOV R0,#0
    JMP cepl_build_u32_eq_done_39
cepl_build_u32_eq_zero_38:
    MOV R0,#1
cepl_build_u32_eq_done_39:
    JZ R0,cepl_build_if_end_37
    MOV R0,#7
    JMP cepl_build_fn_compile_return_0
cepl_build_if_end_37:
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
    JZ R0,cepl_build_if_end_40
    LEA A0,cepl_build_array_build_message
    MOV A1,#ABI_WRITE
    LEA A2,cepl_build_abi_after_41
    JMP A1
cepl_build_abi_after_41:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_build_abi_after_42
    JMP A1
cepl_build_abi_after_42:
cepl_build_if_end_40:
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
    JZ R0,cepl_build_u32_eq_zero_44
    MOV R0,#0
    JMP cepl_build_u32_eq_done_45
cepl_build_u32_eq_zero_44:
    MOV R0,#1
cepl_build_u32_eq_done_45:
    JZ R0,cepl_build_if_end_43
    MOV R0,#1
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_43:
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    JZ R0,cepl_build_eq_zero_true_47
    JMP cepl_build_if_end_46
cepl_build_eq_zero_true_47:
    MOV R0,#1
    LEA A1,cepl_build_data_build_seq
    MOV [A1],R0
cepl_build_if_end_46:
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
    JZ R3,cepl_build_event_bounded_48
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_49
cepl_build_event_bounded_48:
    LEA A0,cepl_build_array_build_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_build_abi_after_50
    JMP A1
cepl_build_abi_after_50:
cepl_build_event_done_49:
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_51
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_51:
cepl_build_while_begin_52:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_build_event_bounded_54
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_55
cepl_build_event_bounded_54:
    LEA A0,cepl_build_array_build_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_build_abi_after_56
    JMP A1
cepl_build_abi_after_56:
cepl_build_event_done_55:
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R3
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_57
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_57:
    MOV R0,[A3+8]
    JZ R0,cepl_build_eq_zero_true_59
    JMP cepl_build_if_end_58
cepl_build_eq_zero_true_59:
    MOV R0,[A3+12]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_build_eq_true_61
    JMP cepl_build_if_end_60
cepl_build_eq_true_61:
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_60:
cepl_build_if_end_58:
    MOV R0,[A3+8]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_build_eq_true_63
    JMP cepl_build_if_end_62
cepl_build_eq_true_63:
    MOV R0,[A3+12]
    MOV R1,#128
    SUB R0,R1
    JZ R0,cepl_build_eq_true_65
    JMP cepl_build_if_end_64
cepl_build_eq_true_65:
    MOV R0,[A3+16]
    MOV R1,#2
    LT R0,R1
    JZ R0,cepl_build_if_end_66
    MOV R0,#6
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_66:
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
    JZ R0,cepl_build_eq_true_68
    JMP cepl_build_if_end_67
cepl_build_eq_true_68:
    MOV R0,#6
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_67:
cepl_build_if_end_64:
    MOV R0,[A3+12]
    MOV R1,#129
    SUB R0,R1
    JZ R0,cepl_build_eq_true_70
    JMP cepl_build_if_end_69
cepl_build_eq_true_70:
    MOV R0,[A3+16]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_build_if_end_71
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_71:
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
    JZ R0,cepl_build_eq_true_73
    JMP cepl_build_if_end_72
cepl_build_eq_true_73:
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
    JZ R0,cepl_build_if_end_74
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_74:
    LEA A0,cepl_build_array_build_events
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JMP cepl_build_fn_queue_load_return_4
cepl_build_if_end_72:
cepl_build_if_end_69:
cepl_build_if_end_62:
    JMP cepl_build_while_begin_52
cepl_build_while_end_53:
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
