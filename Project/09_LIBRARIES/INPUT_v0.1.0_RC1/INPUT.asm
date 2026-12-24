cepl_input_fn_clear_last:
    MOV R0,#0
    LEA A1,cepl_input_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_last_key
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_last_keychange
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_last_dx
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_last_dy
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_text_bytes
    MOV [A1],R0
cepl_input_fn_clear_last_return_0:
    RET A2
cepl_input_fn_reset:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,cepl_input_fn_clear_last
    MOV R0,#0
    LEA A1,cepl_input_data_keycount
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_has_position
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_pos_x
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_pos_y
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_pointer_mask
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_pad_layout
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_pad_ac
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_input_data_pad_bc
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_input_data_pad_mask
    MOV [A1],A0
    LEA A0,cepl_input_array_pad_axes
    MOV R1,#8
    MOV R2,#0
cepl_input_mem_fill_27:
    JZ R1,cepl_input_mem_fill_done_28
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_input_mem_fill_27
cepl_input_mem_fill_done_28:
    LEA A0,cepl_input_array_pad_values
    MOV R1,#32
    MOV R2,#0
cepl_input_mem_fill_29:
    JZ R1,cepl_input_mem_fill_done_30
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_input_mem_fill_29
cepl_input_mem_fill_done_30:
cepl_input_fn_reset_return_1:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_input_fn_interest:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#3
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_input_if_end_31
    MOV R0,#1
    JMP cepl_input_fn_interest_return_2
cepl_input_if_end_31:
    MOV R0,[A3+4]
    MOV A1,#ABI_EVENT_INTEREST
    LEA A2,cepl_input_abi_after_32
    JMP A1
cepl_input_abi_after_32:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_input_fn_interest_return_2:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_input_fn_find_key:
    ADD A3,#-12
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
cepl_input_while_begin_33:
    MOV R0,[A3+4]
    LEA A1,cepl_input_data_keycount
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_input_while_end_34
    LEA A0,cepl_input_array_keys
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,[A3]
    SUB R0,R1
    JZ R0,cepl_input_eq_true_36
    JMP cepl_input_if_end_35
cepl_input_eq_true_36:
    MOV R0,[A3+4]
    JMP cepl_input_fn_find_key_return_3
cepl_input_if_end_35:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_input_while_begin_33
cepl_input_while_end_34:
    MOV R0,#65535
cepl_input_fn_find_key_return_3:
    ADD A3,#12
    RET A2
cepl_input_fn_valid_utf8:
    ADD A3,#-36
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#128
    MOV [A3+20],R0
    MOV R0,#191
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
cepl_input_while_begin_37:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_input_while_end_38
    LEA A0,cepl_input_array_rx
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_input_if_else_39
    JMP cepl_input_if_end_40
cepl_input_if_else_39:
    MOV R0,#128
    MOV [A3+20],R0
    MOV R0,#191
    MOV [A3+24],R0
    MOV R0,[A3+8]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_input_if_end_41
    MOV R0,#258
    JMP cepl_input_fn_valid_utf8_return_4
cepl_input_if_end_41:
    MOV R0,[A3+8]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_input_if_else_42
    MOV R0,#1
    MOV [A3+16],R0
    JMP cepl_input_if_end_43
cepl_input_if_else_42:
    MOV R0,[A3+8]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_input_if_else_44
    MOV R0,#2
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_input_eq_true_47
    JMP cepl_input_if_end_46
cepl_input_eq_true_47:
    MOV R0,#160
    MOV [A3+20],R0
cepl_input_if_end_46:
    MOV R0,[A3+8]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_input_eq_true_49
    JMP cepl_input_if_end_48
cepl_input_eq_true_49:
    MOV R0,#159
    MOV [A3+24],R0
cepl_input_if_end_48:
    JMP cepl_input_if_end_45
cepl_input_if_else_44:
    MOV R0,#244
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_input_if_end_50
    MOV R0,#258
    JMP cepl_input_fn_valid_utf8_return_4
