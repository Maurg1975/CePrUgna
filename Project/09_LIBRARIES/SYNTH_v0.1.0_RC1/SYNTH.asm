cepl_synth_fn_reset:
    MOV R0,#0
    LEA A1,cepl_synth_data_has_cap
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_cap_major
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_cap_minor
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_cap_sources
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_cap_voices
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_cap_flags
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_synth_data_cap_min
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_synth_data_cap_max
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_synth_data_cap_envelope
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_cap_bend
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_cap_ramp
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_last_voice
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_last_event
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_last_status
    MOV [A1],R0
    LEA A0,cepl_synth_array_observed
    MOV R1,#255
    MOV R2,#0
cepl_synth_mem_fill_27:
    JZ R1,cepl_synth_mem_fill_done_28
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_synth_mem_fill_27
cepl_synth_mem_fill_done_28:
cepl_synth_fn_reset_return_0:
    RET A2
cepl_synth_fn_pack8:
    ADD A3,#-20
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_synth_local_fill_29:
    JZ R1,cepl_synth_local_fill_done_30
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_synth_local_fill_29
cepl_synth_local_fill_done_30:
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
    LEA A0,cepl_synth_array_tx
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
cepl_synth_fn_pack8_return_1:
    ADD A3,#20
    RET A2
cepl_synth_fn_request:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#7
    MOV R1,#48
    MOV R2,#0
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_synth_event_bounded_31
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_synth_event_done_32
cepl_synth_event_bounded_31:
    LEA A0,cepl_synth_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_synth_abi_after_33
    JMP A1
cepl_synth_abi_after_33:
cepl_synth_event_done_32:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_synth_fn_request_return_2:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_synth_fn_check_id:
    ADD A3,#-4
    MOV [A3],R0
    LEA A0,cepl_synth_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_synth_eq_zero_true_35
    JMP cepl_synth_if_end_34
cepl_synth_eq_zero_true_35:
    MOV R0,#258
    JMP cepl_synth_fn_check_id_return_3
cepl_synth_if_end_34:
    MOV R0,[A3]
    LEA A1,cepl_synth_data_cap_voices
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_synth_if_end_36
    MOV R0,#0
    JMP cepl_synth_fn_check_id_return_3
cepl_synth_if_end_36:
    MOV R0,#262
cepl_synth_fn_check_id_return_3:
    ADD A3,#4
    RET A2
cepl_synth_fn_envelope:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R2
    MOV [A3+20],R3
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_synth_u32_eq_zero_38
    MOV R0,#0
    JMP cepl_synth_u32_eq_done_39
cepl_synth_u32_eq_zero_38:
    MOV R0,#1
cepl_synth_u32_eq_done_39:
    JZ R0,cepl_synth_if_end_37
    MOV R0,#260
    JMP cepl_synth_fn_envelope_return_4
cepl_synth_if_end_37:
    MOV R0,#255
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_synth_if_end_40
    MOV R0,#265
    JMP cepl_synth_fn_envelope_return_4
cepl_synth_if_end_40:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+8]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A3+12]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A3+16]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A3+20]
    MOV [A0],R0
    MOV R0,#0
cepl_synth_fn_envelope_return_4:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_synth_fn_config:
    ADD A3,#-56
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
    MOV R0,#1
    MOV [A3+40],R0
    MOV R0,#1
    MOV [A3+44],R0
    MOV R0,#0
    MOV [A3+48],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#52
    MOV [A1],A0
    MOV R0,[A3+4]
    CALL A2,cepl_synth_fn_check_id
    MOV [A3+36],R0
    MOV R0,[A3+36]
    JZ R0,cepl_synth_if_end_41
    MOV R0,[A3+36]
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_41:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_synth_u32_eq_zero_43
    MOV R0,#0
    JMP cepl_synth_u32_eq_done_44
cepl_synth_u32_eq_zero_43:
    MOV R0,#1
cepl_synth_u32_eq_done_44:
    JZ R0,cepl_synth_if_end_42
    MOV R0,#260
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_42:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV R0,[A3+8]
    JZ R0,cepl_synth_eq_zero_true_46
    JMP cepl_synth_if_end_45
