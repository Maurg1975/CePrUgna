cepl_pcm_fn_clear_stream:
    MOV R0,#0
    LEA A1,cepl_pcm_data_phase
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cfg_rate
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cfg_buffer
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cfg_data
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_available
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_next_seq
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_request_min
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_request_max
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_request_buffer
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_request_data
    MOV [A1],R0
cepl_pcm_fn_clear_stream_return_0:
    RET A2
cepl_pcm_fn_reset:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,cepl_pcm_fn_clear_stream
    MOV R0,#0
    LEA A1,cepl_pcm_data_has_cap
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_major
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_minor
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_classes
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_formats
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_channels
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_data
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_min
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_max
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_bps
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_cap_buffer
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_last_status
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_last_delta
    MOV [A1],R0
cepl_pcm_fn_reset_return_1:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_pcm_fn_request:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#7
    MOV R1,#1
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_pcm_event_bounded_31
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_pcm_event_done_32
cepl_pcm_event_bounded_31:
    LEA A0,cepl_pcm_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_pcm_abi_after_33
    JMP A1
cepl_pcm_abi_after_33:
cepl_pcm_event_done_32:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_pcm_fn_request_return_2:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_pcm_fn_config:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_pcm_data_has_cap
    MOV R0,[A0]
    JZ R0,cepl_pcm_eq_zero_true_35
    JMP cepl_pcm_if_end_34
cepl_pcm_eq_zero_true_35:
    MOV R0,#258
    JMP cepl_pcm_fn_config_return_3
cepl_pcm_if_end_34:
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
    JZ R0,cepl_pcm_if_end_36
    MOV R0,#270
    JMP cepl_pcm_fn_config_return_3
cepl_pcm_if_end_36:
    MOV R0,[A3+4]
    LEA A1,cepl_pcm_data_cap_min
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_37
    MOV R0,#262
    JMP cepl_pcm_fn_config_return_3
cepl_pcm_if_end_37:
    LEA A0,cepl_pcm_data_cap_max
    MOV R0,[A0]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_38
    MOV R0,#262
    JMP cepl_pcm_fn_config_return_3
cepl_pcm_if_end_38:
    MOV R0,[A3+8]
    JZ R0,cepl_pcm_eq_zero_true_40
    JMP cepl_pcm_if_end_39
cepl_pcm_eq_zero_true_40:
    MOV R0,#263
    JMP cepl_pcm_fn_config_return_3
cepl_pcm_if_end_39:
    LEA A0,cepl_pcm_data_cap_buffer
    MOV R0,[A0]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_41
    MOV R0,#263
    JMP cepl_pcm_fn_config_return_3
cepl_pcm_if_end_41:
    LEA A0,cepl_pcm_array_tx
    MOV R0,#1
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_pcm_array_tx
    ADD A0,#1
    MOV R0,#1
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_pcm_array_tx
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A3+4]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A3+8]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A3+20]
    MOV [A0],R0
    MOV R0,#7
    MOV R1,#3
    MOV R2,#8
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_pcm_event_bounded_42
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_pcm_event_done_43
cepl_pcm_event_bounded_42:
    LEA A0,cepl_pcm_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_pcm_abi_after_44
    JMP A1
cepl_pcm_abi_after_44:
cepl_pcm_event_done_43:
    MOV [A3+12],R2
    MOV R0,[A3+12]
    JZ R0,cepl_pcm_if_end_45
    MOV R0,[A3+12]
    JMP cepl_pcm_fn_config_return_3
cepl_pcm_if_end_45:
    CALL A2,cepl_pcm_fn_clear_stream
    MOV R0,#1
    LEA A1,cepl_pcm_data_phase
    MOV [A1],R0
    LEA A0,cepl_pcm_data_cap_min
    MOV R0,[A0]
    LEA A1,cepl_pcm_data_request_min
    MOV [A1],R0
    LEA A0,cepl_pcm_data_cap_max
    MOV R0,[A0]
    LEA A1,cepl_pcm_data_request_max
    MOV [A1],R0
    LEA A0,cepl_pcm_data_cap_buffer
    MOV R0,[A0]
    LEA A1,cepl_pcm_data_request_buffer
    MOV [A1],R0
    LEA A0,cepl_pcm_data_cap_data
    MOV R0,[A0]
    LEA A1,cepl_pcm_data_request_data
    MOV [A1],R0
    MOV R0,#0