cepl_input_if_end_50:
    MOV R0,#3
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_input_eq_true_52
    JMP cepl_input_if_end_51
cepl_input_eq_true_52:
    MOV R0,#144
    MOV [A3+20],R0
cepl_input_if_end_51:
    MOV R0,[A3+8]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_input_eq_true_54
    JMP cepl_input_if_end_53
cepl_input_eq_true_54:
    MOV R0,#143
    MOV [A3+24],R0
cepl_input_if_end_53:
cepl_input_if_end_45:
cepl_input_if_end_43:
    MOV R0,[A3]
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    MOV R1,[A3+4]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+32]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_input_if_end_55
    MOV R0,#258
    JMP cepl_input_fn_valid_utf8_return_4
cepl_input_if_end_55:
    MOV R0,#0
    MOV [A3+28],R0
cepl_input_while_begin_56:
    MOV R0,[A3+28]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_input_while_end_57
    LEA A0,cepl_input_array_rx
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_input_if_end_58
    MOV R0,#258
    JMP cepl_input_fn_valid_utf8_return_4
cepl_input_if_end_58:
    MOV R0,[A3+24]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_input_if_end_59
    MOV R0,#258
    JMP cepl_input_fn_valid_utf8_return_4
cepl_input_if_end_59:
    MOV R0,#128
    MOV [A3+20],R0
    MOV R0,#191
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_input_while_begin_56
cepl_input_while_end_57:
cepl_input_if_end_40:
    JMP cepl_input_while_begin_37
cepl_input_while_end_38:
    MOV R0,#0
cepl_input_fn_valid_utf8_return_4:
    ADD A3,#36
    RET A2
cepl_input_fn_decode:
    ADD A3,#-80
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV [A3+16],R2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#68
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#72
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+76],R0
    CALL A2,cepl_input_fn_clear_last
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_input_eq_true_62
    JMP cepl_input_if_else_60
cepl_input_eq_true_62:
    MOV R0,[A3+8]
    MOV R1,#1
    LT R0,R1
    JZ R0,cepl_input_if_end_63
    MOV R0,#256
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_63:
    MOV R0,#9
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_input_if_end_64
    MOV R0,#256
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_64:
    JMP cepl_input_if_end_61
cepl_input_if_else_60:
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_input_eq_true_67
    JMP cepl_input_if_else_65
cepl_input_eq_true_67:
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_input_if_end_68
    MOV R0,#256
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_68:
    JMP cepl_input_if_end_66
cepl_input_if_else_65:
    MOV R0,#256
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_66:
cepl_input_if_end_61:
    MOV R0,#255
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_input_if_end_69
    MOV R0,#257
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_69:
    MOV R0,[A3+16]
    JZ R0,cepl_input_if_end_70
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_input_u32_eq_zero_72
    MOV R0,#0
    JMP cepl_input_u32_eq_done_73
cepl_input_u32_eq_zero_72:
    MOV R0,#1
cepl_input_u32_eq_done_73:
    JZ R0,cepl_input_if_end_71
    MOV R0,#260
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_71:
cepl_input_if_end_70:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
cepl_input_while_begin_74:
    MOV R0,[A3+24]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_input_while_end_75
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    LEA A0,cepl_input_array_rx
    MOV R1,[A3+24]
    ADD A0,R1
    MOV R0,[A3+28]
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
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_input_while_begin_74
cepl_input_while_end_75:
    LEA A0,cepl_input_array_rx
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_input_eq_true_77
    JMP cepl_input_if_end_76
cepl_input_eq_true_77:
    MOV R0,[A3+16]
    CALL A2,cepl_input_fn_valid_utf8
    MOV [A3+44],R0
    MOV R0,[A3+44]
    JZ R0,cepl_input_if_end_78
    MOV R0,[A3+44]
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_78:
    MOV R3,[A3+16]
    JZ R3,cepl_input_copy_empty_79
    ADD A3,#-8
    LEA A0,cepl_input_array_textbuf
    MOV [A3],A0
    LEA A1,cepl_input_array_rx
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A1
    MOV A0,[A3]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV R0,[A3+2]
    MOV R1,[A3+6]
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_input_copy_cmp_done_80_low
    LT R0,R1
    MOV R2,R0
    JMP cepl_input_copy_cmp_done_80
