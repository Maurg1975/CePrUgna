cepl_sound_fn_reset:
    MOV R0,#0
    LEA A1,cepl_sound_data_has_cap
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_cap_major
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_cap_minor
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_cap_waves
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_cap_voices
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_cap_flags
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_sound_data_cap_min
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_sound_data_cap_max
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_sound_data_cap_duration
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_last_voice
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_last_event
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_last_status
    MOV [A1],R0
    LEA A0,cepl_sound_array_observed
    MOV R1,#255
    MOV R2,#0
cepl_sound_mem_fill_21:
    JZ R1,cepl_sound_mem_fill_done_22
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_sound_mem_fill_21
cepl_sound_mem_fill_done_22:
cepl_sound_fn_reset_return_0:
    RET A2
cepl_sound_fn_pack8:
    ADD A3,#-20
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_sound_local_fill_23:
    JZ R1,cepl_sound_local_fill_done_24
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_sound_local_fill_23
cepl_sound_local_fill_done_24:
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
    LEA A0,cepl_sound_array_tx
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
cepl_sound_fn_pack8_return_1:
    ADD A3,#20
    RET A2
cepl_sound_fn_request:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#7
    MOV R1,#32
    MOV R2,#0
    MOV R3,#9
    LT R3,R2
    JZ R3,cepl_sound_event_bounded_25
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_sound_event_done_26
cepl_sound_event_bounded_25:
    LEA A0,cepl_sound_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_sound_abi_after_27
    JMP A1
cepl_sound_abi_after_27:
cepl_sound_event_done_26:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_sound_fn_request_return_2:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_sound_fn_play:
    ADD A3,#-44
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV [A3+16],R2
    MOV [A3+20],R3
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,#1
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+40],R0
    LEA A0,cepl_sound_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_sound_eq_zero_true_29
    JMP cepl_sound_if_end_28
cepl_sound_eq_zero_true_29:
    MOV R0,#258
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_28:
    MOV R0,[A3+4]
    LEA A1,cepl_sound_data_cap_voices
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_sound_if_else_30
    JMP cepl_sound_if_end_31
cepl_sound_if_else_30:
    MOV R0,#262
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_31:
    MOV R0,[A3+8]
    JZ R0,cepl_sound_eq_zero_true_33
    JMP cepl_sound_if_end_32
cepl_sound_eq_zero_true_33:
    MOV R0,#263
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_32:
    MOV R0,#4
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_sound_if_end_34
    MOV R0,#263
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_34:
cepl_sound_while_begin_35:
    MOV R0,[A3+28]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_sound_while_end_36
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_sound_while_begin_35
cepl_sound_while_end_36:
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    LEA A1,cepl_sound_data_cap_waves
    MOV R1,[A1]
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+24]
    JZ R0,cepl_sound_eq_zero_true_38
    JMP cepl_sound_if_end_37
cepl_sound_eq_zero_true_38:
    MOV R0,#263
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_37:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    LEA A1,cepl_sound_data_cap_min
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_sound_u32_lt_heq_40
    LT R1,R3
    MOV R0,R1
    JMP cepl_sound_u32_lt_done_41
cepl_sound_u32_lt_heq_40:
    LEA A1,cepl_sound_data_cap_min
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_sound_u32_lt_done_41:
    JZ R0,cepl_sound_if_end_39
    MOV R0,#264
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_39:
    LEA A0,cepl_sound_data_cap_max
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_sound_u32_lt_heq_43
    LT R1,R3
    MOV R0,R1
    JMP cepl_sound_u32_lt_done_44
cepl_sound_u32_lt_heq_43:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_sound_u32_lt_done_44:
    JZ R0,cepl_sound_if_end_42
    MOV R0,#264
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_42:
    MOV R0,#255
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_sound_if_end_45
    MOV R0,#265
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_45:
    MOV R0,[A3+20]
    JZ R0,cepl_sound_if_end_46
    LEA A0,cepl_sound_data_cap_flags
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    MOV R1,#1
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+32]
    JZ R0,cepl_sound_eq_zero_true_48
    JMP cepl_sound_if_end_47
cepl_sound_eq_zero_true_48:
    MOV R0,#267
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_47:
    LEA A0,cepl_sound_data_cap_duration
    MOV R0,[A0]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_sound_if_end_49
    MOV R0,#266
    JMP cepl_sound_fn_play_return_3