cepl_pcm_fn_config_return_3:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_pcm_fn_send:
    ADD A3,#-40
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#2
    MOV [A3+32],R0
    MOV R0,#0
    MOV [A3+36],R0
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    JZ R0,cepl_pcm_if_end_46
    MOV R0,#267
    JMP cepl_pcm_fn_send_return_4
cepl_pcm_if_end_46:
    MOV R0,[A3+8]
    JZ R0,cepl_pcm_eq_zero_true_48
    JMP cepl_pcm_if_end_47
cepl_pcm_eq_zero_true_48:
    MOV R0,#264
    JMP cepl_pcm_fn_send_return_4
cepl_pcm_if_end_47:
    LEA A0,cepl_pcm_data_cfg_data
    MOV R0,[A0]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_49
    MOV R0,#264
    JMP cepl_pcm_fn_send_return_4
cepl_pcm_if_end_49:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_50
    MOV R0,#265
    JMP cepl_pcm_fn_send_return_4
cepl_pcm_if_end_50:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_pcm_u32_eq_zero_52
    MOV R0,#0
    JMP cepl_pcm_u32_eq_done_53
cepl_pcm_u32_eq_zero_52:
    MOV R0,#1
cepl_pcm_u32_eq_done_53:
    JZ R0,cepl_pcm_if_end_51
    MOV R0,#260
    JMP cepl_pcm_fn_send_return_4
cepl_pcm_if_end_51:
    LEA A0,cepl_pcm_data_available
    MOV R0,[A0]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_54
    MOV R0,#266
    JMP cepl_pcm_fn_send_return_4
cepl_pcm_if_end_54:
    LEA A0,cepl_pcm_array_tx
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    LEA A1,cepl_pcm_data_next_seq
    MOV R0,[A1]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
cepl_pcm_while_begin_55:
    MOV R0,[A3+28]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_pcm_while_end_56
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+36],R0
    LEA A0,cepl_pcm_array_tx
    MOV R1,[A3+32]
    ADD A0,R1
    MOV R0,[A3+36]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_pcm_while_begin_55
cepl_pcm_while_end_56:
    MOV R0,#7
    MOV R1,#5
    MOV R2,[A3+32]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_pcm_event_bounded_57
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_pcm_event_done_58
cepl_pcm_event_bounded_57:
    LEA A0,cepl_pcm_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_pcm_abi_after_59
    JMP A1
cepl_pcm_abi_after_59:
cepl_pcm_event_done_58:
    MOV [A3+16],R2
    MOV R0,[A3+16]
    JZ R0,cepl_pcm_if_end_60
    MOV R0,[A3+16]
    JMP cepl_pcm_fn_send_return_4
cepl_pcm_if_end_60:
    LEA A0,cepl_pcm_data_available
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    MOV [A0],R0
    LEA A0,cepl_pcm_data_next_seq
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#0
cepl_pcm_fn_send_return_4:
    MOV A2,[A3]
    ADD A3,#40
    RET A2
cepl_pcm_fn_start:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    JZ R0,cepl_pcm_if_end_61
    MOV R0,#267
    JMP cepl_pcm_fn_start_return_5
cepl_pcm_if_end_61:
    MOV R0,#7
    MOV R1,#7
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_pcm_event_bounded_62
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_pcm_event_done_63
cepl_pcm_event_bounded_62:
    LEA A0,cepl_pcm_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_pcm_abi_after_64
    JMP A1
cepl_pcm_abi_after_64:
cepl_pcm_event_done_63:
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_pcm_eq_zero_true_66
    JMP cepl_pcm_if_end_65
cepl_pcm_eq_zero_true_66:
    MOV R0,#4
    LEA A1,cepl_pcm_data_phase
    MOV [A1],R0
cepl_pcm_if_end_65:
    MOV R0,[A3+4]
cepl_pcm_fn_start_return_5:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_pcm_fn_stop:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#7
    MOV R1,#8
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_pcm_event_bounded_67
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_pcm_event_done_68
cepl_pcm_event_bounded_67:
    LEA A0,cepl_pcm_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_pcm_abi_after_69
    JMP A1
cepl_pcm_abi_after_69:
cepl_pcm_event_done_68:
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_pcm_eq_zero_true_71
    JMP cepl_pcm_if_end_70