cepl_input_copy_cmp_done_80_low:
    MOV R0,[A3]
    MOV R1,[A3+4]
    LT R0,R1
    MOV R2,R0
cepl_input_copy_cmp_done_80:
    ADD A3,#8
    JZ R2,cepl_input_copy_back_82
cepl_input_copy_forward_81:
cepl_input_copy_floop_83:
    MOV R0,[A1]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JZ R3,cepl_input_copy_done_85
    JMP cepl_input_copy_floop_83
cepl_input_copy_back_82:
    MOV R2,R3
    ADD R2,#-1
    MOV R0,R2
    MOV R1,#0x8000
    LT R0,R1
    JZ R0,cepl_input_addr_u16_low_86
    ADD A0,R2
    JMP cepl_input_addr_u16_done_87
cepl_input_addr_u16_low_86:
    ADD R2,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R2
cepl_input_addr_u16_done_87:
    MOV R2,R3
    ADD R2,#-1
    MOV R0,R2
    MOV R1,#0x8000
    LT R0,R1
    JZ R0,cepl_input_addr_u16_low_88
    ADD A1,R2
    JMP cepl_input_addr_u16_done_89
cepl_input_addr_u16_low_88:
    ADD R2,#-32768
    ADD A1,#16384
    ADD A1,#16384
    ADD A1,R2
cepl_input_addr_u16_done_89:
cepl_input_copy_bloop_84:
    MOV R0,[A1]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    ADD R3,#-1
    JZ R3,cepl_input_copy_done_85
    ADD A0,#-1
    ADD A1,#-1
    JMP cepl_input_copy_bloop_84
cepl_input_copy_empty_79:
cepl_input_copy_done_85:
    MOV R0,[A3+16]
    LEA A1,cepl_input_data_text_bytes
    MOV [A1],R0
    MOV R0,#10
    LEA A1,cepl_input_data_last_kind
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_76:
    MOV R0,[A3+8]
    MOV R1,#3
    LT R0,R1
    JZ R0,cepl_input_if_else_90
    MOV R0,[A3+16]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_input_if_end_92
    MOV R0,#257
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_92:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV R0,[A3+32]
    CALL A2,cepl_input_fn_find_key
    MOV [A3+36],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_input_eq_true_95
    JMP cepl_input_if_else_93
cepl_input_eq_true_95:
    MOV R0,[A3+36]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_input_eq_true_97
    JMP cepl_input_if_end_96
cepl_input_eq_true_97:
    LEA A0,cepl_input_data_keycount
    MOV R0,[A0]
    MOV R1,#64
    SUB R0,R1
    JZ R0,cepl_input_eq_true_99
    JMP cepl_input_if_end_98
cepl_input_eq_true_99:
    MOV R0,#261
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_98:
    LEA A0,cepl_input_array_keys
    LEA A1,cepl_input_data_keycount
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+32]
    MOV [A0],R0
    LEA A0,cepl_input_data_keycount
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#1
    LEA A1,cepl_input_data_last_keychange
    MOV [A1],R0
cepl_input_if_end_96:
    JMP cepl_input_if_end_94
cepl_input_if_else_93:
    MOV R0,[A3+36]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_input_if_end_100
    MOV R0,#1
    LEA A1,cepl_input_data_last_keychange
    MOV [A1],R0
    LEA A0,cepl_input_data_keycount
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_input_array_keys
    LEA A1,cepl_input_data_keycount
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+40],R0
    LEA A0,cepl_input_array_keys
    MOV R1,[A3+36]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+40]
    MOV [A0],R0