cepl_sound_if_end_49:
cepl_sound_if_end_46:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_sound_fn_pack8
    MOV R0,#1
    MOV R1,[A3+8]
    CALL A2,cepl_sound_fn_pack8
    LEA A0,cepl_sound_array_tx
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#36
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
    MOV R0,#6
    MOV R1,[A3+16]
    CALL A2,cepl_sound_fn_pack8
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    ADD A0,#7
    MOV R0,[A3+20]
    MOV [A0],R0
    MOV R0,#7
    MOV R1,#34
    MOV R2,#9
    MOV R3,#9
    LT R3,R2
    JZ R3,cepl_sound_event_bounded_50
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_sound_event_done_51
cepl_sound_event_bounded_50:
    LEA A0,cepl_sound_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_sound_abi_after_52
    JMP A1
cepl_sound_abi_after_52:
cepl_sound_event_done_51:
    MOV [A3+40],R2
    MOV R0,[A3+40]
cepl_sound_fn_play_return_3:
    MOV A2,[A3]
    ADD A3,#44
    RET A2
cepl_sound_fn_stop:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#255
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_sound_if_end_53
    MOV R0,#262
    JMP cepl_sound_fn_stop_return_4
cepl_sound_if_end_53:
    LEA A0,cepl_sound_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_sound_if_end_54
    MOV R0,[A3+4]
    LEA A1,cepl_sound_data_cap_voices
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_sound_if_else_55
    JMP cepl_sound_if_end_56
cepl_sound_if_else_55:
    MOV R0,#262
    JMP cepl_sound_fn_stop_return_4
cepl_sound_if_end_56:
cepl_sound_if_end_54:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_sound_fn_pack8
    MOV R0,#7
    MOV R1,#36
    MOV R2,#1
    MOV R3,#9
    LT R3,R2
    JZ R3,cepl_sound_event_bounded_57
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_sound_event_done_58
cepl_sound_event_bounded_57:
    LEA A0,cepl_sound_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_sound_abi_after_59
    JMP A1
cepl_sound_abi_after_59:
cepl_sound_event_done_58:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_sound_fn_stop_return_4:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_sound_fn_stopall:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#7
    MOV R1,#37
    MOV R2,#0
    MOV R3,#9
    LT R3,R2
    JZ R3,cepl_sound_event_bounded_60
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_sound_event_done_61
cepl_sound_event_bounded_60:
    LEA A0,cepl_sound_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_sound_abi_after_62
    JMP A1
cepl_sound_abi_after_62:
cepl_sound_event_done_61:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_sound_fn_stopall_return_5:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_sound_fn_decode:
    ADD A3,#-80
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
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
    MOV R0,#0
    MOV [A3+64],R0
    MOV R0,#0
    MOV [A3+68],R0
    MOV R0,#0
    MOV [A3+72],R0
    MOV R0,#0
    MOV [A3+76],R0
    MOV R0,[A3+4]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_sound_if_end_63
    MOV R0,#256
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_63:
    MOV R0,[A3+8]
    MOV R1,#33
    SUB R0,R1
    JZ R0,cepl_sound_if_end_64
    MOV R0,[A3+8]
    MOV R1,#35
    SUB R0,R1
    JZ R0,cepl_sound_if_end_65
    MOV R0,#256
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_65:
cepl_sound_if_end_64:
    MOV R0,[A3+8]
    MOV R1,#33
    SUB R0,R1
    JZ R0,cepl_sound_eq_true_68
    JMP cepl_sound_if_else_66
cepl_sound_eq_true_68:
    MOV R0,[A3+16]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_sound_if_end_69
    MOV R0,#257
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_69:
    JMP cepl_sound_if_end_67
cepl_sound_if_else_66:
    MOV R0,[A3+16]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_sound_if_end_70
    MOV R0,#257
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_70:
cepl_sound_if_end_67:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_sound_u32_eq_zero_72
    MOV R0,#0
    JMP cepl_sound_u32_eq_done_73
cepl_sound_u32_eq_zero_72:
    MOV R0,#1
cepl_sound_u32_eq_done_73:
    JZ R0,cepl_sound_if_end_71
    MOV R0,#260
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_71:
    MOV R0,[A3+8]
    MOV R1,#33
    SUB R0,R1
    JZ R0,cepl_sound_eq_true_75
    JMP cepl_sound_if_end_74