cepl_pcm_eq_zero_true_71:
    CALL A2,cepl_pcm_fn_clear_stream
cepl_pcm_if_end_70:
    MOV R0,[A3+4]
cepl_pcm_fn_stop_return_6:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_pcm_fn_flush:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#7
    MOV R1,#9
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_pcm_event_bounded_72
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_pcm_event_done_73
cepl_pcm_event_bounded_72:
    LEA A0,cepl_pcm_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_pcm_abi_after_74
    JMP A1
cepl_pcm_abi_after_74:
cepl_pcm_event_done_73:
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_pcm_eq_zero_true_76
    JMP cepl_pcm_if_end_75
cepl_pcm_eq_zero_true_76:
    CALL A2,cepl_pcm_fn_clear_stream
cepl_pcm_if_end_75:
    MOV R0,[A3+4]
cepl_pcm_fn_flush_return_7:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_pcm_fn_decode:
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
    MOV R0,#0
    MOV [A3+40],R0
    MOV R0,#0
    MOV [A3+44],R0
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
    JZ R0,cepl_pcm_if_end_77
    MOV R0,#256
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_77:
    MOV R0,[A3+8]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_78
    MOV R0,[A3+8]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_79
    MOV R0,[A3+8]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_80
    MOV R0,#256
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_80:
cepl_pcm_if_end_79:
cepl_pcm_if_end_78:
    MOV R0,[A3+8]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_pcm_eq_true_83
    JMP cepl_pcm_if_else_81
cepl_pcm_eq_true_83:
    MOV R0,[A3+16]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_84
    MOV R0,#257
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_84:
    JMP cepl_pcm_if_end_82
cepl_pcm_if_else_81:
    MOV R0,[A3+8]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_pcm_eq_true_87
    JMP cepl_pcm_if_else_85
cepl_pcm_eq_true_87:
    MOV R0,[A3+16]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_88
    MOV R0,#257
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_88:
    JMP cepl_pcm_if_end_86
cepl_pcm_if_else_85:
    MOV R0,[A3+16]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_89
    MOV R0,#257
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_89:
cepl_pcm_if_end_86:
cepl_pcm_if_end_82:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_pcm_u32_eq_zero_91
    MOV R0,#0
    JMP cepl_pcm_u32_eq_done_92
cepl_pcm_u32_eq_zero_91:
    MOV R0,#1
cepl_pcm_u32_eq_done_92:
    JZ R0,cepl_pcm_if_end_90
    MOV R0,#260
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_90:
    MOV R0,[A3+8]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_pcm_eq_true_94
    JMP cepl_pcm_if_end_93
cepl_pcm_eq_true_94:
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
    MOV [A3+32],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#7
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+40],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#8
    MOV R0,[A0]
    MOV [A3+44],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#10
    MOV R0,[A0]
    MOV [A3+48],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#12
    MOV R0,[A0]
    MOV [A3+52],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#14
    MOV R0,[A0]
    MOV [A3+56],R0
    MOV R0,[A3+20]
    JZ R0,cepl_pcm_if_end_95
    MOV R0,#259
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_95:
    MOV R0,[A3+24]
    JZ R0,cepl_pcm_eq_zero_true_97
    JMP cepl_pcm_if_end_96
cepl_pcm_eq_zero_true_97:
    MOV R0,#259
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_96:
    MOV R0,[A3+28]
    MOV [A3+60],R0
    MOV A0,A3
    ADD A0,#60
    MOV R0,[A0]
    MOV R1,#1
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+60]
    JZ R0,cepl_pcm_eq_zero_true_99
    JMP cepl_pcm_if_end_98
cepl_pcm_eq_zero_true_99:
    MOV R0,#261
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_98:
    MOV R0,[A3+32]
    MOV [A3+60],R0
    MOV A0,A3
    ADD A0,#60
    MOV R0,[A0]
    MOV R1,#1
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+60]
    JZ R0,cepl_pcm_eq_zero_true_101
    JMP cepl_pcm_if_end_100
cepl_pcm_eq_zero_true_101:
    MOV R0,#261
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_100:
    MOV R0,[A3+36]
    MOV [A3+60],R0
    MOV A0,A3
    ADD A0,#60
    MOV R0,[A0]
    MOV R1,#1
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+60]
    JZ R0,cepl_pcm_eq_zero_true_103
    JMP cepl_pcm_if_end_102