cepl_synth_eq_zero_true_46:
    MOV R0,#263
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_45:
    MOV R0,#5
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_synth_if_end_47
    MOV R0,#263
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_47:
cepl_synth_while_begin_48:
    MOV R0,[A3+44]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_synth_while_end_49
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_synth_while_begin_48
cepl_synth_while_end_49:
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    LEA A1,cepl_synth_data_cap_sources
    MOV R1,[A1]
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+40]
    JZ R0,cepl_synth_eq_zero_true_51
    JMP cepl_synth_if_end_50
cepl_synth_eq_zero_true_51:
    MOV R0,#263
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_50:
    LEA A0,cepl_synth_data_cap_flags
    MOV R0,[A0]
    MOV [A3+48],R0
    MOV A0,A3
    ADD A0,#48
    MOV R0,[A0]
    MOV R1,#1
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+48]
    JZ R0,cepl_synth_eq_zero_true_53
    JMP cepl_synth_if_end_52
cepl_synth_eq_zero_true_53:
    MOV R0,#267
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_52:
    MOV R0,[A3+8]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_synth_eq_true_55
    JMP cepl_synth_if_end_54
cepl_synth_eq_true_55:
    LEA A0,cepl_synth_data_cap_flags
    MOV R0,[A0]
    MOV [A3+48],R0
    MOV A0,A3
    ADD A0,#48
    MOV R0,[A0]
    MOV R1,#16
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+48]
    JZ R0,cepl_synth_eq_zero_true_57
    JMP cepl_synth_if_end_56
cepl_synth_eq_zero_true_57:
    MOV R0,#267
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_56:
cepl_synth_if_end_54:
    LEA A0,cepl_synth_data_cap_envelope
    MOV R0,[A0]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_synth_if_end_58
    MOV R0,#266
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_58:
    LEA A0,cepl_synth_data_cap_envelope
    MOV R0,[A0]
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_synth_if_end_59
    MOV R0,#266
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_59:
    LEA A0,cepl_synth_data_cap_envelope
    MOV R0,[A0]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_synth_if_end_60
    MOV R0,#266
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_60:
    MOV R0,#255
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_synth_if_end_61
    MOV R0,#265
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_61:
    MOV R0,#127
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_synth_if_end_62
    MOV R0,[A3+16]
    MOV R1,#65409
    LT R0,R1
    JZ R0,cepl_synth_if_end_63
    MOV R0,#269
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_63:
cepl_synth_if_end_62:
    MOV R0,[A3+16]
    JZ R0,cepl_synth_if_end_64
    LEA A0,cepl_synth_data_cap_flags
    MOV R0,[A0]
    MOV [A3+48],R0
    MOV A0,A3
    ADD A0,#48
    MOV R0,[A0]
    MOV R1,#2
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+48]
    JZ R0,cepl_synth_eq_zero_true_66
    JMP cepl_synth_if_end_65
cepl_synth_eq_zero_true_66:
    MOV R0,#267
    JMP cepl_synth_fn_config_return_5
cepl_synth_if_end_65:
cepl_synth_if_end_64:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_synth_fn_pack8
    MOV R0,#1
    MOV R1,[A3+8]
    CALL A2,cepl_synth_fn_pack8
    LEA A0,cepl_synth_array_tx
    MOV A1,A3
    ADD A1,#52
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#52
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A3+20]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#52
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV R0,#6
    MOV R1,[A3+28]
    CALL A2,cepl_synth_fn_pack8
    MOV A1,A3
    ADD A1,#52
    MOV A0,[A1]
    ADD A0,#7
    MOV R0,[A3+32]
    MOV [A0],R0
    MOV R0,#9
    MOV R1,[A3+16]
    CALL A2,cepl_synth_fn_pack8
    MOV R0,#7
    MOV R1,#50
    MOV R2,#10
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_synth_event_bounded_67
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_synth_event_done_68
cepl_synth_event_bounded_67:
    LEA A0,cepl_synth_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_synth_abi_after_69
    JMP A1
cepl_synth_abi_after_69:
cepl_synth_event_done_68:
    MOV [A3+36],R2
    MOV R0,[A3+36]
cepl_synth_fn_config_return_5:
    MOV A2,[A3]
    ADD A3,#56
    RET A2
cepl_synth_fn_noteon:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV [A3+12],R1
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,[A3+4]
    CALL A2,cepl_synth_fn_check_id
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_synth_if_end_70
    MOV R0,[A3+16]
    JMP cepl_synth_fn_noteon_return_6
