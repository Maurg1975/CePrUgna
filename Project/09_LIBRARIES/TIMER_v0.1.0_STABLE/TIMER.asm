cepl_timer_fn_reset:
    MOV R0,#0
    LEA A1,cepl_timer_data_has_cap
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_timer_data_cap_max
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_timer_data_cap_min_period
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_timer_data_cap_max_delay
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_timer_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_timer_data_last_id
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_timer_data_last_event
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_timer_data_last_status
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_timer_data_last_sequence
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_timer_data_last_missed
    MOV [A1],R0
cepl_timer_fn_reset_return_0:
    RET A2
cepl_timer_fn_request:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#8
    MOV R1,#1
    MOV R2,#0
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_timer_event_bounded_17
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_timer_event_done_18
cepl_timer_event_bounded_17:
    LEA A0,cepl_timer_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_timer_abi_after_19
    JMP A1
cepl_timer_abi_after_19:
cepl_timer_event_done_18:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_timer_fn_request_return_1:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_timer_fn_pack8:
    ADD A3,#-20
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_timer_local_fill_20:
    JZ R1,cepl_timer_local_fill_done_21
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_timer_local_fill_20
cepl_timer_local_fill_done_21:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A3+4]
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#8
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_timer_array_tx
    MOV R1,[A3]
    ADD A0,R1
    MOV R0,[A3+16]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
cepl_timer_fn_pack8_return_2:
    ADD A3,#20
    RET A2
cepl_timer_fn_arm:
    ADD A3,#-32
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#16
    MOV [A2],A1
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#7
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_timer_if_end_22
    MOV R0,#262
    JMP cepl_timer_fn_arm_return_3
cepl_timer_if_end_22:
    MOV R0,#1
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_timer_if_end_23
    MOV R0,#263
    JMP cepl_timer_fn_arm_return_3
cepl_timer_if_end_23:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_timer_u32_eq_zero_25
    MOV R0,#0
    JMP cepl_timer_u32_eq_done_26
cepl_timer_u32_eq_zero_25:
    MOV R0,#1
cepl_timer_u32_eq_done_26:
    JZ R0,cepl_timer_if_end_24
    MOV R0,#264
    JMP cepl_timer_fn_arm_return_3
cepl_timer_if_end_24:
    MOV R0,#60000
    MOV R1,#0
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_timer_u32_lt_heq_28
    LT R1,R3
    MOV R0,R1
    JMP cepl_timer_u32_lt_done_29
cepl_timer_u32_lt_heq_28:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_timer_u32_lt_done_29:
    JZ R0,cepl_timer_if_end_27
    MOV R0,#264
    JMP cepl_timer_fn_arm_return_3
cepl_timer_if_end_27:
    MOV R0,[A3+8]
    JZ R0,cepl_timer_eq_zero_true_32
    JMP cepl_timer_if_else_30
cepl_timer_eq_zero_true_32:
    MOV R0,[A3+16]
    MOV R1,[A3+18]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_timer_u32_eq_zero_34
    MOV R0,#1
    JMP cepl_timer_u32_eq_done_35
cepl_timer_u32_eq_zero_34:
    MOV R0,#0
cepl_timer_u32_eq_done_35:
    JZ R0,cepl_timer_if_end_33
    MOV R0,#265
    JMP cepl_timer_fn_arm_return_3
cepl_timer_if_end_33:
    JMP cepl_timer_if_end_31
cepl_timer_if_else_30:
    MOV R0,[A3+16]
    MOV R1,[A3+18]
    MOV R2,#20
    MOV R3,#0
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_timer_u32_lt_heq_37
    LT R1,R3
    MOV R0,R1
    JMP cepl_timer_u32_lt_done_38
cepl_timer_u32_lt_heq_37:
    MOV R2,#20
    MOV R3,#0
    LT R0,R2
cepl_timer_u32_lt_done_38:
    JZ R0,cepl_timer_if_end_36
    MOV R0,#265
    JMP cepl_timer_fn_arm_return_3
cepl_timer_if_end_36:
    MOV R0,#60000
    MOV R1,#0
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_timer_u32_lt_heq_40
    LT R1,R3
    MOV R0,R1
    JMP cepl_timer_u32_lt_done_41
cepl_timer_u32_lt_heq_40:
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    LT R0,R2
cepl_timer_u32_lt_done_41:
    JZ R0,cepl_timer_if_end_39
    MOV R0,#265
    JMP cepl_timer_fn_arm_return_3