cepl_pcm_eq_zero_true_103:
    MOV R0,#261
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_102:
    MOV R0,[A3+40]
    JZ R0,cepl_pcm_eq_zero_true_105
    JMP cepl_pcm_if_end_104
cepl_pcm_eq_zero_true_105:
    MOV R0,#261
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_104:
    MOV R0,#253
    MOV R1,[A3+40]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_106
    MOV R0,#261
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_106:
    MOV R0,[A3+44]
    JZ R0,cepl_pcm_eq_zero_true_108
    JMP cepl_pcm_if_end_107
cepl_pcm_eq_zero_true_108:
    MOV R0,#261
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_107:
    MOV R0,[A3+48]
    MOV R1,[A3+44]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_109
    MOV R0,#261
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_109:
    MOV R0,[A3+56]
    JZ R0,cepl_pcm_eq_zero_true_111
    JMP cepl_pcm_if_end_110
cepl_pcm_eq_zero_true_111:
    MOV R0,#261
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_110:
    MOV R0,[A3+20]
    LEA A1,cepl_pcm_data_cap_major
    MOV [A1],R0
    MOV R0,[A3+24]
    LEA A1,cepl_pcm_data_cap_minor
    MOV [A1],R0
    MOV R0,[A3+28]
    LEA A1,cepl_pcm_data_cap_classes
    MOV [A1],R0
    MOV R0,[A3+32]
    LEA A1,cepl_pcm_data_cap_formats
    MOV [A1],R0
    MOV R0,[A3+36]
    LEA A1,cepl_pcm_data_cap_channels
    MOV [A1],R0
    MOV R0,[A3+40]
    LEA A1,cepl_pcm_data_cap_data
    MOV [A1],R0
    MOV R0,[A3+44]
    LEA A1,cepl_pcm_data_cap_min
    MOV [A1],R0
    MOV R0,[A3+48]
    LEA A1,cepl_pcm_data_cap_max
    MOV [A1],R0
    MOV R0,[A3+52]
    LEA A1,cepl_pcm_data_cap_bps
    MOV [A1],R0
    MOV R0,[A3+56]
    LEA A1,cepl_pcm_data_cap_buffer
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_pcm_data_has_cap
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_pcm_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_last_status
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_last_delta
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_93:
    MOV R0,[A3+8]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_pcm_eq_true_113
    JMP cepl_pcm_if_end_112
cepl_pcm_eq_true_113:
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
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+72],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+76],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV [A3+56],R0
    MOV R0,[A3+72]
    JZ R0,cepl_pcm_if_end_114
    MOV R0,#268
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_114:
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_115
    MOV R0,#269
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_115:
    MOV R0,[A3+64]
    JZ R0,cepl_pcm_eq_zero_true_118
    JMP cepl_pcm_if_else_116
cepl_pcm_eq_zero_true_118:
    MOV R0,[A3+68]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_119
    MOV R0,#268
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_119:
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_120
    MOV R0,#268
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_120:
    MOV R0,[A3+76]
    LEA A1,cepl_pcm_data_request_min
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_121
    MOV R0,#268
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_121:
    LEA A0,cepl_pcm_data_request_max
    MOV R0,[A0]
    MOV R1,[A3+76]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_122
    MOV R0,#268
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_122:
    MOV R0,[A3+56]
    JZ R0,cepl_pcm_eq_zero_true_124
    JMP cepl_pcm_if_end_123
cepl_pcm_eq_zero_true_124:
    MOV R0,#268
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_123:
    LEA A0,cepl_pcm_data_request_buffer
    MOV R0,[A0]
    MOV R1,[A3+56]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_125
    MOV R0,#268
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_125:
    MOV R0,[A3+76]
    LEA A1,cepl_pcm_data_cfg_rate
    MOV [A1],R0
    MOV R0,[A3+56]
    LEA A1,cepl_pcm_data_cfg_buffer
    MOV [A1],R0
    LEA A0,cepl_pcm_data_request_data
    MOV R0,[A0]
    LEA A1,cepl_pcm_data_cfg_data
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_available
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_next_seq
    MOV [A1],R0
    MOV R0,#2
    LEA A1,cepl_pcm_data_phase
    MOV [A1],R0
    JMP cepl_pcm_if_end_117