cepl_synth_if_end_70:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_synth_u32_eq_zero_72
    MOV R0,#1
    JMP cepl_synth_u32_eq_done_73
cepl_synth_u32_eq_zero_72:
    MOV R0,#0
cepl_synth_u32_eq_done_73:
    JZ R0,cepl_synth_if_end_71
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    LEA A1,cepl_synth_data_cap_min
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_synth_u32_lt_heq_75
    LT R1,R3
    MOV R0,R1
    JMP cepl_synth_u32_lt_done_76
cepl_synth_u32_lt_heq_75:
    LEA A1,cepl_synth_data_cap_min
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_synth_u32_lt_done_76:
    JZ R0,cepl_synth_if_end_74
    MOV R0,#264
    JMP cepl_synth_fn_noteon_return_6
cepl_synth_if_end_74:
    LEA A0,cepl_synth_data_cap_max
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+8]
    MOV R3,[A3+10]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_synth_u32_lt_heq_78
    LT R1,R3
    MOV R0,R1
    JMP cepl_synth_u32_lt_done_79
cepl_synth_u32_lt_heq_78:
    MOV R2,[A3+8]
    MOV R3,[A3+10]
    LT R0,R2
cepl_synth_u32_lt_done_79:
    JZ R0,cepl_synth_if_end_77
    MOV R0,#264
    JMP cepl_synth_fn_noteon_return_6
cepl_synth_if_end_77:
cepl_synth_if_end_71:
    MOV R0,#255
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_synth_if_end_80
    MOV R0,#265
    JMP cepl_synth_fn_noteon_return_6
cepl_synth_if_end_80:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_synth_fn_pack8
    LEA A0,cepl_synth_array_tx
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#12
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,#5
    MOV R1,[A3+12]
    CALL A2,cepl_synth_fn_pack8
    MOV R0,#7
    MOV R1,#51
    MOV R2,#6
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_synth_event_bounded_81
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_synth_event_done_82
cepl_synth_event_bounded_81:
    LEA A0,cepl_synth_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_synth_abi_after_83
    JMP A1
cepl_synth_abi_after_83:
cepl_synth_event_done_82:
    MOV [A3+16],R2
    MOV R0,[A3+16]
cepl_synth_fn_noteon_return_6:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_synth_fn_noteoff:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#255
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_synth_if_end_84
    MOV R0,#262
    JMP cepl_synth_fn_noteoff_return_7
cepl_synth_if_end_84:
    LEA A0,cepl_synth_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_synth_if_end_85
    MOV R0,[A3+4]
    LEA A1,cepl_synth_data_cap_voices
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_synth_if_else_86
    JMP cepl_synth_if_end_87
cepl_synth_if_else_86:
    MOV R0,#262
    JMP cepl_synth_fn_noteoff_return_7
cepl_synth_if_end_87:
cepl_synth_if_end_85:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_synth_fn_pack8
    MOV R0,#7
    MOV R1,#52
    MOV R2,#1
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_synth_event_bounded_88
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_synth_event_done_89
cepl_synth_event_bounded_88:
    LEA A0,cepl_synth_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_synth_abi_after_90
    JMP A1
cepl_synth_abi_after_90:
cepl_synth_event_done_89:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_synth_fn_noteoff_return_7:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_synth_fn_bend:
    ADD A3,#-32
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,[A3+4]
    CALL A2,cepl_synth_fn_check_id
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_synth_if_end_91
    MOV R0,[A3+16]
    JMP cepl_synth_fn_bend_return_8
cepl_synth_if_end_91:
    LEA A0,cepl_synth_data_cap_flags
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,#4
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+20]
    JZ R0,cepl_synth_eq_zero_true_93
    JMP cepl_synth_if_end_92
cepl_synth_eq_zero_true_93:
    MOV R0,#267
    JMP cepl_synth_fn_bend_return_8
cepl_synth_if_end_92:
    MOV R0,[A3+8]
    MOV [A3+24],R0
    MOV R0,#32767
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_synth_if_end_94
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    NAND R0,R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_synth_if_end_94:
    LEA A0,cepl_synth_data_cap_bend
    MOV R0,[A0]
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_synth_if_end_95
    MOV R0,#270
    JMP cepl_synth_fn_bend_return_8