cepl_sound_eq_true_75:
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
    MOV [A3+28],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#5
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#6
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#40
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#10
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#44
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#14
    MOV R0,[A0]
    MOV [A3+48],R0
    MOV R0,[A3+20]
    JZ R0,cepl_sound_if_end_76
    MOV R0,#259
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_76:
    MOV R0,[A3+24]
    MOV R1,#1
    LT R0,R1
    JZ R0,cepl_sound_if_end_77
    MOV R0,#259
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_77:
    MOV R0,[A3+28]
    MOV [A3+52],R0
    MOV A0,A3
    ADD A0,#52
    MOV R0,[A0]
    MOV R1,#15
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+52]
    JZ R0,cepl_sound_eq_zero_true_79
    JMP cepl_sound_if_end_78
cepl_sound_eq_zero_true_79:
    MOV R0,#261
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_78:
    MOV R0,[A3+32]
    JZ R0,cepl_sound_eq_zero_true_81
    JMP cepl_sound_if_end_80
cepl_sound_eq_zero_true_81:
    MOV R0,#261
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_80:
    MOV R0,[A3+44]
    MOV R1,[A3+46]
    MOV R2,[A3+40]
    MOV R3,[A3+42]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_sound_u32_lt_heq_83
    LT R1,R3
    MOV R0,R1
    JMP cepl_sound_u32_lt_done_84
cepl_sound_u32_lt_heq_83:
    MOV R2,[A3+40]
    MOV R3,[A3+42]
    LT R0,R2
cepl_sound_u32_lt_done_84:
    JZ R0,cepl_sound_if_end_82
    MOV R0,#261
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_82:
    MOV R0,[A3+20]
    LEA A1,cepl_sound_data_cap_major
    MOV [A1],R0
    MOV R0,[A3+24]
    LEA A1,cepl_sound_data_cap_minor
    MOV [A1],R0
    MOV R0,[A3+28]
    LEA A1,cepl_sound_data_cap_waves
    MOV [A1],R0
    MOV R0,[A3+32]
    LEA A1,cepl_sound_data_cap_voices
    MOV [A1],R0
    MOV R0,[A3+36]
    LEA A1,cepl_sound_data_cap_flags
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    LEA A1,cepl_sound_data_cap_min
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#44
    MOV A0,[A1]
    LEA A1,cepl_sound_data_cap_max
    MOV [A1],A0
    MOV R0,[A3+48]
    LEA A1,cepl_sound_data_cap_duration
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_sound_data_has_cap
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_sound_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_last_voice
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_last_event
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_sound_data_last_status
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_74:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+56],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+60],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+64],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+68],R0
    MOV R0,[A3+68]
    JZ R0,cepl_sound_if_end_85
    MOV R0,#268
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_85:
    MOV R0,#3
    MOV R1,[A3+60]
    LT R0,R1
    JZ R0,cepl_sound_if_end_86
    MOV R0,#268
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_86:
    MOV R0,[A3+60]
    JZ R0,cepl_sound_eq_zero_true_89
    JMP cepl_sound_if_else_87
cepl_sound_eq_zero_true_89:
    MOV R0,[A3+64]
    JZ R0,cepl_sound_eq_zero_true_91
    JMP cepl_sound_if_end_90
cepl_sound_eq_zero_true_91:
    MOV R0,#268
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_90:
    JMP cepl_sound_if_end_88
cepl_sound_if_else_87:
    MOV R0,[A3+64]
    JZ R0,cepl_sound_if_end_92
    MOV R0,#268
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_92:
    MOV R0,[A3+56]
    MOV R1,#255
    SUB R0,R1
    JZ R0,cepl_sound_eq_true_94
    JMP cepl_sound_if_end_93
cepl_sound_eq_true_94:
    MOV R0,#262
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_93:
    LEA A0,cepl_sound_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_sound_if_end_95
    MOV R0,[A3+56]
    LEA A1,cepl_sound_data_cap_voices
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_sound_if_else_96
    JMP cepl_sound_if_end_97
cepl_sound_if_else_96:
    MOV R0,#262
    JMP cepl_sound_fn_decode_return_6
cepl_sound_if_end_97:
cepl_sound_if_end_95:
    MOV R0,[A3+56]
    MOV [A3+72],R0
    MOV R0,[A3+60]
    MOV [A3+76],R0
    LEA A0,cepl_sound_array_observed
    MOV R1,[A3+72]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+76]
    MOV [A0],R0
cepl_sound_if_end_88:
    MOV R0,#2
    LEA A1,cepl_sound_data_last_kind
    MOV [A1],R0
    MOV R0,[A3+56]
    LEA A1,cepl_sound_data_last_voice
    MOV [A1],R0
    MOV R0,[A3+60]
    LEA A1,cepl_sound_data_last_event
    MOV [A1],R0
    MOV R0,[A3+64]
    LEA A1,cepl_sound_data_last_status
    MOV [A1],R0
    MOV R0,#0