cepl_pcm_if_else_116:
    CALL A2,cepl_pcm_fn_clear_stream
cepl_pcm_if_end_117:
    MOV R0,#2
    LEA A1,cepl_pcm_data_last_kind
    MOV [A1],R0
    MOV R0,[A3+64]
    LEA A1,cepl_pcm_data_last_status
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_last_delta
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_112:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+80],R0
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    JZ R0,cepl_pcm_if_end_126
    MOV R0,#269
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_126:
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_pcm_eq_true_129
    JMP cepl_pcm_if_else_127
cepl_pcm_eq_true_129:
    MOV R0,[A3+80]
    LEA A1,cepl_pcm_data_cfg_buffer
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_pcm_if_end_130
    MOV R0,#271
    JMP cepl_pcm_fn_decode_return_8
cepl_pcm_if_end_130:
    MOV R0,[A3+80]
    LEA A1,cepl_pcm_data_available
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_pcm_data_phase
    MOV [A1],R0
    JMP cepl_pcm_if_end_128
cepl_pcm_if_else_127:
    LEA A0,cepl_pcm_data_cfg_buffer
    MOV R0,[A0]
    MOV [A3+84],R0
    MOV A0,A3
    ADD A0,#84
    MOV R0,[A0]
    LEA A1,cepl_pcm_data_available
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+80]
    MOV R1,[A3+84]
    LT R0,R1
    JZ R0,cepl_pcm_if_end_131
    MOV R0,[A3+80]
    MOV [A3+84],R0
cepl_pcm_if_end_131:
    LEA A0,cepl_pcm_data_available
    MOV R0,[A0]
    MOV R1,[A3+84]
    ADD R0,R1
    MOV [A0],R0
cepl_pcm_if_end_128:
    MOV R0,#3
    LEA A1,cepl_pcm_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_pcm_data_last_status
    MOV [A1],R0
    MOV R0,[A3+80]
    LEA A1,cepl_pcm_data_last_delta
    MOV [A1],R0
    MOV R0,#0
cepl_pcm_fn_decode_return_8:
    MOV A2,[A3]
    ADD A3,#88
    RET A2
cepl_pcm_fn_outstanding:
    ADD A3,#-4
    MOV R0,#0
    MOV [A3],R0
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    JZ R0,cepl_pcm_if_end_132
    MOV R0,#0
    JMP cepl_pcm_fn_outstanding_return_9
cepl_pcm_if_end_132:
    LEA A0,cepl_pcm_data_cfg_buffer
    MOV R0,[A0]
    MOV [A3],R0
    MOV A0,A3
    MOV R0,[A0]
    LEA A1,cepl_pcm_data_available
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3]
cepl_pcm_fn_outstanding_return_9:
    ADD A3,#4
    RET A2
cepl_pcm_fn_drained:
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    JZ R0,cepl_pcm_if_end_133
    MOV R0,#0
    JMP cepl_pcm_fn_drained_return_10
cepl_pcm_if_end_133:
    LEA A0,cepl_pcm_data_available
    MOV R0,[A0]
    LEA A1,cepl_pcm_data_cfg_buffer
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_pcm_eq_true_135
    JMP cepl_pcm_if_end_134
cepl_pcm_eq_true_135:
    MOV R0,#1
    JMP cepl_pcm_fn_drained_return_10
cepl_pcm_if_end_134:
    MOV R0,#0
cepl_pcm_fn_drained_return_10:
    RET A2
cepl_pcm_fn_ready:
    LEA A0,cepl_pcm_data_has_cap
    MOV R0,[A0]
cepl_pcm_fn_ready_return_11:
    RET A2
cepl_pcm_fn_state:
    LEA A0,cepl_pcm_data_phase
    MOV R0,[A0]
cepl_pcm_fn_state_return_12:
    RET A2
cepl_pcm_fn_major:
    LEA A0,cepl_pcm_data_cap_major
    MOV R0,[A0]
cepl_pcm_fn_major_return_13:
    RET A2
cepl_pcm_fn_minor:
    LEA A0,cepl_pcm_data_cap_minor
    MOV R0,[A0]
cepl_pcm_fn_minor_return_14:
    RET A2
cepl_pcm_fn_classes:
    LEA A0,cepl_pcm_data_cap_classes
    MOV R0,[A0]