cepl_input_if_end_100:
cepl_input_if_end_94:
    MOV R0,[A3+32]
    LEA A1,cepl_input_data_last_key
    MOV [A1],R0
    JMP cepl_input_if_end_91
cepl_input_if_else_90:
    MOV R0,[A3+8]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_input_eq_true_103
    JMP cepl_input_if_else_101
cepl_input_eq_true_103:
    MOV R0,[A3+16]
    JZ R0,cepl_input_if_end_104
    MOV R0,#257
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_104:
    LEA A0,cepl_input_data_keycount
    MOV R0,[A0]
    JZ R0,cepl_input_if_end_105
    MOV R0,#1
    LEA A1,cepl_input_data_last_keychange
    MOV [A1],R0
cepl_input_if_end_105:
    MOV R0,#0
    LEA A1,cepl_input_data_keycount
    MOV [A1],R0
    JMP cepl_input_if_end_102
cepl_input_if_else_101:
    MOV R0,[A3+8]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_input_eq_true_108
    JMP cepl_input_if_else_106
cepl_input_eq_true_108:
    MOV R0,[A3+16]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_input_if_end_109
    MOV R0,#257
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_109:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    LEA A1,cepl_input_data_pointer_mask
    MOV [A1],R0
    JMP cepl_input_if_end_107
cepl_input_if_else_106:
    MOV R0,[A3+8]
    MOV R1,#8
    LT R0,R1
    JZ R0,cepl_input_if_else_110
    MOV R0,[A3+16]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_input_if_end_112
    MOV R0,#257
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_112:
    MOV R0,[A3+8]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_input_eq_true_115
    JMP cepl_input_if_else_113
cepl_input_eq_true_115:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    LEA A1,cepl_input_data_pos_x
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    LEA A1,cepl_input_data_pos_y
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_input_data_has_position
    MOV [A1],R0
    JMP cepl_input_if_end_114
cepl_input_if_else_113:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    LEA A1,cepl_input_data_last_dx
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    LEA A1,cepl_input_data_last_dy
    MOV [A1],R0
cepl_input_if_end_114:
    JMP cepl_input_if_end_111
cepl_input_if_else_110:
    MOV R0,[A3+8]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_input_eq_true_118
    JMP cepl_input_if_else_116
cepl_input_eq_true_118:
    MOV R0,[A3+16]
    JZ R0,cepl_input_if_end_119
    MOV R0,#257
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_119:
    MOV A0,#0
    LEA A1,cepl_input_data_pad_mask
    MOV [A1],A0
    LEA A0,cepl_input_array_pad_axes
    MOV R1,#8
    MOV R2,#0
cepl_input_mem_fill_120:
    JZ R1,cepl_input_mem_fill_done_121
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_input_mem_fill_120
cepl_input_mem_fill_done_121:
    LEA A0,cepl_input_array_pad_values
    MOV R1,#32
    MOV R2,#0
cepl_input_mem_fill_122:
    JZ R1,cepl_input_mem_fill_done_123
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_input_mem_fill_122
cepl_input_mem_fill_done_123:
    JMP cepl_input_if_end_117
cepl_input_if_else_116:
    MOV R0,[A3+16]
    MOV R1,#8
    LT R0,R1
    JZ R0,cepl_input_if_end_124
    MOV R0,#257
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_124:
    LEA A0,cepl_input_array_rx
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    LEA A0,cepl_input_array_rx
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+52],R0
    LEA A0,cepl_input_array_rx
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+56],R0
    LEA A0,cepl_input_array_rx
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+60],R0
    MOV R0,#1
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_input_if_end_125
    MOV R0,#259
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_125:
    MOV R0,#8
    MOV R1,[A3+52]
    LT R0,R1
    JZ R0,cepl_input_if_end_126
    MOV R0,#259
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_126:
    MOV R0,#32
    MOV R1,[A3+56]
    LT R0,R1
    JZ R0,cepl_input_if_end_127
    MOV R0,#259
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_127:
    MOV R0,[A3+60]
    JZ R0,cepl_input_if_end_128
    MOV R0,#259
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_128:
    MOV R0,[A3+48]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_input_eq_true_130
    JMP cepl_input_if_end_129