cepl_timer_if_end_39:
cepl_timer_if_end_31:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_timer_fn_pack8
    MOV R0,#1
    MOV R1,[A3+8]
    CALL A2,cepl_timer_fn_pack8
    LEA A0,cepl_timer_array_tx
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#2
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#16
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#6
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#20
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,#8
    MOV R1,#3
    MOV R2,#10
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_timer_event_bounded_42
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_timer_event_done_43
cepl_timer_event_bounded_42:
    LEA A0,cepl_timer_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_timer_abi_after_44
    JMP A1
cepl_timer_abi_after_44:
cepl_timer_event_done_43:
    MOV [A3+20],R2
    MOV R0,[A3+20]
cepl_timer_fn_arm_return_3:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_timer_fn_cancel:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#7
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_timer_if_end_45
    MOV R0,#262
    JMP cepl_timer_fn_cancel_return_4
cepl_timer_if_end_45:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_timer_fn_pack8
    MOV R0,#8
    MOV R1,#4
    MOV R2,#1
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_timer_event_bounded_46
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_timer_event_done_47
cepl_timer_event_bounded_46:
    LEA A0,cepl_timer_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_timer_abi_after_48
    JMP A1
cepl_timer_abi_after_48:
cepl_timer_event_done_47:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_timer_fn_cancel_return_4:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_timer_fn_cancelall:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#8
    MOV R1,#5
    MOV R2,#0
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_timer_event_bounded_49
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_timer_event_done_50
cepl_timer_event_bounded_49:
    LEA A0,cepl_timer_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_timer_abi_after_51
    JMP A1
cepl_timer_abi_after_51:
cepl_timer_event_done_50:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_timer_fn_cancelall_return_5:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_timer_fn_decode:
    ADD A3,#-72
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV [A3+16],R2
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+48],R0
    MOV R0,#0
    MOV [A3+52],R0
    MOV R0,#0
    MOV [A3+56],R0
    MOV R0,#0
    MOV [A3+60],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#64
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+68],R0
    MOV R0,[A3+4]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_timer_if_end_52
    MOV R0,#256
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_52:
    MOV R0,[A3+8]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_timer_if_end_53
    MOV R0,[A3+8]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_timer_if_end_54
    MOV R0,#256
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_54:
cepl_timer_if_end_53:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_timer_u32_eq_zero_56
    MOV R0,#0
    JMP cepl_timer_u32_eq_done_57
cepl_timer_u32_eq_zero_56:
    MOV R0,#1
cepl_timer_u32_eq_done_57:
    JZ R0,cepl_timer_if_end_55
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_55:
    MOV R0,[A3+8]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_timer_eq_true_59
    JMP cepl_timer_if_end_58
cepl_timer_eq_true_59:
    MOV R0,[A3+16]
    MOV R1,#12
    SUB R0,R1
    JZ R0,cepl_timer_if_end_60
    MOV R0,#257
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_60:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#44
    MOV [A0],A1
    MOV R0,[A3+20]
    JZ R0,cepl_timer_if_end_61
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_61:
    MOV R0,[A3+24]
    MOV R1,#1
    LT R0,R1
    JZ R0,cepl_timer_if_end_62
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_62:
    MOV R0,[A3+28]
    JZ R0,cepl_timer_eq_zero_true_64
    JMP cepl_timer_if_end_63
cepl_timer_eq_zero_true_64:
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_63:
    MOV R0,[A3+36]
    JZ R0,cepl_timer_eq_zero_true_66
    JMP cepl_timer_if_end_65
cepl_timer_eq_zero_true_66:
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_65:
    MOV R0,[A3+40]
    JZ R0,cepl_timer_eq_zero_true_68
    JMP cepl_timer_if_end_67
cepl_timer_eq_zero_true_68:
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_67:
    MOV R0,[A3+44]
    MOV R1,[A3+46]
    MOV R2,#1
    MOV R3,#0
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_timer_u32_lt_heq_70
    LT R1,R3
    MOV R0,R1
    JMP cepl_timer_u32_lt_done_71
cepl_timer_u32_lt_heq_70:
    MOV R2,#1
    MOV R3,#0
    LT R0,R2