cepl_synth_if_end_95:
    LEA A0,cepl_synth_data_cap_ramp
    MOV R0,[A0]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_synth_if_end_96
    MOV R0,#271
    JMP cepl_synth_fn_bend_return_8
cepl_synth_if_end_96:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_synth_fn_pack8
    LEA A0,cepl_synth_array_tx
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A3+8]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A3+12]
    MOV [A0],R0
    MOV R0,#7
    MOV R1,#53
    MOV R2,#5
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_synth_event_bounded_97
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_synth_event_done_98
cepl_synth_event_bounded_97:
    LEA A0,cepl_synth_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_synth_abi_after_99
    JMP A1
cepl_synth_abi_after_99:
cepl_synth_event_done_98:
    MOV [A3+16],R2
    MOV R0,[A3+16]
cepl_synth_fn_bend_return_8:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_synth_fn_stopall:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#7
    MOV R1,#55
    MOV R2,#0
    MOV R3,#10
    LT R3,R2
    JZ R3,cepl_synth_event_bounded_100
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_synth_event_done_101
cepl_synth_event_bounded_100:
    LEA A0,cepl_synth_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_synth_abi_after_102
    JMP A1
cepl_synth_abi_after_102:
cepl_synth_event_done_101:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_synth_fn_stopall_return_9:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_synth_fn_decode:
    ADD A3,#-88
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
    MOV R0,#0
    MOV [A3+80],R0
    MOV R0,#0
    MOV [A3+84],R0
    MOV R0,[A3+4]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_synth_if_end_103
    MOV R0,#256
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_103:
    MOV R0,[A3+8]
    MOV R1,#49
    SUB R0,R1
    JZ R0,cepl_synth_if_end_104
    MOV R0,[A3+8]
    MOV R1,#54
    SUB R0,R1
    JZ R0,cepl_synth_if_end_105
    MOV R0,#256
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_105:
cepl_synth_if_end_104:
    MOV R0,[A3+8]
    MOV R1,#49
    SUB R0,R1
    JZ R0,cepl_synth_eq_true_108
    JMP cepl_synth_if_else_106
cepl_synth_eq_true_108:
    MOV R0,[A3+16]
    MOV R1,#20
    SUB R0,R1
    JZ R0,cepl_synth_if_end_109
    MOV R0,#257
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_109:
    JMP cepl_synth_if_end_107
cepl_synth_if_else_106:
    MOV R0,[A3+16]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_synth_if_end_110
    MOV R0,#257
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_110:
cepl_synth_if_end_107:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_synth_u32_eq_zero_112
    MOV R0,#0
    JMP cepl_synth_u32_eq_done_113
cepl_synth_u32_eq_zero_112:
    MOV R0,#1
cepl_synth_u32_eq_done_113:
    JZ R0,cepl_synth_if_end_111
    MOV R0,#260
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_111:
    MOV R0,[A3+8]
    MOV R1,#49
    SUB R0,R1
    JZ R0,cepl_synth_eq_true_115
    JMP cepl_synth_if_end_114
cepl_synth_eq_true_115:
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
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#16
    MOV R0,[A0]
    MOV [A3+52],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#18
    MOV R0,[A0]
    MOV [A3+56],R0
    MOV R0,[A3+20]
    JZ R0,cepl_synth_if_end_116
    MOV R0,#259
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_116:
    MOV R0,[A3+24]
    MOV R1,#1
    LT R0,R1
    JZ R0,cepl_synth_if_end_117
    MOV R0,#259
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_117:
    MOV R0,[A3+28]
    MOV [A3+60],R0
    MOV A0,A3
    ADD A0,#60
    MOV R0,[A0]
    MOV R1,#31
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+60]
    JZ R0,cepl_synth_eq_zero_true_119
    JMP cepl_synth_if_end_118
cepl_synth_eq_zero_true_119:
    MOV R0,#261
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_118:
    MOV R0,[A3+32]
    JZ R0,cepl_synth_eq_zero_true_121
    JMP cepl_synth_if_end_120
cepl_synth_eq_zero_true_121:
    MOV R0,#261
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_120:
    MOV R0,[A3+44]
    MOV R1,[A3+46]
    MOV R2,[A3+40]
    MOV R3,[A3+42]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_synth_u32_lt_heq_123
    LT R1,R3
    MOV R0,R1
    JMP cepl_synth_u32_lt_done_124