cepl_input_eq_true_130:
    MOV R0,[A3+52]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_input_if_end_131
    MOV R0,#259
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_131:
    MOV R0,[A3+56]
    MOV R1,#17
    SUB R0,R1
    JZ R0,cepl_input_if_end_132
    MOV R0,#259
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_132:
cepl_input_if_end_129:
    MOV R0,[A3+52]
    MOV [A3+64],R0
    MOV A0,A3
    ADD A0,#64
    MOV R0,[A0]
    MOV R1,[A3+56]
    ADD R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#64
    MOV R0,[A0]
    ADD R0,R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#64
    MOV R0,[A0]
    ADD R0,#8
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,[A3+64]
    SUB R0,R1
    JZ R0,cepl_input_if_end_133
    MOV R0,#257
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_133:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#4
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#68
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#68
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#72
    MOV [A1],A0
    MOV R2,#0
cepl_input_count_begin_134:
    MOV R0,R2
    MOV R1,[A3+56]
    LT R0,R1
    JZ R0,cepl_input_count_end_135
    MOV [A3+24],R2
    MOV R0,[A3+72]
    MOV R1,[A3+74]
    MOV R2,R1
    SHR R1
    MOV R3,R1
    ADD R3,R3
    SUB R2,R3
    SHR R0
    JZ R2,cepl_input_u32_shr_no_carry_136
    ADD R0,#0x8000
cepl_input_u32_shr_no_carry_136:
    MOV [A3+72],R0
    MOV [A3+74],R1
    MOV R2,[A3+24]
    ADD R2,#1
    JMP cepl_input_count_begin_134
cepl_input_count_end_135:
    MOV [A3+24],R2
    MOV R0,[A3+72]
    MOV R1,[A3+74]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_input_u32_eq_zero_139
    MOV R0,#1
    JMP cepl_input_u32_eq_done_140
cepl_input_u32_eq_zero_139:
    MOV R0,#0
cepl_input_u32_eq_done_140:
    JZ R0,cepl_input_if_end_138
    MOV R0,#259
    JMP cepl_input_fn_decode_return_5
cepl_input_if_end_138:
    MOV R0,[A3+48]
    LEA A1,cepl_input_data_pad_layout
    MOV [A1],R0
    MOV R0,[A3+52]
    LEA A1,cepl_input_data_pad_ac
    MOV [A1],R0
    MOV R0,[A3+56]
    LEA A1,cepl_input_data_pad_bc
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#68
    MOV A0,[A1]
    LEA A1,cepl_input_data_pad_mask
    MOV [A1],A0
    LEA A0,cepl_input_array_pad_axes
    MOV R1,#8
    MOV R2,#0
cepl_input_mem_fill_141:
    JZ R1,cepl_input_mem_fill_done_142
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_input_mem_fill_141
cepl_input_mem_fill_done_142:
    LEA A0,cepl_input_array_pad_values
    MOV R1,#32
    MOV R2,#0
cepl_input_mem_fill_143:
    JZ R1,cepl_input_mem_fill_done_144
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_input_mem_fill_143
cepl_input_mem_fill_done_144:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+24],R0
cepl_input_while_begin_145:
    MOV R0,[A3+24]
    MOV R1,[A3+52]
    LT R0,R1
    JZ R0,cepl_input_while_end_146
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+76],R0
    LEA A0,cepl_input_array_pad_axes
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+76]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#2
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_input_while_begin_145
cepl_input_while_end_146:
    MOV R0,#0
    MOV [A3+24],R0
cepl_input_while_begin_147:
    MOV R0,[A3+24]
    MOV R1,[A3+56]
    LT R0,R1
    JZ R0,cepl_input_while_end_148
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+76],R0
    LEA A0,cepl_input_array_pad_values
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+76]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#2
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_input_while_begin_147
cepl_input_while_end_148:
cepl_input_if_end_117:
cepl_input_if_end_111:
cepl_input_if_end_107:
cepl_input_if_end_102:
cepl_input_if_end_91:
    MOV R0,[A3+8]
    LEA A1,cepl_input_data_last_kind
    MOV [A1],R0
    MOV R0,#0