cepl_sound_fn_decode_return_6:
    MOV A2,[A3]
    ADD A3,#80
    RET A2
cepl_sound_fn_state:
    ADD A3,#-8
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,[A3]
    MOV R1,#255
    LT R0,R1
    JZ R0,cepl_sound_if_else_98
    JMP cepl_sound_if_end_99
cepl_sound_if_else_98:
    MOV R0,#65535
    JMP cepl_sound_fn_state_return_7
cepl_sound_if_end_99:
    LEA A0,cepl_sound_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_sound_if_end_100
    MOV R0,[A3]
    LEA A1,cepl_sound_data_cap_voices
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_sound_if_else_101
    JMP cepl_sound_if_end_102
cepl_sound_if_else_101:
    MOV R0,#65535
    JMP cepl_sound_fn_state_return_7
cepl_sound_if_end_102:
cepl_sound_if_end_100:
    LEA A0,cepl_sound_array_observed
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+4],R0
    MOV R0,[A3+4]
cepl_sound_fn_state_return_7:
    ADD A3,#8
    RET A2
cepl_sound_fn_ready:
    LEA A0,cepl_sound_data_has_cap
    MOV R0,[A0]
cepl_sound_fn_ready_return_8:
    RET A2
cepl_sound_fn_major:
    LEA A0,cepl_sound_data_cap_major
    MOV R0,[A0]
cepl_sound_fn_major_return_9:
    RET A2
cepl_sound_fn_minor:
    LEA A0,cepl_sound_data_cap_minor
    MOV R0,[A0]
cepl_sound_fn_minor_return_10:
    RET A2
cepl_sound_fn_waves:
    LEA A0,cepl_sound_data_cap_waves
    MOV R0,[A0]
cepl_sound_fn_waves_return_11:
    RET A2
cepl_sound_fn_voices:
    LEA A0,cepl_sound_data_cap_voices
    MOV R0,[A0]
cepl_sound_fn_voices_return_12:
    RET A2
cepl_sound_fn_features:
    LEA A0,cepl_sound_data_cap_flags
    MOV R0,[A0]
cepl_sound_fn_features_return_13:
    RET A2
cepl_sound_fn_minfreq:
    LEA A1,cepl_sound_data_cap_min
    MOV A0,[A1]
cepl_sound_fn_minfreq_return_14:
    RET A2
cepl_sound_fn_maxfreq:
    LEA A1,cepl_sound_data_cap_max
    MOV A0,[A1]
cepl_sound_fn_maxfreq_return_15:
    RET A2
cepl_sound_fn_maxduration:
    LEA A0,cepl_sound_data_cap_duration
    MOV R0,[A0]
cepl_sound_fn_maxduration_return_16:
    RET A2
cepl_sound_fn_kind:
    LEA A0,cepl_sound_data_last_kind
    MOV R0,[A0]
cepl_sound_fn_kind_return_17:
    RET A2
cepl_sound_fn_voice:
    LEA A0,cepl_sound_data_last_voice
    MOV R0,[A0]
cepl_sound_fn_voice_return_18:
    RET A2
cepl_sound_fn_event:
    LEA A0,cepl_sound_data_last_event
    MOV R0,[A0]
cepl_sound_fn_event_return_19:
    RET A2
cepl_sound_fn_status:
    LEA A0,cepl_sound_data_last_status
    MOV R0,[A0]
cepl_sound_fn_status_return_20:
    RET A2
; ---- language scalar data ----
cepl_sound_data_has_cap: .word 0
cepl_sound_data_cap_major: .word 0
cepl_sound_data_cap_minor: .word 0
cepl_sound_data_cap_waves: .word 0
cepl_sound_data_cap_voices: .word 0
cepl_sound_data_cap_flags: .word 0
cepl_sound_data_cap_min: .word 0,0
cepl_sound_data_cap_max: .word 0,0
cepl_sound_data_cap_duration: .word 0
cepl_sound_data_last_kind: .word 0
cepl_sound_data_last_voice: .word 0
cepl_sound_data_last_event: .word 0
cepl_sound_data_last_status: .word 0
; ---- language arrays ----
cepl_sound_array_tx: .byte 0,0,0,0,0,0,0,0,0
cepl_sound_array_observed: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