cepl_synth_u32_lt_heq_123:
    MOV R2,[A3+40]
    MOV R3,[A3+42]
    LT R0,R2
cepl_synth_u32_lt_done_124:
    JZ R0,cepl_synth_if_end_122
    MOV R0,#261
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_122:
    MOV R0,[A3+20]
    LEA A1,cepl_synth_data_cap_major
    MOV [A1],R0
    MOV R0,[A3+24]
    LEA A1,cepl_synth_data_cap_minor
    MOV [A1],R0
    MOV R0,[A3+28]
    LEA A1,cepl_synth_data_cap_sources
    MOV [A1],R0
    MOV R0,[A3+32]
    LEA A1,cepl_synth_data_cap_voices
    MOV [A1],R0
    MOV R0,[A3+36]
    LEA A1,cepl_synth_data_cap_flags
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    LEA A1,cepl_synth_data_cap_min
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#44
    MOV A0,[A1]
    LEA A1,cepl_synth_data_cap_max
    MOV [A1],A0
    MOV R0,[A3+48]
    LEA A1,cepl_synth_data_cap_envelope
    MOV [A1],R0
    MOV R0,[A3+52]
    LEA A1,cepl_synth_data_cap_bend
    MOV [A1],R0
    MOV R0,[A3+56]
    LEA A1,cepl_synth_data_cap_ramp
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_synth_data_has_cap
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_synth_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_last_voice
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_last_event
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_synth_data_last_status
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_114:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+64],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+68],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+72],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+76],R0
    MOV R0,[A3+76]
    JZ R0,cepl_synth_if_end_125
    MOV R0,#268
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_125:
    MOV R0,#7
    MOV R1,[A3+68]
    LT R0,R1
    JZ R0,cepl_synth_if_end_126
    MOV R0,#268
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_126:
    MOV R0,[A3+68]
    JZ R0,cepl_synth_eq_zero_true_129
    JMP cepl_synth_if_else_127
cepl_synth_eq_zero_true_129:
    MOV R0,[A3+72]
    JZ R0,cepl_synth_eq_zero_true_131
    JMP cepl_synth_if_end_130
cepl_synth_eq_zero_true_131:
    MOV R0,#268
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_130:
    JMP cepl_synth_if_end_128
cepl_synth_if_else_127:
    MOV R0,[A3+72]
    JZ R0,cepl_synth_if_end_132
    MOV R0,#268
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_132:
    MOV R0,[A3+64]
    MOV R1,#255
    SUB R0,R1
    JZ R0,cepl_synth_eq_true_134
    JMP cepl_synth_if_end_133
cepl_synth_eq_true_134:
    MOV R0,#262
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_133:
    LEA A0,cepl_synth_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_synth_if_end_135
    MOV R0,[A3+64]
    LEA A1,cepl_synth_data_cap_voices
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_synth_if_else_136
    JMP cepl_synth_if_end_137
cepl_synth_if_else_136:
    MOV R0,#262
    JMP cepl_synth_fn_decode_return_10
cepl_synth_if_end_137:
cepl_synth_if_end_135:
    MOV R0,[A3+64]
    MOV [A3+80],R0
    MOV R0,[A3+68]
    MOV [A3+84],R0
    LEA A0,cepl_synth_array_observed
    MOV R1,[A3+80]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+84]
    MOV [A0],R0
cepl_synth_if_end_128:
    MOV R0,#2
    LEA A1,cepl_synth_data_last_kind
    MOV [A1],R0
    MOV R0,[A3+64]
    LEA A1,cepl_synth_data_last_voice
    MOV [A1],R0
    MOV R0,[A3+68]
    LEA A1,cepl_synth_data_last_event
    MOV [A1],R0
    MOV R0,[A3+72]
    LEA A1,cepl_synth_data_last_status
    MOV [A1],R0
    MOV R0,#0
cepl_synth_fn_decode_return_10:
    MOV A2,[A3]
    ADD A3,#88
    RET A2
cepl_synth_fn_state:
    ADD A3,#-8
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,[A3]
    MOV R1,#255
    LT R0,R1
    JZ R0,cepl_synth_if_else_138
    JMP cepl_synth_if_end_139
cepl_synth_if_else_138:
    MOV R0,#65535
    JMP cepl_synth_fn_state_return_11