cepl_input_fn_decode_return_5:
    MOV A2,[A3]
    ADD A3,#80
    RET A2
cepl_input_fn_kind:
    LEA A0,cepl_input_data_last_kind
    MOV R0,[A0]
cepl_input_fn_kind_return_6:
    RET A2
cepl_input_fn_key:
    LEA A0,cepl_input_data_last_key
    MOV R0,[A0]
cepl_input_fn_key_return_7:
    RET A2
cepl_input_fn_held:
    LEA A0,cepl_input_data_keycount
    MOV R0,[A0]
cepl_input_fn_held_return_8:
    RET A2
cepl_input_fn_positioned:
    LEA A0,cepl_input_data_has_position
    MOV R0,[A0]
cepl_input_fn_positioned_return_9:
    RET A2
cepl_input_fn_x:
    LEA A0,cepl_input_data_pos_x
    MOV R0,[A0]
cepl_input_fn_x_return_10:
    RET A2
cepl_input_fn_y:
    LEA A0,cepl_input_data_pos_y
    MOV R0,[A0]
cepl_input_fn_y_return_11:
    RET A2
cepl_input_fn_dx:
    LEA A0,cepl_input_data_last_dx
    MOV R0,[A0]
cepl_input_fn_dx_return_12:
    RET A2
cepl_input_fn_dy:
    LEA A0,cepl_input_data_last_dy
    MOV R0,[A0]
cepl_input_fn_dy_return_13:
    RET A2
cepl_input_fn_buttons:
    LEA A0,cepl_input_data_pointer_mask
    MOV R0,[A0]
cepl_input_fn_buttons_return_14:
    RET A2
cepl_input_fn_layout:
    LEA A0,cepl_input_data_pad_layout
    MOV R0,[A0]
cepl_input_fn_layout_return_15:
    RET A2
cepl_input_fn_axes:
    LEA A0,cepl_input_data_pad_ac
    MOV R0,[A0]
cepl_input_fn_axes_return_16:
    RET A2
cepl_input_fn_buttoncount:
    LEA A0,cepl_input_data_pad_bc
    MOV R0,[A0]
cepl_input_fn_buttoncount_return_17:
    RET A2
cepl_input_fn_mask:
    LEA A1,cepl_input_data_pad_mask
    MOV A0,[A1]
cepl_input_fn_mask_return_18:
    RET A2
cepl_input_fn_textlen:
    LEA A0,cepl_input_data_text_bytes
    MOV R0,[A0]
cepl_input_fn_textlen_return_19:
    RET A2
cepl_input_fn_down:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,[A3+4]
    CALL A2,cepl_input_fn_find_key
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_input_eq_true_150
    JMP cepl_input_if_end_149
cepl_input_eq_true_150:
    MOV R0,#0
    JMP cepl_input_fn_down_return_20
cepl_input_if_end_149:
    MOV R0,#1
cepl_input_fn_down_return_20:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_input_fn_axis:
    ADD A3,#-8
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,[A3]
    LEA A1,cepl_input_data_pad_ac
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_input_if_end_151
    LEA A0,cepl_input_array_pad_axes
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+4],R0
cepl_input_if_end_151:
    MOV R0,[A3+4]
cepl_input_fn_axis_return_21:
    ADD A3,#8
    RET A2
cepl_input_fn_axisnorm:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,[A3+4]
    CALL A2,cepl_input_fn_axis
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    MOV R1,#32768
    MOV R2,R0
    NAND R2,R1
    NAND R0,R2
    NAND R1,R2
    NAND R0,R1
    MOV [A0],R0
    MOV R0,[A3+8]