cepl_pcm_fn_classes_return_15:
    RET A2
cepl_pcm_fn_formats:
    LEA A0,cepl_pcm_data_cap_formats
    MOV R0,[A0]
cepl_pcm_fn_formats_return_16:
    RET A2
cepl_pcm_fn_channels:
    LEA A0,cepl_pcm_data_cap_channels
    MOV R0,[A0]
cepl_pcm_fn_channels_return_17:
    RET A2
cepl_pcm_fn_maxdata:
    LEA A0,cepl_pcm_data_cap_data
    MOV R0,[A0]
cepl_pcm_fn_maxdata_return_18:
    RET A2
cepl_pcm_fn_minrate:
    LEA A0,cepl_pcm_data_cap_min
    MOV R0,[A0]
cepl_pcm_fn_minrate_return_19:
    RET A2
cepl_pcm_fn_maxrate:
    LEA A0,cepl_pcm_data_cap_max
    MOV R0,[A0]
cepl_pcm_fn_maxrate_return_20:
    RET A2
cepl_pcm_fn_recommended:
    LEA A0,cepl_pcm_data_cap_bps
    MOV R0,[A0]
cepl_pcm_fn_recommended_return_21:
    RET A2
cepl_pcm_fn_maxbuffer:
    LEA A0,cepl_pcm_data_cap_buffer
    MOV R0,[A0]
cepl_pcm_fn_maxbuffer_return_22:
    RET A2
cepl_pcm_fn_rate:
    LEA A0,cepl_pcm_data_cfg_rate
    MOV R0,[A0]
cepl_pcm_fn_rate_return_23:
    RET A2
cepl_pcm_fn_buffer:
    LEA A0,cepl_pcm_data_cfg_buffer
    MOV R0,[A0]
cepl_pcm_fn_buffer_return_24:
    RET A2
cepl_pcm_fn_blockmax:
    LEA A0,cepl_pcm_data_cfg_data
    MOV R0,[A0]
cepl_pcm_fn_blockmax_return_25:
    RET A2
cepl_pcm_fn_credit:
    LEA A0,cepl_pcm_data_available
    MOV R0,[A0]
cepl_pcm_fn_credit_return_26:
    RET A2
cepl_pcm_fn_sequence:
    LEA A0,cepl_pcm_data_next_seq
    MOV R0,[A0]
cepl_pcm_fn_sequence_return_27:
    RET A2
cepl_pcm_fn_kind:
    LEA A0,cepl_pcm_data_last_kind
    MOV R0,[A0]
cepl_pcm_fn_kind_return_28:
    RET A2
cepl_pcm_fn_status:
    LEA A0,cepl_pcm_data_last_status
    MOV R0,[A0]
cepl_pcm_fn_status_return_29:
    RET A2
cepl_pcm_fn_delta:
    LEA A0,cepl_pcm_data_last_delta
    MOV R0,[A0]
cepl_pcm_fn_delta_return_30:
    RET A2
; ---- language scalar data ----
cepl_pcm_data_has_cap: .word 0
cepl_pcm_data_cap_major: .word 0
cepl_pcm_data_cap_minor: .word 0
cepl_pcm_data_cap_classes: .word 0
cepl_pcm_data_cap_formats: .word 0
cepl_pcm_data_cap_channels: .word 0
cepl_pcm_data_cap_data: .word 0
cepl_pcm_data_cap_min: .word 0
cepl_pcm_data_cap_max: .word 0
cepl_pcm_data_cap_bps: .word 0
cepl_pcm_data_cap_buffer: .word 0
cepl_pcm_data_phase: .word 0
cepl_pcm_data_cfg_rate: .word 0
cepl_pcm_data_cfg_buffer: .word 0
cepl_pcm_data_cfg_data: .word 0
cepl_pcm_data_available: .word 0
cepl_pcm_data_next_seq: .word 0
cepl_pcm_data_request_min: .word 0
cepl_pcm_data_request_max: .word 0
cepl_pcm_data_request_buffer: .word 0
cepl_pcm_data_request_data: .word 0
cepl_pcm_data_last_kind: .word 0
cepl_pcm_data_last_status: .word 0
cepl_pcm_data_last_delta: .word 0
; ---- language arrays ----
cepl_pcm_array_tx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