cepl_synth_if_end_139:
    LEA A0,cepl_synth_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_synth_if_end_140
    MOV R0,[A3]
    LEA A1,cepl_synth_data_cap_voices
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_synth_if_else_141
    JMP cepl_synth_if_end_142
cepl_synth_if_else_141:
    MOV R0,#65535
    JMP cepl_synth_fn_state_return_11
cepl_synth_if_end_142:
cepl_synth_if_end_140:
    LEA A0,cepl_synth_array_observed
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+4],R0
    MOV R0,[A3+4]
cepl_synth_fn_state_return_11:
    ADD A3,#8
    RET A2
cepl_synth_fn_ready:
    LEA A0,cepl_synth_data_has_cap
    MOV R0,[A0]
cepl_synth_fn_ready_return_12:
    RET A2
cepl_synth_fn_major:
    LEA A0,cepl_synth_data_cap_major
    MOV R0,[A0]
cepl_synth_fn_major_return_13:
    RET A2
cepl_synth_fn_minor:
    LEA A0,cepl_synth_data_cap_minor
    MOV R0,[A0]
cepl_synth_fn_minor_return_14:
    RET A2
cepl_synth_fn_sources:
    LEA A0,cepl_synth_data_cap_sources
    MOV R0,[A0]
cepl_synth_fn_sources_return_15:
    RET A2
cepl_synth_fn_voices:
    LEA A0,cepl_synth_data_cap_voices
    MOV R0,[A0]
cepl_synth_fn_voices_return_16:
    RET A2
cepl_synth_fn_features:
    LEA A0,cepl_synth_data_cap_flags
    MOV R0,[A0]
cepl_synth_fn_features_return_17:
    RET A2
cepl_synth_fn_minfreq:
    LEA A1,cepl_synth_data_cap_min
    MOV A0,[A1]
cepl_synth_fn_minfreq_return_18:
    RET A2
cepl_synth_fn_maxfreq:
    LEA A1,cepl_synth_data_cap_max
    MOV A0,[A1]
cepl_synth_fn_maxfreq_return_19:
    RET A2
cepl_synth_fn_maxenvelope:
    LEA A0,cepl_synth_data_cap_envelope
    MOV R0,[A0]
cepl_synth_fn_maxenvelope_return_20:
    RET A2
cepl_synth_fn_kind:
    LEA A0,cepl_synth_data_last_kind
    MOV R0,[A0]
cepl_synth_fn_kind_return_21:
    RET A2
cepl_synth_fn_voice:
    LEA A0,cepl_synth_data_last_voice
    MOV R0,[A0]
cepl_synth_fn_voice_return_22:
    RET A2
cepl_synth_fn_event:
    LEA A0,cepl_synth_data_last_event
    MOV R0,[A0]
cepl_synth_fn_event_return_23:
    RET A2
cepl_synth_fn_status:
    LEA A0,cepl_synth_data_last_status
    MOV R0,[A0]
cepl_synth_fn_status_return_24:
    RET A2
cepl_synth_fn_maxbend:
    LEA A0,cepl_synth_data_cap_bend
    MOV R0,[A0]
cepl_synth_fn_maxbend_return_25:
    RET A2
cepl_synth_fn_maxramp:
    LEA A0,cepl_synth_data_cap_ramp
    MOV R0,[A0]
cepl_synth_fn_maxramp_return_26:
    RET A2
; ---- language scalar data ----
cepl_synth_data_has_cap: .word 0
cepl_synth_data_cap_major: .word 0
cepl_synth_data_cap_minor: .word 0
cepl_synth_data_cap_sources: .word 0
cepl_synth_data_cap_voices: .word 0
cepl_synth_data_cap_flags: .word 0
cepl_synth_data_cap_min: .word 0,0
cepl_synth_data_cap_max: .word 0,0
cepl_synth_data_cap_envelope: .word 0
cepl_synth_data_cap_bend: .word 0
cepl_synth_data_cap_ramp: .word 0
cepl_synth_data_last_kind: .word 0
cepl_synth_data_last_voice: .word 0
cepl_synth_data_last_event: .word 0
cepl_synth_data_last_status: .word 0
; ---- language arrays ----
cepl_synth_array_tx: .byte 0,0,0,0,0,0,0,0,0,0
cepl_synth_array_observed: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