cepl_input_fn_axisnorm_return_22:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_input_fn_value:
    ADD A3,#-8
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,[A3]
    LEA A1,cepl_input_data_pad_bc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_input_if_end_152
    LEA A0,cepl_input_array_pad_values
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+4],R0
cepl_input_if_end_152:
    MOV R0,[A3+4]
cepl_input_fn_value_return_23:
    ADD A3,#8
    RET A2
cepl_input_fn_pressed:
    ADD A3,#-12
    MOV [A3],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,[A3]
    LEA A1,cepl_input_data_pad_bc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_input_if_end_153
    LEA A1,cepl_input_data_pad_mask
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_input_while_begin_154:
    MOV R0,[A3+8]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_input_while_end_155
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,R1
    SHR R1
    MOV R3,R1
    ADD R3,R3
    SUB R2,R3
    SHR R0
    JZ R2,cepl_input_u32_shr_no_carry_156
    ADD R0,#0x8000
cepl_input_u32_shr_no_carry_156:
    MOV [A3+4],R0
    MOV [A3+6],R1
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_input_while_begin_154
cepl_input_while_end_155:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#1
    MOV R3,#0
    NAND R0,R2
    NAND R0,R0
    NAND R1,R3
    NAND R1,R1
    MOV [A3+4],R0
    MOV [A3+6],R1
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_input_if_end_158
    MOV R0,#1
    JMP cepl_input_fn_pressed_return_24
cepl_input_if_end_158:
cepl_input_if_end_153:
    MOV R0,#0
cepl_input_fn_pressed_return_24:
    ADD A3,#12
    RET A2
cepl_input_fn_textcopy:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_input_data_last_kind
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_input_if_end_159
    MOV R0,#262
    JMP cepl_input_fn_textcopy_return_25
cepl_input_if_end_159:
    MOV R0,[A3+8]
    LEA A1,cepl_input_data_text_bytes
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_input_if_end_160
    MOV R0,#257
    JMP cepl_input_fn_textcopy_return_25
cepl_input_if_end_160:
    LEA A0,cepl_input_data_text_bytes
    MOV R0,[A0]
    JZ R0,cepl_input_if_end_161
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_input_u32_eq_zero_163
    MOV R0,#0
    JMP cepl_input_u32_eq_done_164
cepl_input_u32_eq_zero_163:
    MOV R0,#1
cepl_input_u32_eq_done_164:
    JZ R0,cepl_input_if_end_162
    MOV R0,#260
    JMP cepl_input_fn_textcopy_return_25
cepl_input_if_end_162:
cepl_input_if_end_161:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_input_while_begin_165:
    MOV R0,[A3+12]
    LEA A1,cepl_input_data_text_bytes
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_input_while_end_166
    LEA A0,cepl_input_array_textbuf
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A3+20]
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
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_input_while_begin_165
cepl_input_while_end_166:
    MOV R0,#0
cepl_input_fn_textcopy_return_25:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_input_fn_keychange:
    LEA A0,cepl_input_data_last_keychange
    MOV R0,[A0]
cepl_input_fn_keychange_return_26:
    RET A2
; ---- language scalar data ----
cepl_input_data_keycount: .word 0
cepl_input_data_last_kind: .word 0
cepl_input_data_last_key: .word 0
cepl_input_data_last_keychange: .word 0
cepl_input_data_last_dx: .word 0
cepl_input_data_last_dy: .word 0
cepl_input_data_text_bytes: .word 0
cepl_input_data_has_position: .word 0
cepl_input_data_pos_x: .word 0
cepl_input_data_pos_y: .word 0
cepl_input_data_pointer_mask: .word 0
cepl_input_data_pad_layout: .word 0
cepl_input_data_pad_ac: .word 0
cepl_input_data_pad_bc: .word 0
cepl_input_data_pad_mask: .word 0,0
; ---- language arrays ----
cepl_input_array_keys: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_input_array_rx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_input_array_textbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_input_array_pad_axes: .word 0,0,0,0,0,0,0,0
cepl_input_array_pad_values: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