cepl_timer_u32_lt_done_71:
    JZ R0,cepl_timer_if_end_69
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_69:
    MOV R0,[A3+28]
    LEA A1,cepl_timer_data_cap_max
    MOV [A1],R0
    MOV R0,[A3+40]
    LEA A1,cepl_timer_data_cap_min_period
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#44
    MOV A0,[A1]
    LEA A1,cepl_timer_data_cap_max_delay
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_timer_data_has_cap
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_timer_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_58:
    MOV R0,[A3+16]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_timer_if_end_72
    MOV R0,#257
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_72:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+52],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+56],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+60],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#4
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#64
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#8
    MOV R0,[A0]
    MOV [A3+68],R0
    MOV R0,[A3+60]
    JZ R0,cepl_timer_if_end_73
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_73:
    MOV R0,#3
    MOV R1,[A3+52]
    LT R0,R1
    JZ R0,cepl_timer_if_end_74
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_74:
    MOV R0,[A3+52]
    JZ R0,cepl_timer_eq_zero_true_77
    JMP cepl_timer_if_else_75
cepl_timer_eq_zero_true_77:
    MOV R0,[A3+56]
    JZ R0,cepl_timer_eq_zero_true_79
    JMP cepl_timer_if_end_78
cepl_timer_eq_zero_true_79:
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_78:
    JMP cepl_timer_if_end_76
cepl_timer_if_else_75:
    MOV R0,[A3+56]
    JZ R0,cepl_timer_if_end_80
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_80:
    MOV R0,#7
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_timer_if_end_81
    MOV R0,#258
    JMP cepl_timer_fn_decode_return_6
cepl_timer_if_end_81:
cepl_timer_if_end_76:
    MOV R0,#2
    LEA A1,cepl_timer_data_last_kind
    MOV [A1],R0
    MOV R0,[A3+48]
    LEA A1,cepl_timer_data_last_id
    MOV [A1],R0
    MOV R0,[A3+52]
    LEA A1,cepl_timer_data_last_event
    MOV [A1],R0
    MOV R0,[A3+56]
    LEA A1,cepl_timer_data_last_status
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#64
    MOV A0,[A1]
    LEA A1,cepl_timer_data_last_sequence
    MOV [A1],A0
    MOV R0,[A3+68]
    LEA A1,cepl_timer_data_last_missed
    MOV [A1],R0
    MOV R0,#0
cepl_timer_fn_decode_return_6:
    MOV A2,[A3]
    ADD A3,#72
    RET A2
cepl_timer_fn_ready:
    LEA A0,cepl_timer_data_has_cap
    MOV R0,[A0]
cepl_timer_fn_ready_return_7:
    RET A2
cepl_timer_fn_kind:
    LEA A0,cepl_timer_data_last_kind
    MOV R0,[A0]
cepl_timer_fn_kind_return_8:
    RET A2
cepl_timer_fn_id:
    LEA A0,cepl_timer_data_last_id
    MOV R0,[A0]
cepl_timer_fn_id_return_9:
    RET A2
cepl_timer_fn_event:
    LEA A0,cepl_timer_data_last_event
    MOV R0,[A0]
cepl_timer_fn_event_return_10:
    RET A2
cepl_timer_fn_status:
    LEA A0,cepl_timer_data_last_status
    MOV R0,[A0]
cepl_timer_fn_status_return_11:
    RET A2
cepl_timer_fn_sequence:
    LEA A1,cepl_timer_data_last_sequence
    MOV A0,[A1]
cepl_timer_fn_sequence_return_12:
    RET A2
cepl_timer_fn_missed:
    LEA A0,cepl_timer_data_last_missed
    MOV R0,[A0]
cepl_timer_fn_missed_return_13:
    RET A2
cepl_timer_fn_maxtimers:
    LEA A0,cepl_timer_data_cap_max
    MOV R0,[A0]
cepl_timer_fn_maxtimers_return_14:
    RET A2
cepl_timer_fn_minperiod:
    LEA A0,cepl_timer_data_cap_min_period
    MOV R0,[A0]
cepl_timer_fn_minperiod_return_15:
    RET A2
cepl_timer_fn_maxdelay:
    LEA A1,cepl_timer_data_cap_max_delay
    MOV A0,[A1]
cepl_timer_fn_maxdelay_return_16:
    RET A2
; ---- language scalar data ----
cepl_timer_data_has_cap: .word 0
cepl_timer_data_cap_max: .word 0
cepl_timer_data_cap_min_period: .word 0
cepl_timer_data_cap_max_delay: .word 0,0
cepl_timer_data_last_kind: .word 0
cepl_timer_data_last_id: .word 0
cepl_timer_data_last_event: .word 0
cepl_timer_data_last_status: .word 0
cepl_timer_data_last_sequence: .word 0,0
cepl_timer_data_last_missed: .word 0
; ---- language arrays ----
cepl_timer_array_tx: .byte 0,0,0,0,0,0,0,0,0,0
