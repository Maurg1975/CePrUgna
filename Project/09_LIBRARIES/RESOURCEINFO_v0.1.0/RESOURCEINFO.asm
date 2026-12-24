cepl_resourceinfo_fn_waitfile:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_ok
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceinfo_data_st
    MOV [A1],R0
cepl_resourceinfo_while_begin_39:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceinfo_event_bounded_41
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceinfo_event_done_42
cepl_resourceinfo_event_bounded_41:
    LEA A0,cepl_resourceinfo_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceinfo_abi_after_43
    JMP A1
cepl_resourceinfo_abi_after_43:
cepl_resourceinfo_event_done_42:
    LEA A1,cepl_resourceinfo_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourceinfo_data_op
    MOV [A1],R1
    LEA A1,cepl_resourceinfo_data_len
    MOV [A1],R3
    LEA A1,cepl_resourceinfo_data_io
    MOV [A1],R2
    LEA A0,cepl_resourceinfo_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_44
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_44:
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_46
    JMP cepl_resourceinfo_if_end_45
cepl_resourceinfo_eq_zero_true_46:
    LEA A0,cepl_resourceinfo_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_48
    JMP cepl_resourceinfo_if_end_47
cepl_resourceinfo_eq_true_48:
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_47:
cepl_resourceinfo_if_end_45:
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_op
    MOV R1,[A0]
    LEA A0,cepl_resourceinfo_data_len
    MOV R2,[A0]
    LEA A0,cepl_resourceinfo_array_events
    FILE ACCEPT A0 R0 R1 R2
    LEA A1,cepl_resourceinfo_data_accepted
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_accepted
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_50
    JMP cepl_resourceinfo_if_end_49
cepl_resourceinfo_eq_true_50:
    MOV R0,#4
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_49:
    LEA A0,cepl_resourceinfo_data_accepted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_52
    JMP cepl_resourceinfo_if_end_51
cepl_resourceinfo_eq_true_52:
    FILE STATUS
    LEA A1,cepl_resourceinfo_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_55
    JMP cepl_resourceinfo_if_else_53
cepl_resourceinfo_eq_zero_true_55:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_ok
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_54
cepl_resourceinfo_if_else_53:
    LEA A0,cepl_resourceinfo_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_57
    JMP cepl_resourceinfo_if_end_56
cepl_resourceinfo_eq_true_57:
    LEA A0,cepl_resourceinfo_data_allow_missing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_59
    JMP cepl_resourceinfo_if_end_58
cepl_resourceinfo_eq_true_59:
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_58:
cepl_resourceinfo_if_end_56:
    LEA A0,cepl_resourceinfo_data_st
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_remote
    MOV [A1],R0
    MOV R0,#5
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_54:
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_51:
    JMP cepl_resourceinfo_while_begin_39
cepl_resourceinfo_while_end_40:
cepl_resourceinfo_fn_waitfile_return_0:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourceinfo_fn_build_label:
    ADD A3,#-52
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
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
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV R0,#0
    MOV [A3+44],R0
    MOV R0,#0
    MOV [A3+48],R0
cepl_resourceinfo_while_begin_60:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_61
    MOV R0,[A3+8]
    LEA A1,cepl_resourceinfo_data_label_limit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_62
    LEA A0,cepl_resourceinfo_array_rbuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+44],R0
    MOV R0,[A3+44]
    MOV R1,#239
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_65
    JMP cepl_resourceinfo_if_end_64
cepl_resourceinfo_eq_true_65:
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
    MOV R0,[A3+20]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_66
    LEA A0,cepl_resourceinfo_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+48]
    MOV R1,#191
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_68
    JMP cepl_resourceinfo_if_end_67
cepl_resourceinfo_eq_true_68:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_resourceinfo_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+48]
    MOV R1,#187
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_70
    JMP cepl_resourceinfo_if_end_69
cepl_resourceinfo_eq_true_70:
    MOV R0,#63
    MOV [A3+44],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceinfo_if_end_69:
cepl_resourceinfo_if_end_67:
cepl_resourceinfo_if_end_66:
cepl_resourceinfo_if_end_64:
    MOV R0,[A3+44]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_71
    MOV R0,[A3+44]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_73
    MOV R0,#63
    MOV [A3+44],R0
cepl_resourceinfo_if_end_73:
    MOV R0,[A3+44]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_75
    JMP cepl_resourceinfo_if_end_74
cepl_resourceinfo_eq_true_75:
    MOV R0,#63
    MOV [A3+44],R0
cepl_resourceinfo_if_end_74:
    LEA A0,cepl_resourceinfo_array_browse_label
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A3+44]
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
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_if_end_72
cepl_resourceinfo_if_else_71:
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,[A3+44]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_76
    MOV R0,#1
    MOV [A3+32],R0
    JMP cepl_resourceinfo_if_end_77
cepl_resourceinfo_if_else_76:
    MOV R0,[A3+44]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_78
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_resourceinfo_if_end_79
cepl_resourceinfo_if_else_78:
    MOV R0,[A3+44]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_80
    MOV R0,#2
    MOV [A3+12],R0
    JMP cepl_resourceinfo_if_end_81
cepl_resourceinfo_if_else_80:
    MOV R0,[A3+44]
    MOV R1,#245
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_82
    MOV R0,#3
    MOV [A3+12],R0
    JMP cepl_resourceinfo_if_end_83
cepl_resourceinfo_if_else_82:
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_83:
cepl_resourceinfo_if_end_81:
cepl_resourceinfo_if_end_79:
cepl_resourceinfo_if_end_77:
    MOV R0,[A3+12]
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+4]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,[A3]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_84
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_84:
    MOV R0,[A3+8]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_resourceinfo_data_label_limit
    MOV R0,[A0]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_85
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_85:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV R0,[A3+44]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_87
    JMP cepl_resourceinfo_if_end_86
cepl_resourceinfo_eq_true_87:
    MOV R0,#160
    MOV [A3+36],R0
cepl_resourceinfo_if_end_86:
    MOV R0,[A3+44]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_89
    JMP cepl_resourceinfo_if_end_88
cepl_resourceinfo_eq_true_89:
    MOV R0,#160
    MOV [A3+36],R0
cepl_resourceinfo_if_end_88:
    MOV R0,[A3+44]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_91
    JMP cepl_resourceinfo_if_end_90
cepl_resourceinfo_eq_true_91:
    MOV R0,#159
    MOV [A3+40],R0
cepl_resourceinfo_if_end_90:
    MOV R0,[A3+44]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_93
    JMP cepl_resourceinfo_if_end_92
cepl_resourceinfo_eq_true_93:
    MOV R0,#144
    MOV [A3+36],R0
cepl_resourceinfo_if_end_92:
    MOV R0,[A3+44]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_95
    JMP cepl_resourceinfo_if_end_94
cepl_resourceinfo_eq_true_95:
    MOV R0,#143
    MOV [A3+40],R0
cepl_resourceinfo_if_end_94:
    MOV R0,[A3+32]
    JZ R0,cepl_resourceinfo_eq_zero_true_97
    JMP cepl_resourceinfo_if_end_96
cepl_resourceinfo_eq_zero_true_97:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceinfo_while_begin_98:
    MOV R0,[A3+28]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_99
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+28]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_resourceinfo_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+48]
    MOV R1,[A3+36]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_100
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_100:
    MOV R0,[A3+40]
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_101
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_101:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_98
cepl_resourceinfo_while_end_99:
cepl_resourceinfo_if_end_96:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_104
    JMP cepl_resourceinfo_if_else_102
cepl_resourceinfo_eq_true_104:
    LEA A0,cepl_resourceinfo_array_browse_label
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,#63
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
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_if_end_103
cepl_resourceinfo_if_else_102:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceinfo_while_begin_105:
    MOV R0,[A3+28]
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_106
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+28]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_resourceinfo_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    LEA A0,cepl_resourceinfo_array_browse_label
    MOV R1,[A3+8]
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
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_105
cepl_resourceinfo_while_end_106:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
cepl_resourceinfo_if_end_103:
cepl_resourceinfo_if_end_72:
    JMP cepl_resourceinfo_if_end_63
cepl_resourceinfo_if_else_62:
    MOV R0,[A3]
    MOV [A3+4],R0
cepl_resourceinfo_if_end_63:
    JMP cepl_resourceinfo_while_begin_60
cepl_resourceinfo_while_end_61:
    LEA A0,cepl_resourceinfo_array_browse_label
    MOV R1,[A3+8]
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
    MOV R0,[A3+8]
cepl_resourceinfo_fn_build_label_return_1:
    ADD A3,#52
    RET A2
cepl_resourceinfo_fn_init_numbers:
    MOV A0,#1
    LEA A1,cepl_resourceinfo_data_place
    MOV [A1],A0
    MOV R0,#9
    LEA A1,cepl_resourceinfo_data_numpos
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_array_decimal_places
    LEA A1,cepl_resourceinfo_data_numpos
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_resourceinfo_data_place
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
cepl_resourceinfo_while_begin_107:
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_while_end_108
    LEA A1,cepl_resourceinfo_data_place
    MOV A0,[A1]
    LEA A1,cepl_resourceinfo_data_number_arg
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_place
    ADD A3,#-4
    LEA A1,cepl_resourceinfo_data_place
    MOV R1,[A1]
    MOV R2,[A1+2]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    LEA A0,cepl_resourceinfo_data_place
    ADD A3,#-4
    LEA A1,cepl_resourceinfo_data_place
    MOV R1,[A1]
    MOV R2,[A1+2]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    LEA A0,cepl_resourceinfo_data_place
    ADD A3,#-4
    LEA A1,cepl_resourceinfo_data_number_arg
    MOV R1,[A1]
    MOV R2,[A1+2]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    LEA A0,cepl_resourceinfo_data_place
    ADD A3,#-4
    LEA A1,cepl_resourceinfo_data_place
    MOV R1,[A1]
    MOV R2,[A1+2]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    ADD R0,R1
    MOV R3,R0
    LT R3,R2
    MOV R2,[A0+2]
    MOV R1,[A3]
    ADD R2,R1
    ADD R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_resourceinfo_array_decimal_places
    LEA A1,cepl_resourceinfo_data_numpos
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_resourceinfo_data_place
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    JMP cepl_resourceinfo_while_begin_107
cepl_resourceinfo_while_end_108:
cepl_resourceinfo_fn_init_numbers_return_2:
    RET A2
cepl_resourceinfo_fn_format_number:
    ADD A3,#-8
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_resourceinfo_data_number
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_numpos
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_numberlen
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_show_digits
    MOV [A1],R0
cepl_resourceinfo_while_begin_109:
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_110
    LEA A0,cepl_resourceinfo_array_decimal_places
    LEA A1,cepl_resourceinfo_data_numpos
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceinfo_data_place
    MOV [A0],A1
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_digit
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_digit_active
    MOV [A1],R0
cepl_resourceinfo_while_begin_111:
    LEA A0,cepl_resourceinfo_data_digit_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_113
    JMP cepl_resourceinfo_while_end_112
cepl_resourceinfo_eq_true_113:
    LEA A0,cepl_resourceinfo_data_number
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_resourceinfo_data_place
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceinfo_u32_lt_heq_116
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceinfo_u32_lt_done_117
cepl_resourceinfo_u32_lt_heq_116:
    LEA A1,cepl_resourceinfo_data_place
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_resourceinfo_u32_lt_done_117:
    JZ R0,cepl_resourceinfo_if_else_114
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_digit_active
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_115
cepl_resourceinfo_if_else_114:
    LEA A0,cepl_resourceinfo_data_number
    ADD A3,#-4
    LEA A1,cepl_resourceinfo_data_place
    MOV R1,[A1]
    MOV R2,[A1+2]
    MOV [A3],R2
    MOV R0,[A0]
    MOV R2,R0
    MOV R3,R2
    LT R3,R1
    SUB R0,R1
    MOV R2,[A0+2]
    MOV R1,[A3]
    SUB R2,R1
    SUB R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    ADD A3,#4
    LEA A0,cepl_resourceinfo_data_digit
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceinfo_if_end_115:
    JMP cepl_resourceinfo_while_begin_111
cepl_resourceinfo_while_end_112:
    LEA A0,cepl_resourceinfo_data_digit
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_118
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_show_digits
    MOV [A1],R0
cepl_resourceinfo_if_end_118:
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_120
    JMP cepl_resourceinfo_if_end_119
cepl_resourceinfo_eq_true_120:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_show_digits
    MOV [A1],R0
cepl_resourceinfo_if_end_119:
    LEA A0,cepl_resourceinfo_data_show_digits
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_122
    JMP cepl_resourceinfo_if_end_121
cepl_resourceinfo_eq_true_122:
    LEA A0,cepl_resourceinfo_data_digit
    MOV R0,[A0]
    ADD R0,#48
    MOV [A0],R0
    LEA A0,cepl_resourceinfo_array_numbuf
    LEA A1,cepl_resourceinfo_data_numberlen
    MOV R1,[A1]
    ADD A0,R1
    LEA A1,cepl_resourceinfo_data_digit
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
    LEA A0,cepl_resourceinfo_data_numberlen
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceinfo_if_end_121:
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_109
cepl_resourceinfo_while_end_110:
    LEA A0,cepl_resourceinfo_array_numbuf
    LEA A1,cepl_resourceinfo_data_numberlen
    MOV R1,[A1]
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
cepl_resourceinfo_fn_format_number_return_3:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourceinfo_fn_slot_ptr:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,[A3+12]
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    MOV A1,#ABI_MUL
    LEA A2,cepl_resourceinfo_abi_after_123
    JMP A1
cepl_resourceinfo_abi_after_123:
    MOV [A3+16],R0
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceinfo_addr_u16_low_124
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_125
cepl_resourceinfo_addr_u16_low_124:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_125:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
cepl_resourceinfo_fn_slot_ptr_return_4:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceinfo_fn_copy_zero:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV R0,#0
    MOV [A3+12],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
cepl_resourceinfo_while_begin_126:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_while_end_127
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+12]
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
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    JMP cepl_resourceinfo_while_begin_126
cepl_resourceinfo_while_end_127:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,#0
    MOV [A0],R0
cepl_resourceinfo_fn_copy_zero_return_5:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_put:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_resourceinfo_array_temp_str
    MOV A1,A3
    ADD A1,#8
    MOV A1,[A1]
    MOV R3,#256
    JZ R3,cepl_resourceinfo_text_copy_trunc_131
cepl_resourceinfo_text_copy_128:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceinfo_text_copy_last_129
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceinfo_text_copy_fit_130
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
    JMP cepl_resourceinfo_text_copy_128
cepl_resourceinfo_text_copy_last_129:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceinfo_text_copy_fit_130
    JMP cepl_resourceinfo_text_copy_trunc_131
cepl_resourceinfo_text_copy_fit_130:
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
    MOV R0,#0
    JMP cepl_resourceinfo_text_copy_done_132
cepl_resourceinfo_text_copy_trunc_131:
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
    MOV R0,#1
cepl_resourceinfo_text_copy_done_132:
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_135
    JMP cepl_resourceinfo_if_else_133
cepl_resourceinfo_eq_zero_true_135:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_temp_str
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    JMP cepl_resourceinfo_if_end_134
cepl_resourceinfo_if_else_133:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,#0
    MOV [A0],R0
cepl_resourceinfo_if_end_134:
cepl_resourceinfo_fn_put_return_6:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_add_suffix:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_array_message
    MOV R0,#0
    MOV R3,#128
cepl_resourceinfo_text_len_pair_138:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceinfo_text_len_done_137
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceinfo_text_len_done_137
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceinfo_text_len_136
    JMP cepl_resourceinfo_text_len_pair_138
cepl_resourceinfo_text_len_136:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceinfo_text_len_done_137
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceinfo_text_len_136
cepl_resourceinfo_text_len_done_137:
    MOV [A3+8],R0
    LEA A0,cepl_resourceinfo_array_message
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceinfo_addr_u16_low_139
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_140
cepl_resourceinfo_addr_u16_low_139:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_140:
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_fn_add_suffix_return_7:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_add_num:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_format_number
    LEA A0,cepl_resourceinfo_array_numbuf
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_add_suffix
cepl_resourceinfo_fn_add_num_return_8:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceinfo_fn_detail_id:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_message
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_add_num
cepl_resourceinfo_fn_detail_id_return_9:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceinfo_fn_display_value:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_142
    JMP cepl_resourceinfo_if_end_141
cepl_resourceinfo_eq_true_142:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_0
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    JMP cepl_resourceinfo_fn_display_value_return_10
cepl_resourceinfo_if_end_141:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceinfo_eq_zero_true_144
    JMP cepl_resourceinfo_if_end_143
cepl_resourceinfo_eq_zero_true_144:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_1
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    JMP cepl_resourceinfo_fn_display_value_return_10
cepl_resourceinfo_if_end_143:
cepl_resourceinfo_while_begin_145:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_146
    LEA A0,cepl_resourceinfo_array_value_buf
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_147
    MOV R0,#63
    MOV [A3+16],R0
cepl_resourceinfo_if_end_147:
    LEA A0,cepl_resourceinfo_array_rbuf
    MOV R1,[A3+12]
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
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_145
cepl_resourceinfo_while_end_146:
    MOV R0,#192
    LEA A1,cepl_resourceinfo_data_label_limit
    MOV [A1],R0
    MOV R0,[A3+8]
    CALL A2,cepl_resourceinfo_fn_build_label
    MOV [A3+12],R0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_browse_label
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
cepl_resourceinfo_fn_display_value_return_10:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceinfo_fn_get_value:
    ADD A3,#-28
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_148
    JMP cepl_resourceinfo_fn_get_value_return_11
cepl_resourceinfo_if_end_148:
    MOV R0,[A3+12]
    MOV R1,#8
    LEA A0,cepl_resourceinfo_array_row_kind
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_allow_missing
    MOV [A1],R0
    ADD A3,#-8
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET_TYPED A0 A1
    ADD A3,#8
    LEA A1,cepl_resourceinfo_data_resp
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_resp
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_151
    JMP cepl_resourceinfo_if_else_149
cepl_resourceinfo_eq_zero_true_151:
    CALL A2,cepl_resourceinfo_fn_waitfile
    LEA A0,cepl_resourceinfo_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_154
    JMP cepl_resourceinfo_if_else_152
cepl_resourceinfo_eq_true_154:
    FILE META_TYPE
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_156
    JMP cepl_resourceinfo_if_end_155
cepl_resourceinfo_eq_true_156:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_3
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_if_end_155:
    MOV R0,#193
    LEA A0,cepl_resourceinfo_array_value_buf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_display_value
    JMP cepl_resourceinfo_if_end_153
cepl_resourceinfo_if_else_152:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_4
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    LEA A0,cepl_resourceinfo_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_159
    JMP cepl_resourceinfo_if_else_157
cepl_resourceinfo_eq_true_159:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_5
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    JMP cepl_resourceinfo_if_end_158
cepl_resourceinfo_if_else_157:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_0
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_if_end_158:
cepl_resourceinfo_if_end_153:
    JMP cepl_resourceinfo_if_end_150
cepl_resourceinfo_if_else_149:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_4
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_6
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_if_end_150:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_allow_missing
    MOV [A1],R0
cepl_resourceinfo_fn_get_value_return_11:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourceinfo_fn_property:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_fn_property_return_12:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_read_head:
    ADD A3,#-12
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    FILE STAT A0
    LEA A1,cepl_resourceinfo_data_resp
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_resp
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_160
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_160:
    CALL A2,cepl_resourceinfo_fn_waitfile
    LEA A0,cepl_resourceinfo_data_ok
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_162
    JMP cepl_resourceinfo_if_end_161
cepl_resourceinfo_eq_zero_true_162:
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_161:
    FILE SIZE
    LEA A1,cepl_resourceinfo_data_selected_size
    MOV [A1],A0
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    FILE NAME_GET A0
    LEA A1,cepl_resourceinfo_data_resp
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_resp
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_163
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_163:
    CALL A2,cepl_resourceinfo_fn_waitfile
    LEA A0,cepl_resourceinfo_data_ok
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_165
    JMP cepl_resourceinfo_if_end_164
cepl_resourceinfo_eq_zero_true_165:
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_164:
    MOV R0,#161
    LEA A0,cepl_resourceinfo_array_value_buf
    FILE NAME_DATA A0 R0
    MOV [A3+4],R0
    MOV R0,#160
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_166
    MOV R0,#4
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_166:
    MOV R0,[A3+4]
    LEA A0,cepl_resourceinfo_array_full_name
    CALL A2,cepl_resourceinfo_fn_display_value
    ADD A3,#-12
    LEA A0,cepl_resourceinfo_array_mime
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_7
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#1
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_get_value
    ADD A3,#12
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_str_8
    MOV A2,A3
    MOV [A2],A0
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_detail_id
    ADD A3,#8
    LEA A0,cepl_resourceinfo_str_9
    CALL A2,cepl_resourceinfo_fn_add_suffix
    LEA A1,cepl_resourceinfo_data_selected_size
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_add_num
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_identity
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_message
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    LEA A0,cepl_resourceinfo_array_mime
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_message
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_10
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_add_suffix
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_typeline
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_message
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_editable
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_168
    JMP cepl_resourceinfo_if_end_167
cepl_resourceinfo_eq_true_168:
    MOV A0,A3
    ADD A0,#8
    MOV A0,[A0]
    LEA A1,cepl_resourceinfo_str_11
cepl_resourceinfo_text_cmp_169:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceinfo_text_cmp_same_170
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceinfo_text_cmp_greater_172
cepl_resourceinfo_text_cmp_less_171:
    MOV R0,#1
    JMP cepl_resourceinfo_text_cmp_done_173
cepl_resourceinfo_text_cmp_greater_172:
    MOV R0,#2
    JMP cepl_resourceinfo_text_cmp_done_173
cepl_resourceinfo_text_cmp_same_170:
    JZ R0,cepl_resourceinfo_text_cmp_done_173
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceinfo_text_cmp_169
cepl_resourceinfo_text_cmp_done_173:
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceinfo_eq_zero_true_175
    JMP cepl_resourceinfo_if_end_174
cepl_resourceinfo_eq_zero_true_175:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_editable
    MOV [A1],R0
cepl_resourceinfo_if_end_174:
    MOV A0,A3
    ADD A0,#8
    MOV A0,[A0]
    LEA A1,cepl_resourceinfo_str_12
cepl_resourceinfo_text_cmp_176:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_resourceinfo_text_cmp_same_177
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceinfo_text_cmp_greater_179
cepl_resourceinfo_text_cmp_less_178:
    MOV R0,#1
    JMP cepl_resourceinfo_text_cmp_done_180
cepl_resourceinfo_text_cmp_greater_179:
    MOV R0,#2
    JMP cepl_resourceinfo_text_cmp_done_180
cepl_resourceinfo_text_cmp_same_177:
    JZ R0,cepl_resourceinfo_text_cmp_done_180
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceinfo_text_cmp_176
cepl_resourceinfo_text_cmp_done_180:
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceinfo_eq_zero_true_182
    JMP cepl_resourceinfo_if_end_181
cepl_resourceinfo_eq_zero_true_182:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_editable
    MOV [A1],R0
cepl_resourceinfo_if_end_181:
cepl_resourceinfo_if_end_167:
cepl_resourceinfo_fn_read_head_return_13:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourceinfo_fn_read_properties:
    ADD A3,#-8
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#7
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV [A1],R0
    MOV R0,#1
    LEA A0,cepl_resourceinfo_str_13
    CALL A2,cepl_resourceinfo_fn_property
    MOV R0,#1
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_full_name
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    MOV R0,#2
    LEA A0,cepl_resourceinfo_str_14
    CALL A2,cepl_resourceinfo_fn_property
    MOV R0,#2
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_15
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#2
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_get_value
    ADD A3,#12
    MOV R0,#3
    LEA A0,cepl_resourceinfo_str_16
    CALL A2,cepl_resourceinfo_fn_property
    MOV R0,#3
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_mime
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    MOV R0,#4
    LEA A0,cepl_resourceinfo_str_17
    CALL A2,cepl_resourceinfo_fn_property
    MOV R0,#4
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_18
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#4
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_get_value
    ADD A3,#12
    MOV R0,#5
    LEA A0,cepl_resourceinfo_str_19
    CALL A2,cepl_resourceinfo_fn_property
    MOV R0,#5
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_20
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#5
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_get_value
    ADD A3,#12
    MOV R0,#6
    LEA A0,cepl_resourceinfo_str_21
    CALL A2,cepl_resourceinfo_fn_property
    MOV R0,#6
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_22
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#6
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_get_value
    ADD A3,#12
    MOV R0,#7
    LEA A0,cepl_resourceinfo_str_23
    CALL A2,cepl_resourceinfo_fn_property
    MOV R0,#7
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_24
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#7
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_get_value
    ADD A3,#12
cepl_resourceinfo_fn_read_properties_return_14:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourceinfo_fn_load_rows:
    ADD A3,#-36
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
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
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_more
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_bad
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_184
    JMP cepl_resourceinfo_if_end_183
cepl_resourceinfo_eq_true_184:
    CALL A2,cepl_resourceinfo_fn_read_properties
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_183:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_inspect_bad
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_page_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_186
    JMP cepl_resourceinfo_if_end_185
cepl_resourceinfo_eq_true_186:
    ADD A3,#-12
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_data_inspect_limit
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    FILE META_LIST A0 R0 A1
    ADD A3,#12
    LEA A1,cepl_resourceinfo_data_resp
    MOV [A1],R0
cepl_resourceinfo_if_end_185:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_188
    JMP cepl_resourceinfo_if_end_187
cepl_resourceinfo_eq_true_188:
    ADD A3,#-12
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_data_inspect_limit
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    FILE SUBJECT_LIST A0 R0 A1
    ADD A3,#12
    LEA A1,cepl_resourceinfo_data_resp
    MOV [A1],R0
cepl_resourceinfo_if_end_187:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_190
    JMP cepl_resourceinfo_if_end_189
cepl_resourceinfo_eq_true_190:
    LEA A0,cepl_resourceinfo_array_page_other
    LEA A1,cepl_resourceinfo_data_inspect_page
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#28
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    FILE REL_CURSOR A0
    LEA A1,cepl_resourceinfo_data_resp
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_resp
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_192
    JMP cepl_resourceinfo_if_end_191
cepl_resourceinfo_eq_zero_true_192:
    LEA A0,cepl_resourceinfo_data_inspect_dir
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_195
    JMP cepl_resourceinfo_if_else_193
cepl_resourceinfo_eq_zero_true_195:
    ADD A3,#-12
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_data_inspect_limit
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    FILE REL_FROM A0 R0 A1
    ADD A3,#12
    LEA A1,cepl_resourceinfo_data_resp
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_194
cepl_resourceinfo_if_else_193:
    ADD A3,#-12
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_data_inspect_limit
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    FILE REL_TO A0 R0 A1
    ADD A3,#12
    LEA A1,cepl_resourceinfo_data_resp
    MOV [A1],R0
cepl_resourceinfo_if_end_194:
cepl_resourceinfo_if_end_191:
cepl_resourceinfo_if_end_189:
    LEA A0,cepl_resourceinfo_data_resp
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_196
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_196:
    CALL A2,cepl_resourceinfo_fn_waitfile
    LEA A0,cepl_resourceinfo_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_if_end_197
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_197:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_199
    JMP cepl_resourceinfo_if_end_198
cepl_resourceinfo_eq_true_199:
    FILE KEY_COUNT
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV [A1],R0
    FILE KEY_MORE
    LEA A1,cepl_resourceinfo_data_inspect_more
    MOV [A1],R0
cepl_resourceinfo_if_end_198:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_201
    JMP cepl_resourceinfo_if_end_200
cepl_resourceinfo_eq_true_201:
    FILE SUBJECT_COUNT
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV [A1],R0
    FILE SUBJECT_MORE
    LEA A1,cepl_resourceinfo_data_inspect_more
    MOV [A1],R0
cepl_resourceinfo_if_end_200:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_203
    JMP cepl_resourceinfo_if_end_202
cepl_resourceinfo_eq_true_203:
    FILE REL_COUNT
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV [A1],R0
    FILE REL_MORE
    LEA A1,cepl_resourceinfo_data_inspect_more
    MOV [A1],R0
cepl_resourceinfo_if_end_202:
    LEA A0,cepl_resourceinfo_data_inspect_limit
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_204
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_204:
cepl_resourceinfo_while_begin_205:
    MOV R0,[A3+16]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_206
    MOV R0,[A3+16]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+20]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_208
    JMP cepl_resourceinfo_if_end_207
cepl_resourceinfo_eq_true_208:
    MOV R0,[A3+16]
    MOV R1,#129
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE KEY_DATA R0 A0 R1
    MOV [A3+24],R0
cepl_resourceinfo_if_end_207:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_210
    JMP cepl_resourceinfo_if_end_209
cepl_resourceinfo_eq_true_210:
    MOV R0,[A3+16]
    MOV R1,#129
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+24],R0
cepl_resourceinfo_if_end_209:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_212
    JMP cepl_resourceinfo_if_end_211
cepl_resourceinfo_eq_true_212:
    MOV R0,[A3+16]
    FILE REL_ID R0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,[A3+28]
    MOV R1,[A3+30]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceinfo_u32_eq_zero_214
    MOV R0,#0
    JMP cepl_resourceinfo_u32_eq_done_215
cepl_resourceinfo_u32_eq_zero_214:
    MOV R0,#1
cepl_resourceinfo_u32_eq_done_215:
    JZ R0,cepl_resourceinfo_if_end_213
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_213:
    LEA A0,cepl_resourceinfo_array_row_other
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#32
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,[A3+16]
    MOV R1,#129
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE REL_TYPE R0 A0 R1
    MOV [A3+24],R0
    MOV R0,[A3+20]
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_format_number
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_numbuf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
cepl_resourceinfo_if_end_211:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceinfo_eq_zero_true_217
    JMP cepl_resourceinfo_if_end_216
cepl_resourceinfo_eq_zero_true_217:
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_216:
    MOV R0,#128
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_218
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_218:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_205
cepl_resourceinfo_while_end_206:
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_219
    LEA A0,cepl_resourceinfo_data_inspect_count
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_221
    JMP cepl_resourceinfo_if_end_220
cepl_resourceinfo_eq_zero_true_221:
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_220:
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+32]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_page_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    LEA A0,cepl_resourceinfo_array_page_other
    MOV R1,[A3+32]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#32
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
cepl_resourceinfo_if_end_219:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_223
    JMP cepl_resourceinfo_if_end_222
cepl_resourceinfo_eq_true_223:
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceinfo_while_begin_224:
    MOV R0,[A3+16]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_225
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,[A3+16]
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,[A3+28]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R0,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_get_value
    ADD A3,#12
    JMP cepl_resourceinfo_while_begin_224
cepl_resourceinfo_while_end_225:
cepl_resourceinfo_if_end_222:
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceinfo_while_begin_226:
    MOV R0,[A3+16]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_227
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,[A3+16]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_row_raw
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_value_buf
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    LEA A0,cepl_resourceinfo_array_value_buf
    MOV R0,#0
    MOV R3,#96
cepl_resourceinfo_text_len_pair_230:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceinfo_text_len_done_229
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceinfo_text_len_done_229
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceinfo_text_len_228
    JMP cepl_resourceinfo_text_len_pair_230
cepl_resourceinfo_text_len_228:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceinfo_text_len_done_229
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceinfo_text_len_228
cepl_resourceinfo_text_len_done_229:
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_display_value
    JMP cepl_resourceinfo_while_begin_226
cepl_resourceinfo_while_end_227:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_bad
    MOV [A1],R0
cepl_resourceinfo_fn_load_rows_return_15:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_resourceinfo_fn_close_panel:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_resourceinfo_data_panel
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_232
    JMP cepl_resourceinfo_if_end_231
cepl_resourceinfo_eq_true_232:
    FORM CLOSE
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_panel
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_233
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_end_233:
cepl_resourceinfo_if_end_231:
cepl_resourceinfo_fn_close_panel_return_16:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourceinfo_fn_register_column:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R2
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_235
    JMP cepl_resourceinfo_if_end_234
cepl_resourceinfo_eq_zero_true_235:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    MOV R2,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LISTVIEW COLUMN A0 R0 R1 R2
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_234:
cepl_resourceinfo_fn_register_column_return_17:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceinfo_fn_field_label:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_237
    JMP cepl_resourceinfo_if_end_236
cepl_resourceinfo_eq_zero_true_237:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV R2,#2
    LEA A0,cepl_resourceinfo_data_fw
    MOV R3,[A0]
    FORM LABEL R0 R1 R2 R3
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_239
    JMP cepl_resourceinfo_if_end_238
cepl_resourceinfo_eq_zero_true_239:
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_238:
cepl_resourceinfo_if_end_236:
cepl_resourceinfo_fn_field_label_return_18:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_card_entry:
    ADD A3,#-20
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_property
    MOV R0,[A3+4]
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_fn_card_entry_return_19:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourceinfo_fn_show_card:
    ADD A3,#-16
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_fw
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_fw
    MOV R0,[A0]
    ADD R0,#-4
    MOV [A0],R0
    MOV R0,#166
    LEA A1,cepl_resourceinfo_data_fw
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_240
    MOV R0,#166
    LEA A1,cepl_resourceinfo_data_fw
    MOV [A1],R0
cepl_resourceinfo_if_end_240:
    LEA A0,cepl_resourceinfo_data_fw
    MOV R0,[A0]
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-19
    MOV [A0],R0
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_keys
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_25
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_data
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_26
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    ADD A3,#-12
    MOV R3,#1
    MOV A2,A3
    MOV [A2],R3
    LEA A0,cepl_resourceinfo_str_27
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_28
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_card_entry
    ADD A3,#12
    ADD A3,#-12
    MOV R3,#2
    MOV A2,A3
    MOV [A2],R3
    LEA A0,cepl_resourceinfo_str_29
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_30
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_card_entry
    ADD A3,#12
    ADD A3,#-12
    MOV R3,#3
    MOV A2,A3
    MOV [A2],R3
    LEA A0,cepl_resourceinfo_str_31
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_32
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_card_entry
    ADD A3,#12
    ADD A3,#-12
    MOV R3,#4
    MOV A2,A3
    MOV [A2],R3
    LEA A0,cepl_resourceinfo_str_33
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_34
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_card_entry
    ADD A3,#12
    LEA A0,cepl_resourceinfo_array_row_ids
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,#1
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_resourceinfo_array_row_ids
    ADD A0,#4
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,#2
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_resourceinfo_array_row_ids
    ADD A0,#8
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,#3
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_resourceinfo_array_row_ids
    ADD A0,#12
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,#4
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A0,#1
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_card_row
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceinfo_addr_u16_low_241
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_242
cepl_resourceinfo_addr_u16_low_241:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_242:
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R1,[A0]
    FORM BEGIN_UI R0 R1
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_243
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_show_card_return_20
cepl_resourceinfo_if_end_243:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_panel
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_str_35
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_245
    JMP cepl_resourceinfo_if_end_244
cepl_resourceinfo_eq_zero_true_245:
    LEA A0,cepl_resourceinfo_str_36
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourceinfo_if_end_244:
    MOV R0,#1
    MOV R1,#0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    LEA A0,cepl_resourceinfo_array_full_name
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#2
    MOV R1,#1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    LEA A0,cepl_resourceinfo_array_identity
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#3
    MOV R1,#2
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    LEA A0,cepl_resourceinfo_array_typeline
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#4
    MOV R1,#3
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    MOV R0,#6
    MOV R1,#11
    LEA A0,cepl_resourceinfo_str_37
    CALL A2,cepl_resourceinfo_fn_field_label
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_246
    LEA A0,cepl_resourceinfo_str_38
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_editable
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_248
    JMP cepl_resourceinfo_if_end_247
cepl_resourceinfo_eq_true_248:
    LEA A0,cepl_resourceinfo_str_39
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourceinfo_if_end_247:
    MOV R0,#7
    MOV R1,#12
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
cepl_resourceinfo_if_end_246:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_250
    JMP cepl_resourceinfo_if_end_249
cepl_resourceinfo_eq_zero_true_250:
    MOV R0,#4
    LISTVIEW INIT R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_249:
    MOV R0,#129
    MOV R1,#15
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_register_column
    MOV R0,#193
    MOV R1,[A3+8]
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_register_column
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_252
    JMP cepl_resourceinfo_if_end_251
cepl_resourceinfo_eq_zero_true_252:
    ADD A3,#-16
    LEA A0,cepl_resourceinfo_array_row_ids
    MOV A2,A3
    MOV [A2],A0
    MOV R3,#4
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,#0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R1,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV A1,[A2]
    LISTVIEW PAGE A0 R0 R1 A1
    ADD A3,#16
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_251:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_254
    JMP cepl_resourceinfo_if_end_253
cepl_resourceinfo_eq_zero_true_254:
    MOV R0,#5
    MOV R1,#5
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_253:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_256
    JMP cepl_resourceinfo_if_end_255
cepl_resourceinfo_eq_zero_true_256:
    MOV R0,#5
    FORM START R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_255:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_259
    JMP cepl_resourceinfo_if_else_257
cepl_resourceinfo_eq_zero_true_259:
    FORM PAINT
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    JMP cepl_resourceinfo_if_pair_end_258
cepl_resourceinfo_if_else_257:
    CALL A2,cepl_resourceinfo_fn_close_panel
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_pair_end_258:
    INPUT RESET
cepl_resourceinfo_fn_show_card_return_20:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_show_panel:
    ADD A3,#-48
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_running_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_261
    JMP cepl_resourceinfo_if_end_260
cepl_resourceinfo_eq_zero_true_261:
    JMP cepl_resourceinfo_fn_show_panel_return_21
cepl_resourceinfo_if_end_260:
    LEA A0,cepl_resourceinfo_data_inspect_bad
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_262
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_264
    JMP cepl_resourceinfo_if_end_263
cepl_resourceinfo_eq_zero_true_264:
    MOV R0,#4
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_263:
cepl_resourceinfo_if_end_262:
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_265
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_show_panel_return_21
cepl_resourceinfo_if_end_265:
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_266
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV [A1],R0
cepl_resourceinfo_if_end_266:
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_fw
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_fw
    MOV R0,[A0]
    ADD R0,#-4
    MOV [A0],R0
    MOV R0,#166
    LEA A1,cepl_resourceinfo_data_fw
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_267
    MOV R0,#166
    LEA A1,cepl_resourceinfo_data_fw
    MOV [A1],R0
cepl_resourceinfo_if_end_267:
    LEA A0,cepl_resourceinfo_data_fw
    MOV R0,[A0]
    MOV [A3+4],R0
    LEA A0,cepl_resourceinfo_data_inspect_limit
    MOV R0,[A0]
    MOV [A3+16],R0
    LEA A0,cepl_resourceinfo_str_40
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_str_41
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_str_42
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_270
    JMP cepl_resourceinfo_if_else_268
cepl_resourceinfo_eq_true_270:
    MOV R0,#7
    MOV [A3+16],R0
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_keys
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_43
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_data
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_44
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    JMP cepl_resourceinfo_if_end_269
cepl_resourceinfo_if_else_268:
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_271
    LEA A0,cepl_resourceinfo_str_45
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
cepl_resourceinfo_if_end_271:
    LEA A0,cepl_resourceinfo_str_46
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_272
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceinfo_if_end_272:
    LEA A0,cepl_resourceinfo_data_base_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceinfo_u32_eq_zero_274
    MOV R0,#1
    JMP cepl_resourceinfo_u32_eq_done_275
cepl_resourceinfo_u32_eq_zero_274:
    MOV R0,#0
cepl_resourceinfo_u32_eq_done_275:
    JZ R0,cepl_resourceinfo_if_end_273
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceinfo_if_end_273:
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_276
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceinfo_if_end_276:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_278
    JMP cepl_resourceinfo_if_end_277
cepl_resourceinfo_eq_true_278:
    LEA A0,cepl_resourceinfo_str_47
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_279
    LEA A0,cepl_resourceinfo_str_48
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
cepl_resourceinfo_if_end_279:
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_keys
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_49
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_data
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_44
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_kind
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_50
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_if_end_277:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_281
    JMP cepl_resourceinfo_if_end_280
cepl_resourceinfo_eq_true_281:
    LEA A0,cepl_resourceinfo_str_51
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_data
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_52
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
    LEA A0,cepl_resourceinfo_data_inspect_dir
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_283
    JMP cepl_resourceinfo_if_end_282
cepl_resourceinfo_eq_true_283:
    LEA A0,cepl_resourceinfo_str_53
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_data
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_54
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_if_end_282:
    LEA A0,cepl_resourceinfo_str_55
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_keys
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_56
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_if_end_280:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_285
    JMP cepl_resourceinfo_if_end_284
cepl_resourceinfo_eq_true_285:
    LEA A0,cepl_resourceinfo_str_57
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_row_keys
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_58
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_if_end_284:
cepl_resourceinfo_if_end_269:
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R1,[A0]
    FORM BEGIN_UI R0 R1
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_286
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_show_panel_return_21
cepl_resourceinfo_if_end_286:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_panel
    MOV [A1],R0
    MOV R0,#1
    MOV R1,#0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    LEA A0,cepl_resourceinfo_array_full_name
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R0,#2
    MOV R1,#1
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_str_8
    MOV A2,A3
    MOV [A2],A0
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_detail_id
    ADD A3,#8
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_if_end_287
    LEA A0,cepl_resourceinfo_str_59
    CALL A2,cepl_resourceinfo_fn_add_suffix
    LEA A1,cepl_resourceinfo_data_base_page
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceinfo_addr_u16_low_288
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_289
cepl_resourceinfo_addr_u16_low_288:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_289:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_add_num
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_290
    LEA A0,cepl_resourceinfo_str_60
    CALL A2,cepl_resourceinfo_fn_add_suffix
cepl_resourceinfo_if_end_290:
cepl_resourceinfo_if_end_287:
    LEA A0,cepl_resourceinfo_array_message
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R0,#3
    MOV R1,#2
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    MOV R0,[A3+16]
    MOV [A3+12],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#5
    MOV [A0],R0
    MOV R0,#5
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#44
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#6
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_292
    JMP cepl_resourceinfo_if_end_291
cepl_resourceinfo_eq_zero_true_292:
    MOV R0,[A3+16]
    LISTVIEW INIT R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_291:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_294
    JMP cepl_resourceinfo_if_end_293
cepl_resourceinfo_eq_true_294:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-21
    MOV [A0],R0
    MOV R0,#129
    MOV R1,#17
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_register_column
    MOV R0,#193
    MOV R1,[A3+4]
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_register_column
cepl_resourceinfo_if_end_293:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_296
    JMP cepl_resourceinfo_if_end_295
cepl_resourceinfo_eq_true_296:
    MOV R0,[A3+4]
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-12
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    SHR R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-12
    MOV [A0],R0
    MOV R0,#129
    MOV R1,[A3+8]
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_register_column
    MOV R0,#8
    MOV R1,#6
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_kind
    CALL A2,cepl_resourceinfo_fn_register_column
    MOV R0,#193
    MOV R1,[A3+4]
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_register_column
cepl_resourceinfo_if_end_295:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_298
    JMP cepl_resourceinfo_if_end_297
cepl_resourceinfo_eq_true_298:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-14
    MOV [A0],R0
    MOV R0,#193
    MOV R1,#10
    MOV R2,#1
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_register_column
    MOV R0,#129
    MOV R1,[A3+4]
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_register_column
cepl_resourceinfo_if_end_297:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_300
    JMP cepl_resourceinfo_if_end_299
cepl_resourceinfo_eq_true_300:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-2
    MOV [A0],R0
    MOV R0,#129
    MOV R1,[A3+4]
    MOV R2,#0
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_register_column
cepl_resourceinfo_if_end_299:
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
cepl_resourceinfo_while_begin_301:
    MOV R0,[A3+12]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_302
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_array_row_ids
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#32
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_301
cepl_resourceinfo_while_end_302:
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceinfo_addr_u16_low_303
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_304
cepl_resourceinfo_addr_u16_low_303:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_304:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_306
    JMP cepl_resourceinfo_if_end_305
cepl_resourceinfo_eq_zero_true_306:
    ADD A3,#-16
    LEA A0,cepl_resourceinfo_array_row_ids
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_data_inspect_count
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,[A3+36]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#40
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R1,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV A1,[A2]
    LISTVIEW PAGE A0 R0 R1 A1
    ADD A3,#16
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_305:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_308
    JMP cepl_resourceinfo_if_end_307
cepl_resourceinfo_eq_zero_true_308:
    MOV R0,#4
    MOV R1,#3
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_307:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_310
    JMP cepl_resourceinfo_if_end_309
cepl_resourceinfo_eq_zero_true_310:
    MOV R0,#4
    FORM START R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_309:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_313
    JMP cepl_resourceinfo_if_else_311
cepl_resourceinfo_eq_zero_true_313:
    FORM PAINT
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    JMP cepl_resourceinfo_if_pair_end_312
cepl_resourceinfo_if_else_311:
    CALL A2,cepl_resourceinfo_fn_close_panel
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_pair_end_312:
    INPUT RESET
cepl_resourceinfo_fn_show_panel_return_21:
    MOV A2,[A3]
    ADD A3,#48
    RET A2
cepl_resourceinfo_fn_modal:
    ADD A3,#-72
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#60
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#52
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+56],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#60
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+64],R0
    MOV R0,#0
    MOV [A3+68],R0
    LEA A0,cepl_resourceinfo_data_running_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_315
    JMP cepl_resourceinfo_if_end_314
cepl_resourceinfo_eq_zero_true_315:
    MOV R0,#2
    JMP cepl_resourceinfo_fn_modal_return_22
cepl_resourceinfo_if_end_314:
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    MOV R1,#64
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_316
    MOV R0,#1
    MOV [A3+12],R0
cepl_resourceinfo_if_end_316:
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R0,[A0]
    MOV R1,#16
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_317
    MOV R0,#1
    MOV [A3+12],R0
cepl_resourceinfo_if_end_317:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_320
    JMP cepl_resourceinfo_if_else_318
cepl_resourceinfo_eq_zero_true_320:
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R1,[A0]
    MOV R2,#1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    DIALOG OPEN_UI R0 R1 R2 A0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_322
    JMP cepl_resourceinfo_if_end_321
cepl_resourceinfo_eq_zero_true_322:
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceinfo_if_end_321:
    JMP cepl_resourceinfo_if_end_319
cepl_resourceinfo_if_else_318:
    MOV R0,#48
    MOV [A3+16],R0
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R1,[A0]
    FORM BEGIN_UI R0 R1
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_324
    JMP cepl_resourceinfo_if_end_323
cepl_resourceinfo_eq_zero_true_324:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,#1
    MOV R1,#1
    MOV R2,#2
    MOV R3,[A3+16]
    FORM LABEL R0 R1 R2 R3
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_326
    JMP cepl_resourceinfo_if_end_325
cepl_resourceinfo_eq_zero_true_326:
    MOV R0,#1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_325:
cepl_resourceinfo_if_end_323:
cepl_resourceinfo_if_end_319:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+56],R0
    MOV R0,[A3+56]
    JZ R0,cepl_resourceinfo_eq_zero_true_328
    JMP cepl_resourceinfo_if_end_327
cepl_resourceinfo_eq_zero_true_328:
    MOV R0,#6
    MOV [A3+20],R0
cepl_resourceinfo_if_end_327:
cepl_resourceinfo_while_begin_329:
    MOV R0,[A3+56]
    JZ R0,cepl_resourceinfo_while_end_330
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_if_else_331
    MOV R0,#0
    MOV [A3+56],R0
    JMP cepl_resourceinfo_if_end_332
cepl_resourceinfo_if_else_331:
    MOV R0,#0
    MOV [A3+44],R0
    MOV R0,#0
    MOV [A3+48],R0
    MOV R0,#0
    MOV [A3+68],R0
cepl_resourceinfo_while_begin_333:
    MOV R0,[A3+44]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_334
    MOV R0,[A3+56]
    JZ R0,cepl_resourceinfo_eq_zero_true_337
    JMP cepl_resourceinfo_if_else_335
cepl_resourceinfo_eq_zero_true_337:
    MOV R0,[A3+16]
    MOV [A3+44],R0
    JMP cepl_resourceinfo_if_end_336
cepl_resourceinfo_if_else_335:
    MOV R0,[A3+56]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourceinfo_if_end_338
    MOV R0,#1
    MOV [A3+68],R0
cepl_resourceinfo_if_end_338:
    LEA A0,cepl_resourceinfo_array_part_buf
    MOV R1,[A3+48]
    ADD A0,R1
    MOV R0,[A3+56]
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
    ADD A0,#48
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+56],R0
cepl_resourceinfo_while_begin_339:
    MOV R0,[A3+56]
    MOV R1,#128
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_while_end_340
    MOV R0,[A3+56]
    MOV R1,#192
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_341
    LEA A0,cepl_resourceinfo_array_part_buf
    MOV R1,[A3+48]
    ADD A0,R1
    MOV R0,[A3+56]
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
    ADD A0,#48
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+56],R0
    JMP cepl_resourceinfo_if_end_342
cepl_resourceinfo_if_else_341:
    MOV R0,#0
    MOV [A3+56],R0
cepl_resourceinfo_if_end_342:
    JMP cepl_resourceinfo_while_begin_339
cepl_resourceinfo_while_end_340:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+56],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceinfo_if_end_336:
    JMP cepl_resourceinfo_while_begin_333
cepl_resourceinfo_while_end_334:
    LEA A0,cepl_resourceinfo_array_part_buf
    MOV R1,[A3+48]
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
    MOV R0,[A3+68]
    JZ R0,cepl_resourceinfo_eq_zero_true_344
    JMP cepl_resourceinfo_if_end_343
cepl_resourceinfo_eq_zero_true_344:
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_part_buf
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_str_61
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_put
    ADD A3,#8
cepl_resourceinfo_if_end_343:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_347
    JMP cepl_resourceinfo_if_else_345
cepl_resourceinfo_eq_zero_true_347:
    LEA A0,cepl_resourceinfo_array_part_buf
    MOV A1,A3
    ADD A1,#60
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#60
    MOV A0,[A1]
    DIALOG PARAGRAPH A0
    MOV [A3+20],R0
    JMP cepl_resourceinfo_if_end_346
cepl_resourceinfo_if_else_345:
    MOV R0,[A3+36]
    MOV R1,#5
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_348
    MOV R0,[A3+36]
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_compact_lines
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#52
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#60
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_part_buf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    MOV A1,A3
    ADD A1,#52
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#60
    MOV [A1],A0
    MOV R0,[A3+36]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,#3
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+40]
    MOV R2,#2
    MOV R3,[A3+16]
    FORM LABEL R0 R1 R2 R3
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_351
    JMP cepl_resourceinfo_if_end_350
cepl_resourceinfo_eq_zero_true_351:
    MOV R0,[A3+40]
    MOV A1,A3
    ADD A1,#60
    MOV A0,[A1]
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_350:
    JMP cepl_resourceinfo_if_end_349
cepl_resourceinfo_if_else_348:
    MOV R0,#4
    MOV [A3+20],R0
cepl_resourceinfo_if_end_349:
cepl_resourceinfo_if_end_346:
    MOV A0,A3
    ADD A0,#36
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceinfo_if_end_332:
    JMP cepl_resourceinfo_while_begin_329
cepl_resourceinfo_while_end_330:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_353
    JMP cepl_resourceinfo_if_end_352
cepl_resourceinfo_eq_zero_true_353:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_356
    JMP cepl_resourceinfo_if_else_354
cepl_resourceinfo_eq_zero_true_356:
    LEA A0,cepl_resourceinfo_str_62
    DIALOG START A0
    MOV [A3+20],R0
    JMP cepl_resourceinfo_if_end_355
cepl_resourceinfo_if_else_354:
    MOV R0,#10
    MOV R1,#9
    MOV R2,#2
    MOV R3,#10
    FORM BUTTON R0 R1 R2 R3
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_358
    JMP cepl_resourceinfo_if_end_357
cepl_resourceinfo_eq_zero_true_358:
    MOV R0,#10
    LEA A0,cepl_resourceinfo_str_63
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_357:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_360
    JMP cepl_resourceinfo_if_end_359
cepl_resourceinfo_eq_zero_true_360:
    MOV R0,#12
    MOV R1,#12
    MOV R2,#2
    MOV R3,[A3+16]
    FORM LABEL R0 R1 R2 R3
    MOV [A3+20],R0
cepl_resourceinfo_if_end_359:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_362
    JMP cepl_resourceinfo_if_end_361
cepl_resourceinfo_eq_zero_true_362:
    MOV R0,#12
    LEA A0,cepl_resourceinfo_str_64
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_361:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_364
    JMP cepl_resourceinfo_if_end_363
cepl_resourceinfo_eq_zero_true_364:
    MOV R0,#10
    FORM START R0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_363:
cepl_resourceinfo_if_end_355:
cepl_resourceinfo_if_end_352:
    INPUT RESET
cepl_resourceinfo_while_begin_365:
    MOV R0,[A3+32]
    JZ R0,cepl_resourceinfo_eq_zero_true_367
    JMP cepl_resourceinfo_while_end_366
cepl_resourceinfo_eq_zero_true_367:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_if_else_368
    MOV R0,#2
    MOV [A3+32],R0
    JMP cepl_resourceinfo_if_end_369
cepl_resourceinfo_if_else_368:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_372
    JMP cepl_resourceinfo_if_else_370
cepl_resourceinfo_eq_zero_true_372:
    DIALOG PAINT
    MOV [A3+20],R0
    JMP cepl_resourceinfo_if_end_371
cepl_resourceinfo_if_else_370:
    FORM PAINT
    MOV [A3+20],R0
cepl_resourceinfo_if_end_371:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_374
    JMP cepl_resourceinfo_if_end_373
cepl_resourceinfo_eq_zero_true_374:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceinfo_event_bounded_375
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceinfo_event_done_376
cepl_resourceinfo_event_bounded_375:
    LEA A0,cepl_resourceinfo_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceinfo_abi_after_377
    JMP A1
cepl_resourceinfo_abi_after_377:
cepl_resourceinfo_event_done_376:
    LEA A1,cepl_resourceinfo_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourceinfo_data_op
    MOV [A1],R1
    LEA A1,cepl_resourceinfo_data_len
    MOV [A1],R3
    LEA A1,cepl_resourceinfo_data_io
    MOV [A1],R2
    LEA A0,cepl_resourceinfo_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_else_378
    MOV R0,#8
    MOV [A3+20],R0
    JMP cepl_resourceinfo_if_end_379
cepl_resourceinfo_if_else_378:
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_382
    JMP cepl_resourceinfo_if_else_380
cepl_resourceinfo_eq_zero_true_382:
    LEA A0,cepl_resourceinfo_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_384
    JMP cepl_resourceinfo_if_end_383
cepl_resourceinfo_eq_true_384:
    MOV R0,#8
    MOV [A3+20],R0
cepl_resourceinfo_if_end_383:
    JMP cepl_resourceinfo_if_end_381
cepl_resourceinfo_if_else_380:
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_ep
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_385
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_op
    MOV R1,[A0]
    LEA A0,cepl_resourceinfo_data_len
    MOV R2,[A0]
    LEA A0,cepl_resourceinfo_array_events
    INPUT DECODE R0 R1 A0 R2
    LEA A1,cepl_resourceinfo_data_io
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_387
    JMP cepl_resourceinfo_if_end_386
cepl_resourceinfo_eq_zero_true_387:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_390
    JMP cepl_resourceinfo_if_else_388
cepl_resourceinfo_eq_zero_true_390:
    DIALOG STEP
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_392
    JMP cepl_resourceinfo_if_end_391
cepl_resourceinfo_eq_zero_true_392:
    DIALOG RESULT
    MOV [A3+32],R0
cepl_resourceinfo_if_end_391:
    JMP cepl_resourceinfo_if_end_389
cepl_resourceinfo_if_else_388:
    FORM STEP
    MOV [A3+20],R0
    FORM ACTION
    MOV [A3+64],R0
    MOV R0,[A3+64]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_394
    JMP cepl_resourceinfo_if_end_393
cepl_resourceinfo_eq_true_394:
    MOV R0,#2
    MOV [A3+32],R0
cepl_resourceinfo_if_end_393:
    MOV R0,[A3+64]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_396
    JMP cepl_resourceinfo_if_end_395
cepl_resourceinfo_eq_true_396:
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_395:
cepl_resourceinfo_if_end_389:
cepl_resourceinfo_if_end_386:
cepl_resourceinfo_if_end_385:
cepl_resourceinfo_if_end_381:
cepl_resourceinfo_if_end_379:
cepl_resourceinfo_if_end_373:
cepl_resourceinfo_if_end_369:
    JMP cepl_resourceinfo_while_begin_365
cepl_resourceinfo_while_end_366:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_398
    JMP cepl_resourceinfo_if_end_397
cepl_resourceinfo_eq_true_398:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_401
    JMP cepl_resourceinfo_if_else_399
cepl_resourceinfo_eq_zero_true_401:
    DIALOG CLOSE
    MOV [A3+28],R0
    JMP cepl_resourceinfo_if_end_400
cepl_resourceinfo_if_else_399:
    FORM CLOSE
    MOV [A3+28],R0
cepl_resourceinfo_if_end_400:
cepl_resourceinfo_if_end_397:
    INPUT RESET
    MOV R0,[A3+28]
    JZ R0,cepl_resourceinfo_if_end_402
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    MOV R0,#2
    JMP cepl_resourceinfo_fn_modal_return_22
cepl_resourceinfo_if_end_402:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_if_end_403
    MOV R0,[A3+20]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_405
    JMP cepl_resourceinfo_if_end_404
cepl_resourceinfo_eq_true_405:
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_404:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    MOV R0,#2
    JMP cepl_resourceinfo_fn_modal_return_22
cepl_resourceinfo_if_end_403:
    MOV R0,[A3+32]
cepl_resourceinfo_fn_modal_return_22:
    MOV A2,[A3]
    ADD A3,#72
    RET A2
cepl_resourceinfo_fn_reset_details:
    ADD A3,#-4
    MOV R0,#0
    MOV [A3],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_page
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_resourceinfo_data_base_page
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_array_page_keys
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
    LEA A0,cepl_resourceinfo_array_page_other
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,#0
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
cepl_resourceinfo_while_begin_406:
    MOV R0,[A3]
    MOV R1,#17
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_407
    LEA A0,cepl_resourceinfo_array_page_focus
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#0
    MOV [A0],R0
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_406
cepl_resourceinfo_while_end_407:
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_limit
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_inspect_limit
    MOV R0,[A0]
    ADD R0,#-8
    MOV [A0],R0
    MOV R0,#16
    LEA A1,cepl_resourceinfo_data_inspect_limit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_408
    MOV R0,#16
    LEA A1,cepl_resourceinfo_data_inspect_limit
    MOV [A1],R0
cepl_resourceinfo_if_end_408:
cepl_resourceinfo_fn_reset_details_return_23:
    ADD A3,#4
    RET A2
cepl_resourceinfo_fn_advance_cursor:
    ADD A3,#-28
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    MOV R1,#15
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_409
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_if_end_410
cepl_resourceinfo_if_else_409:
cepl_resourceinfo_while_begin_411:
    MOV R0,[A3+4]
    MOV R1,#16
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_412
    MOV R0,[A3+4]
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+4]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_page_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,[A3+8]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_page_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    LEA A0,cepl_resourceinfo_array_page_other
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#16
    MOV [A0],A1
    LEA A0,cepl_resourceinfo_array_page_other
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#20
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_resourceinfo_array_page_focus
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+12],R0
    LEA A0,cepl_resourceinfo_array_page_focus
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+12]
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_411
cepl_resourceinfo_while_end_412:
    LEA A1,cepl_resourceinfo_data_base_page
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_resourceinfo_if_end_410:
cepl_resourceinfo_fn_advance_cursor_return_24:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourceinfo_fn_turn_page:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_414
    JMP cepl_resourceinfo_if_end_413
cepl_resourceinfo_eq_true_414:
    JMP cepl_resourceinfo_fn_turn_page_return_25
cepl_resourceinfo_if_end_413:
    LEA A0,cepl_resourceinfo_array_page_focus
    LEA A1,cepl_resourceinfo_data_inspect_page
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV R0,[A1]
    MOV [A0],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_417
    JMP cepl_resourceinfo_if_else_415
cepl_resourceinfo_eq_true_417:
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_419
    JMP cepl_resourceinfo_if_end_418
cepl_resourceinfo_eq_zero_true_419:
    JMP cepl_resourceinfo_fn_turn_page_return_25
cepl_resourceinfo_if_end_418:
    CALL A2,cepl_resourceinfo_fn_close_panel
    CALL A2,cepl_resourceinfo_fn_advance_cursor
    CALL A2,cepl_resourceinfo_fn_load_rows
    JMP cepl_resourceinfo_if_end_416
cepl_resourceinfo_if_else_415:
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_else_420
    CALL A2,cepl_resourceinfo_fn_close_panel
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    CALL A2,cepl_resourceinfo_fn_load_rows
    JMP cepl_resourceinfo_if_end_421
cepl_resourceinfo_if_else_420:
    LEA A0,cepl_resourceinfo_data_base_page
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceinfo_u32_eq_zero_423
    MOV R0,#0
    JMP cepl_resourceinfo_u32_eq_done_424
cepl_resourceinfo_u32_eq_zero_423:
    MOV R0,#1
cepl_resourceinfo_u32_eq_done_424:
    JZ R0,cepl_resourceinfo_if_end_422
    JMP cepl_resourceinfo_fn_turn_page_return_25
cepl_resourceinfo_if_end_422:
    CALL A2,cepl_resourceinfo_fn_close_panel
    LEA A1,cepl_resourceinfo_data_base_page
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    CALL A2,cepl_resourceinfo_fn_reset_details
    CALL A2,cepl_resourceinfo_fn_load_rows
cepl_resourceinfo_while_begin_425:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,[A3+8]
    MOV R3,[A3+10]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceinfo_u32_lt_heq_427
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceinfo_u32_lt_done_428
cepl_resourceinfo_u32_lt_heq_427:
    MOV R2,[A3+8]
    MOV R3,[A3+10]
    LT R0,R2
cepl_resourceinfo_u32_lt_done_428:
    JZ R0,cepl_resourceinfo_while_end_426
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_431
    JMP cepl_resourceinfo_if_else_429
cepl_resourceinfo_eq_zero_true_431:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    JMP cepl_resourceinfo_if_end_430
cepl_resourceinfo_if_else_429:
    LEA A0,cepl_resourceinfo_data_inspect_bad
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_else_432
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    JMP cepl_resourceinfo_if_end_433
cepl_resourceinfo_if_else_432:
    CALL A2,cepl_resourceinfo_fn_advance_cursor
    CALL A2,cepl_resourceinfo_fn_load_rows
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_resourceinfo_if_end_433:
cepl_resourceinfo_if_end_430:
    JMP cepl_resourceinfo_while_begin_425
cepl_resourceinfo_while_end_426:
cepl_resourceinfo_if_end_421:
cepl_resourceinfo_if_end_416:
    LEA A0,cepl_resourceinfo_array_page_focus
    LEA A1,cepl_resourceinfo_data_inspect_page
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV [A1],R0
    CALL A2,cepl_resourceinfo_fn_show_panel
cepl_resourceinfo_fn_turn_page_return_25:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_view_item:
    ADD A3,#-24
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_434
    JMP cepl_resourceinfo_fn_view_item_return_26
cepl_resourceinfo_if_end_434:
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R0,[A0]
    MOV [A3+4],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+4]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_row_keys
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,#193
    LEA A0,cepl_resourceinfo_array_row_data
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    CALL A2,cepl_resourceinfo_fn_close_panel
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_436
    JMP cepl_resourceinfo_if_end_435
cepl_resourceinfo_eq_true_436:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_modal
    ADD A3,#8
    MOV [A3+16],R0
cepl_resourceinfo_if_end_435:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_438
    JMP cepl_resourceinfo_if_end_437
cepl_resourceinfo_eq_true_438:
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_message
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    LEA A0,cepl_resourceinfo_str_65
    CALL A2,cepl_resourceinfo_fn_add_suffix
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_add_suffix
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_str_66
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_message
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_modal
    ADD A3,#8
    MOV [A3+16],R0
cepl_resourceinfo_if_end_437:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_440
    JMP cepl_resourceinfo_if_end_439
cepl_resourceinfo_eq_true_440:
    LEA A0,cepl_resourceinfo_array_row_other
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceinfo_data_other
    MOV [A0],A1
    LEA A0,cepl_resourceinfo_data_inspect_dir
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_443
    JMP cepl_resourceinfo_if_else_441
cepl_resourceinfo_eq_zero_true_443:
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_str_67
    MOV A2,A3
    MOV [A2],A0
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_detail_id
    ADD A3,#8
    LEA A0,cepl_resourceinfo_str_68
    CALL A2,cepl_resourceinfo_fn_add_suffix
    LEA A1,cepl_resourceinfo_data_other
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_add_num
    JMP cepl_resourceinfo_if_end_442
cepl_resourceinfo_if_else_441:
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_str_67
    MOV A2,A3
    MOV [A2],A0
    LEA A1,cepl_resourceinfo_data_other
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_detail_id
    ADD A3,#8
    LEA A0,cepl_resourceinfo_str_68
    CALL A2,cepl_resourceinfo_fn_add_suffix
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_add_num
cepl_resourceinfo_if_end_442:
    LEA A0,cepl_resourceinfo_array_message
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_modal
    ADD A3,#8
    MOV [A3+16],R0
cepl_resourceinfo_if_end_439:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_445
    JMP cepl_resourceinfo_if_end_444
cepl_resourceinfo_eq_true_445:
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_str_69
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_modal
    ADD A3,#8
    MOV [A3+16],R0
cepl_resourceinfo_if_end_444:
    CALL A2,cepl_resourceinfo_fn_show_panel
cepl_resourceinfo_fn_view_item_return_26:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceinfo_fn_open_section:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,cepl_resourceinfo_fn_close_panel
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_card_row
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_447
    JMP cepl_resourceinfo_if_end_446
cepl_resourceinfo_eq_true_447:
    MOV R0,#4
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
cepl_resourceinfo_if_end_446:
    LEA A0,cepl_resourceinfo_data_card_row
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_449
    JMP cepl_resourceinfo_if_end_448
cepl_resourceinfo_eq_true_449:
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
cepl_resourceinfo_if_end_448:
    LEA A0,cepl_resourceinfo_data_card_row
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_451
    JMP cepl_resourceinfo_if_end_450
cepl_resourceinfo_eq_true_451:
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
cepl_resourceinfo_if_end_450:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_dir
    MOV [A1],R0
    CALL A2,cepl_resourceinfo_fn_reset_details
    CALL A2,cepl_resourceinfo_fn_load_rows
    CALL A2,cepl_resourceinfo_fn_show_panel
cepl_resourceinfo_fn_open_section_return_27:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourceinfo_fn_use_letter:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_452
    MOV R0,#122
    MOV R1,[A3+4]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_453
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceinfo_if_end_453:
cepl_resourceinfo_if_end_452:
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_455
    JMP cepl_resourceinfo_if_end_454
cepl_resourceinfo_eq_zero_true_455:
    JMP cepl_resourceinfo_fn_use_letter_return_28
cepl_resourceinfo_if_end_454:
    MOV A0,#0
    LEA A1,cepl_resourceinfo_data_other
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_457
    JMP cepl_resourceinfo_if_end_456
cepl_resourceinfo_eq_zero_true_457:
    MOV R0,[A3+4]
    MOV R1,#69
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_459
    JMP cepl_resourceinfo_if_end_458
cepl_resourceinfo_eq_true_459:
    LEA A0,cepl_resourceinfo_data_editable
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_461
    JMP cepl_resourceinfo_if_end_460
cepl_resourceinfo_eq_true_461:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_460:
cepl_resourceinfo_if_end_458:
    MOV R0,[A3+4]
    MOV R1,#68
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_463
    JMP cepl_resourceinfo_if_end_462
cepl_resourceinfo_eq_true_463:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_462:
    MOV R0,[A3+4]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_465
    JMP cepl_resourceinfo_if_end_464
cepl_resourceinfo_eq_true_465:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_464:
    JMP cepl_resourceinfo_fn_use_letter_return_28
cepl_resourceinfo_if_end_456:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_467
    JMP cepl_resourceinfo_if_end_466
cepl_resourceinfo_eq_true_467:
    JMP cepl_resourceinfo_fn_use_letter_return_28
cepl_resourceinfo_if_end_466:
    MOV R0,[A3+4]
    MOV R1,#65
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_469
    JMP cepl_resourceinfo_if_end_468
cepl_resourceinfo_eq_true_469:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_468:
    MOV R0,[A3+4]
    MOV R1,#68
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_471
    JMP cepl_resourceinfo_if_end_470
cepl_resourceinfo_eq_true_471:
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_472
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R0,[A0]
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV R1,#129
    LEA A0,cepl_resourceinfo_array_row_raw
    CALL A2,cepl_resourceinfo_fn_slot_ptr
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourceinfo_array_token
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_474
    JMP cepl_resourceinfo_if_end_473
cepl_resourceinfo_eq_true_474:
    LEA A0,cepl_resourceinfo_array_row_other
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourceinfo_data_other
    MOV [A0],A1
cepl_resourceinfo_if_end_473:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_472:
cepl_resourceinfo_if_end_470:
cepl_resourceinfo_fn_use_letter_return_28:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_handle:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_resourceinfo_data_kind
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_476
    JMP cepl_resourceinfo_if_end_475
cepl_resourceinfo_eq_true_476:
    INPUT TEXTLEN
    LEA A1,cepl_resourceinfo_data_text_length
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_text_length
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_478
    JMP cepl_resourceinfo_if_end_477
cepl_resourceinfo_eq_true_478:
    MOV R0,#255
    LEA A0,cepl_resourceinfo_array_input_text
    INPUT TEXTCOPY A0 R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_480
    JMP cepl_resourceinfo_if_end_479
cepl_resourceinfo_eq_zero_true_480:
    LEA A0,cepl_resourceinfo_array_input_text
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_resourceinfo_data_choice
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_choice
    MOV R0,[A0]
    CALL A2,cepl_resourceinfo_fn_use_letter
cepl_resourceinfo_if_end_479:
cepl_resourceinfo_if_end_477:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_475:
    LEA A0,cepl_resourceinfo_data_kind
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_if_end_481
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_481:
    INPUT KEY
    LEA A1,cepl_resourceinfo_data_key
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_key
    MOV R0,[A0]
    MOV R1,#43
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_483
    JMP cepl_resourceinfo_if_end_482
cepl_resourceinfo_eq_true_483:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_485
    JMP cepl_resourceinfo_if_end_484
cepl_resourceinfo_eq_true_485:
    LEA A0,cepl_resourceinfo_data_inspect_dir
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_488
    JMP cepl_resourceinfo_if_else_486
cepl_resourceinfo_eq_zero_true_488:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_inspect_dir
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_487
cepl_resourceinfo_if_else_486:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_dir
    MOV [A1],R0
cepl_resourceinfo_if_end_487:
    CALL A2,cepl_resourceinfo_fn_close_panel
    CALL A2,cepl_resourceinfo_fn_reset_details
    CALL A2,cepl_resourceinfo_fn_load_rows
    CALL A2,cepl_resourceinfo_fn_show_panel
cepl_resourceinfo_if_end_484:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_482:
    LEA A0,cepl_resourceinfo_data_key
    MOV R0,[A0]
    MOV R1,#59
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_490
    JMP cepl_resourceinfo_if_end_489
cepl_resourceinfo_eq_true_490:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_489:
    FORM STEP
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_491
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_491:
    FORM ACTION
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_493
    JMP cepl_resourceinfo_if_end_492
cepl_resourceinfo_eq_true_493:
    CALL A2,cepl_resourceinfo_fn_close_panel
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_496
    JMP cepl_resourceinfo_if_else_494
cepl_resourceinfo_eq_zero_true_496:
    MOV R0,#256
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_495
cepl_resourceinfo_if_else_494:
    CALL A2,cepl_resourceinfo_fn_show_card
cepl_resourceinfo_if_end_495:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_492:
    MOV R0,[A3+4]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_498
    JMP cepl_resourceinfo_if_end_497
cepl_resourceinfo_eq_true_498:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_501
    JMP cepl_resourceinfo_if_else_499
cepl_resourceinfo_eq_zero_true_501:
    LISTVIEW INDEX
    LEA A1,cepl_resourceinfo_data_card_row
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_500
cepl_resourceinfo_if_else_499:
    LISTVIEW INDEX
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV [A1],R0
cepl_resourceinfo_if_end_500:
    FORM PAINT
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_502
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_end_502:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_497:
    MOV R0,[A3+4]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_504
    JMP cepl_resourceinfo_if_end_503
cepl_resourceinfo_eq_true_504:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_507
    JMP cepl_resourceinfo_if_else_505
cepl_resourceinfo_eq_zero_true_507:
    CALL A2,cepl_resourceinfo_fn_open_section
    JMP cepl_resourceinfo_if_end_506
cepl_resourceinfo_if_else_505:
    CALL A2,cepl_resourceinfo_fn_view_item
cepl_resourceinfo_if_end_506:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_503:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_508
    MOV R0,[A3+4]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_510
    JMP cepl_resourceinfo_if_end_509
cepl_resourceinfo_eq_true_510:
    MOV R0,#0
    CALL A2,cepl_resourceinfo_fn_turn_page
cepl_resourceinfo_if_end_509:
    MOV R0,[A3+4]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_512
    JMP cepl_resourceinfo_if_end_511
cepl_resourceinfo_eq_true_512:
    MOV R0,#1
    CALL A2,cepl_resourceinfo_fn_turn_page
cepl_resourceinfo_if_end_511:
cepl_resourceinfo_if_end_508:
cepl_resourceinfo_fn_handle_return_29:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourceinfo_fn_drive:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_can_resume
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_array_token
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
    MOV A0,#0
    LEA A1,cepl_resourceinfo_data_other
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_515
    JMP cepl_resourceinfo_if_else_513
cepl_resourceinfo_eq_zero_true_515:
    CALL A2,cepl_resourceinfo_fn_show_card
    JMP cepl_resourceinfo_if_end_514
cepl_resourceinfo_if_else_513:
    CALL A2,cepl_resourceinfo_fn_show_panel
cepl_resourceinfo_if_end_514:
cepl_resourceinfo_while_begin_516:
    LEA A0,cepl_resourceinfo_data_request
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_518
    JMP cepl_resourceinfo_while_end_517
cepl_resourceinfo_eq_zero_true_518:
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_519
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_end_519:
    LEA A0,cepl_resourceinfo_data_running_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_522
    JMP cepl_resourceinfo_if_else_520
cepl_resourceinfo_eq_zero_true_522:
    MOV R0,#257
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_521
cepl_resourceinfo_if_else_520:
    MOV R0,#255
    LEA A0,cepl_resourceinfo_array_events
    TERMINAL POLL_UI A0 R0
    LEA A1,cepl_resourceinfo_data_len
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_len
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_525
    JMP cepl_resourceinfo_if_else_523
cepl_resourceinfo_eq_true_525:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceinfo_event_bounded_526
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceinfo_event_done_527
cepl_resourceinfo_event_bounded_526:
    LEA A0,cepl_resourceinfo_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceinfo_abi_after_528
    JMP A1
cepl_resourceinfo_abi_after_528:
cepl_resourceinfo_event_done_527:
    LEA A1,cepl_resourceinfo_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourceinfo_data_op
    MOV [A1],R1
    LEA A1,cepl_resourceinfo_data_len
    MOV [A1],R3
    LEA A1,cepl_resourceinfo_data_io
    MOV [A1],R2
    JMP cepl_resourceinfo_if_end_524
cepl_resourceinfo_if_else_523:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_io
    MOV [A1],R0
    TERMINAL UI_ENDPOINT
    LEA A1,cepl_resourceinfo_data_ep
    MOV [A1],R0
    TERMINAL UI_OPCODE
    LEA A1,cepl_resourceinfo_data_op
    MOV [A1],R0
cepl_resourceinfo_if_end_524:
    LEA A0,cepl_resourceinfo_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_else_529
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_530
cepl_resourceinfo_if_else_529:
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_533
    JMP cepl_resourceinfo_if_else_531
cepl_resourceinfo_eq_zero_true_533:
    LEA A0,cepl_resourceinfo_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_535
    JMP cepl_resourceinfo_if_end_534
cepl_resourceinfo_eq_true_535:
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_534:
    JMP cepl_resourceinfo_if_end_532
cepl_resourceinfo_if_else_531:
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_ep
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_536
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_op
    MOV R1,[A0]
    LEA A0,cepl_resourceinfo_data_len
    MOV R2,[A0]
    LEA A0,cepl_resourceinfo_array_events
    INPUT DECODE R0 R1 A0 R2
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_538
    JMP cepl_resourceinfo_if_end_537
cepl_resourceinfo_eq_zero_true_538:
    INPUT KIND
    LEA A1,cepl_resourceinfo_data_kind
    MOV [A1],R0
    CALL A2,cepl_resourceinfo_fn_handle
cepl_resourceinfo_if_end_537:
cepl_resourceinfo_if_end_536:
cepl_resourceinfo_if_end_532:
cepl_resourceinfo_if_end_530:
cepl_resourceinfo_if_end_521:
    JMP cepl_resourceinfo_while_begin_516
cepl_resourceinfo_while_end_517:
    CALL A2,cepl_resourceinfo_fn_close_panel
    INPUT RESET
    LEA A0,cepl_resourceinfo_data_running_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_540
    JMP cepl_resourceinfo_if_end_539
cepl_resourceinfo_eq_zero_true_540:
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_542
    JMP cepl_resourceinfo_if_end_541
cepl_resourceinfo_eq_zero_true_542:
    MOV R0,#6
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_541:
    MOV R0,#257
    JMP cepl_resourceinfo_fn_drive_return_30
cepl_resourceinfo_if_end_539:
    LEA A0,cepl_resourceinfo_data_request
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_544
    JMP cepl_resourceinfo_if_end_543
cepl_resourceinfo_eq_true_544:
    MOV R0,#0
    JMP cepl_resourceinfo_fn_drive_return_30
cepl_resourceinfo_if_end_543:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_can_resume
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_request
    MOV R0,[A0]
cepl_resourceinfo_fn_drive_return_30:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourceinfo_fn_show:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R2
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_remote
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_can_resume
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_card_row
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_dir
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_resourceinfo_data_other
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_array_token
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
    JZ R0,cepl_resourceinfo_u32_eq_zero_546
    MOV R0,#0
    JMP cepl_resourceinfo_u32_eq_done_547
cepl_resourceinfo_u32_eq_zero_546:
    MOV R0,#1
cepl_resourceinfo_u32_eq_done_547:
    JZ R0,cepl_resourceinfo_if_end_545
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_545:
    MOV R0,#2
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_548
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_548:
    MOV R0,[A3+8]
    MOV R1,#52
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_549
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_549:
    MOV R0,[A3+12]
    MOV R1,#15
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_550
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_550:
    MOV R0,[A3+8]
    LEA A1,cepl_resourceinfo_data_wcol
    MOV [A1],R0
    MOV R0,[A3+12]
    LEA A1,cepl_resourceinfo_data_wrow
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_resourceinfo_data_selected_id
    MOV [A1],A0
    MOV R0,[A3+16]
    LEA A1,cepl_resourceinfo_data_policy
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    INPUT RESET
    CALL A2,cepl_resourceinfo_fn_init_numbers
    CALL A2,cepl_resourceinfo_fn_read_head
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_551
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_551:
    CALL A2,cepl_resourceinfo_fn_drive
    MOV [A3+20],R0
    MOV R0,[A3+20]
cepl_resourceinfo_fn_show_return_31:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourceinfo_fn_continue_view:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_resourceinfo_data_can_resume
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_if_end_552
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_continue_view_return_32
cepl_resourceinfo_if_end_552:
    CALL A2,cepl_resourceinfo_fn_drive
    MOV [A3+4],R0
    MOV R0,[A3+4]
cepl_resourceinfo_fn_continue_view_return_32:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourceinfo_fn_section:
    ADD A3,#-4
    MOV R0,#0
    MOV [A3],R0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_553
    LEA A0,cepl_resourceinfo_data_card_row
    MOV R0,[A0]
    MOV [A3],R0
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceinfo_if_end_553:
    MOV R0,[A3]
cepl_resourceinfo_fn_section_return_33:
    ADD A3,#4
    RET A2
cepl_resourceinfo_fn_incoming:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_555
    JMP cepl_resourceinfo_if_end_554
cepl_resourceinfo_eq_true_555:
    LEA A0,cepl_resourceinfo_data_inspect_dir
    MOV R0,[A0]
    JMP cepl_resourceinfo_fn_incoming_return_34
cepl_resourceinfo_if_end_554:
    MOV R0,#0
cepl_resourceinfo_fn_incoming_return_34:
    RET A2
cepl_resourceinfo_fn_other_id:
    LEA A1,cepl_resourceinfo_data_other
    MOV A0,[A1]
cepl_resourceinfo_fn_other_id_return_35:
    RET A2
cepl_resourceinfo_fn_copy_key:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_resourceinfo_array_token
    MOV R0,#0
    MOV R3,#64
cepl_resourceinfo_text_len_pair_558:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceinfo_text_len_done_557
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceinfo_text_len_done_557
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceinfo_text_len_556
    JMP cepl_resourceinfo_text_len_pair_558
cepl_resourceinfo_text_len_556:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceinfo_text_len_done_557
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceinfo_text_len_556
cepl_resourceinfo_text_len_done_557:
    MOV [A3+12],R0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourceinfo_u32_eq_zero_560
    MOV R0,#0
    JMP cepl_resourceinfo_u32_eq_done_561
cepl_resourceinfo_u32_eq_zero_560:
    MOV R0,#1
cepl_resourceinfo_u32_eq_done_561:
    JZ R0,cepl_resourceinfo_if_end_559
    MOV R0,#65535
    JMP cepl_resourceinfo_fn_copy_key_return_36
cepl_resourceinfo_if_end_559:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_562
    MOV R0,#65535
    JMP cepl_resourceinfo_fn_copy_key_return_36
cepl_resourceinfo_if_end_562:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourceinfo_array_token
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourceinfo_fn_copy_zero
    ADD A3,#8
    MOV R0,[A3+12]
cepl_resourceinfo_fn_copy_key_return_36:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourceinfo_fn_last_status:
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
cepl_resourceinfo_fn_last_status_return_37:
    RET A2
cepl_resourceinfo_fn_last_remote:
    LEA A0,cepl_resourceinfo_data_remote
    MOV R0,[A0]
cepl_resourceinfo_fn_last_remote_return_38:
    RET A2
; ---- language string literals ----
cepl_resourceinfo_str_0: .byte 0x5B,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x5D,0x00
cepl_resourceinfo_str_1: .byte 0x28,0x65,0x6D,0x70,0x74,0x79,0x29,0x00
cepl_resourceinfo_str_2: .byte 0x74,0x65,0x78,0x74,0x00
cepl_resourceinfo_str_3: .byte 0x6E,0x75,0x6D,0x62,0x65,0x72,0x00
cepl_resourceinfo_str_4: .byte 0x2D,0x00
cepl_resourceinfo_str_5: .byte 0x5B,0x6E,0x6F,0x74,0x20,0x73,0x65,0x74,0x5D,0x00
cepl_resourceinfo_str_6: .byte 0x5B,0x72,0x65,0x71,0x75,0x65,0x73,0x74,0x20,0x65,0x72,0x72,0x6F,0x72,0x5D,0x00
cepl_resourceinfo_str_7: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x00
cepl_resourceinfo_str_8: .byte 0x49,0x44,0x20,0x00
cepl_resourceinfo_str_9: .byte 0x20,0x20,0x20,0x20,0x42,0x79,0x74,0x65,0x73,0x20,0x00
cepl_resourceinfo_str_10: .byte 0x54,0x79,0x70,0x65,0x20,0x20,0x00
cepl_resourceinfo_str_11: .byte 0x74,0x65,0x78,0x74,0x2F,0x70,0x6C,0x61,0x69,0x6E,0x00
cepl_resourceinfo_str_12: .byte 0x74,0x65,0x78,0x74,0x2F,0x78,0x2D,0x63,0x65,0x70,0x72,0x00
cepl_resourceinfo_str_13: .byte 0x4E,0x61,0x6D,0x65,0x00
cepl_resourceinfo_str_14: .byte 0x44,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x00
cepl_resourceinfo_str_15: .byte 0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x2E,0x64,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x00
cepl_resourceinfo_str_16: .byte 0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x74,0x79,0x70,0x65,0x00
cepl_resourceinfo_str_17: .byte 0x43,0x68,0x61,0x72,0x73,0x65,0x74,0x00
cepl_resourceinfo_str_18: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x63,0x68,0x61,0x72,0x73,0x65,0x74,0x00
cepl_resourceinfo_str_19: .byte 0x4B,0x69,0x6E,0x64,0x00
cepl_resourceinfo_str_20: .byte 0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x2E,0x6B,0x69,0x6E,0x64,0x00
cepl_resourceinfo_str_21: .byte 0x43,0x72,0x65,0x61,0x74,0x65,0x64,0x00
cepl_resourceinfo_str_22: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x63,0x72,0x65,0x61,0x74,0x65,0x64,0x00
cepl_resourceinfo_str_23: .byte 0x4D,0x6F,0x64,0x69,0x66,0x69,0x65,0x64,0x00
cepl_resourceinfo_str_24: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x6D,0x6F,0x64,0x69,0x66,0x69,0x65,0x64,0x00
cepl_resourceinfo_str_25: .byte 0x53,0x65,0x63,0x74,0x69,0x6F,0x6E,0x00
cepl_resourceinfo_str_26: .byte 0x43,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x73,0x00
cepl_resourceinfo_str_27: .byte 0x50,0x72,0x6F,0x70,0x65,0x72,0x74,0x69,0x65,0x73,0x00
cepl_resourceinfo_str_28: .byte 0x44,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x2C,0x20,0x74,0x79,0x70,0x65,0x20,0x61,0x6E,0x64,0x20,0x64,0x61,0x74,0x65,0x73,0x00
cepl_resourceinfo_str_29: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x73,0x00
cepl_resourceinfo_str_30: .byte 0x4B,0x65,0x79,0x77,0x6F,0x72,0x64,0x73,0x00
cepl_resourceinfo_str_31: .byte 0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x00
cepl_resourceinfo_str_32: .byte 0x4B,0x65,0x79,0x73,0x2C,0x20,0x74,0x79,0x70,0x65,0x73,0x20,0x61,0x6E,0x64,0x20,0x76,0x61,0x6C,0x75,0x65,0x73,0x00
cepl_resourceinfo_str_33: .byte 0x52,0x65,0x6C,0x61,0x74,0x69,0x6F,0x6E,0x73,0x00
cepl_resourceinfo_str_34: .byte 0x4F,0x75,0x74,0x67,0x6F,0x69,0x6E,0x67,0x20,0x61,0x6E,0x64,0x20,0x69,0x6E,0x63,0x6F,0x6D,0x69,0x6E,0x67,0x00
cepl_resourceinfo_str_35: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x00
cepl_resourceinfo_str_36: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x20,0x20,0x20,0x20,0x52,0x65,0x61,0x64,0x20,0x6F,0x6E,0x6C,0x79,0x00
cepl_resourceinfo_str_37: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x4F,0x70,0x65,0x6E,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x42,0x61,0x63,0x6B,0x00
cepl_resourceinfo_str_38: .byte 0x52,0x20,0x52,0x65,0x6E,0x61,0x6D,0x65,0x20,0x20,0x20,0x20,0x44,0x20,0x44,0x65,0x6C,0x65,0x74,0x65,0x00
cepl_resourceinfo_str_39: .byte 0x45,0x20,0x45,0x64,0x69,0x74,0x6F,0x72,0x20,0x20,0x20,0x20,0x52,0x20,0x52,0x65,0x6E,0x61,0x6D,0x65,0x20,0x20,0x20,0x20,0x44,0x20,0x44,0x65,0x6C,0x65,0x74,0x65,0x00
cepl_resourceinfo_str_40: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x50,0x52,0x4F,0x50,0x45,0x52,0x54,0x49,0x45,0x53,0x00
cepl_resourceinfo_str_41: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x56,0x69,0x65,0x77,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x42,0x61,0x63,0x6B,0x00
cepl_resourceinfo_str_42: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x48,0x6F,0x6D,0x65,0x20,0x46,0x69,0x72,0x73,0x74,0x20,0x20,0x20,0x20,0x45,0x6E,0x64,0x20,0x4C,0x61,0x73,0x74,0x00
cepl_resourceinfo_str_43: .byte 0x50,0x72,0x6F,0x70,0x65,0x72,0x74,0x79,0x00
cepl_resourceinfo_str_44: .byte 0x56,0x61,0x6C,0x75,0x65,0x00
cepl_resourceinfo_str_45: .byte 0x41,0x20,0x41,0x64,0x64,0x20,0x20,0x20,0x44,0x20,0x52,0x65,0x6D,0x6F,0x76,0x65,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x56,0x69,0x65,0x77,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x42,0x61,0x63,0x6B,0x00
cepl_resourceinfo_str_46: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x50,0x67,0x55,0x70,0x2F,0x50,0x67,0x44,0x6E,0x20,0x50,0x61,0x67,0x65,0x00
cepl_resourceinfo_str_47: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x4D,0x45,0x54,0x41,0x44,0x41,0x54,0x41,0x00
cepl_resourceinfo_str_48: .byte 0x41,0x20,0x53,0x65,0x74,0x20,0x20,0x20,0x44,0x20,0x44,0x65,0x6C,0x65,0x74,0x65,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x56,0x69,0x65,0x77,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x42,0x61,0x63,0x6B,0x00
cepl_resourceinfo_str_49: .byte 0x4B,0x65,0x79,0x00
cepl_resourceinfo_str_50: .byte 0x54,0x79,0x70,0x65,0x00
cepl_resourceinfo_str_51: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x4C,0x41,0x54,0x49,0x4F,0x4E,0x53,0x20,0x20,0x2F,0x20,0x20,0x4F,0x55,0x54,0x47,0x4F,0x49,0x4E,0x47,0x00
cepl_resourceinfo_str_52: .byte 0x54,0x61,0x72,0x67,0x65,0x74,0x20,0x49,0x44,0x00
cepl_resourceinfo_str_53: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x4C,0x41,0x54,0x49,0x4F,0x4E,0x53,0x20,0x20,0x2F,0x20,0x20,0x49,0x4E,0x43,0x4F,0x4D,0x49,0x4E,0x47,0x00
cepl_resourceinfo_str_54: .byte 0x53,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x00
cepl_resourceinfo_str_55: .byte 0x55,0x70,0x2F,0x44,0x6E,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x50,0x67,0x55,0x70,0x2F,0x50,0x67,0x44,0x6E,0x20,0x50,0x61,0x67,0x65,0x20,0x20,0x20,0x54,0x61,0x62,0x20,0x44,0x69,0x72,0x65,0x63,0x74,0x69,0x6F,0x6E,0x00
cepl_resourceinfo_str_56: .byte 0x52,0x65,0x6C,0x61,0x74,0x69,0x6F,0x6E,0x20,0x74,0x79,0x70,0x65,0x00
cepl_resourceinfo_str_57: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x53,0x55,0x42,0x4A,0x45,0x43,0x54,0x53,0x00
cepl_resourceinfo_str_58: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x00
cepl_resourceinfo_str_59: .byte 0x20,0x20,0x20,0x20,0x50,0x61,0x67,0x65,0x20,0x00
cepl_resourceinfo_str_60: .byte 0x20,0x20,0x20,0x20,0x4D,0x6F,0x72,0x65,0x20,0x3E,0x00
cepl_resourceinfo_str_61: .byte 0x28,0x73,0x70,0x61,0x63,0x65,0x73,0x29,0x00
cepl_resourceinfo_str_62: .byte 0x00
cepl_resourceinfo_str_63: .byte 0x4F,0x4B,0x00
cepl_resourceinfo_str_64: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x6F,0x72,0x20,0x45,0x73,0x63,0x20,0x74,0x6F,0x20,0x72,0x65,0x74,0x75,0x72,0x6E,0x00
cepl_resourceinfo_str_65: .byte 0x20,0x3D,0x20,0x00
cepl_resourceinfo_str_66: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x76,0x61,0x6C,0x75,0x65,0x00
cepl_resourceinfo_str_67: .byte 0x52,0x65,0x6C,0x61,0x74,0x69,0x6F,0x6E,0x20,0x20,0x2F,0x20,0x20,0x00
cepl_resourceinfo_str_68: .byte 0x20,0x2D,0x3E,0x20,0x00
cepl_resourceinfo_str_69: .byte 0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x49,0x4E,0x46,0x4F,0x20,0x20,0x2F,0x20,0x20,0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x00
; ---- language scalar data ----
cepl_resourceinfo_data_policy: .word 0
cepl_resourceinfo_data_request: .word 0
cepl_resourceinfo_data_error_code: .word 0
cepl_resourceinfo_data_can_resume: .word 0
cepl_resourceinfo_data_card_row: .word 0
cepl_resourceinfo_data_editable: .word 0
cepl_resourceinfo_data_other: .word 0,0
cepl_resourceinfo_data_remote: .word 0
cepl_resourceinfo_data_ep: .word 0
cepl_resourceinfo_data_op: .word 0
cepl_resourceinfo_data_len: .word 0
cepl_resourceinfo_data_io: .word 0
cepl_resourceinfo_data_accepted: .word 0
cepl_resourceinfo_data_st: .word 0
cepl_resourceinfo_data_resp: .word 0
cepl_resourceinfo_data_ok: .word 0
cepl_resourceinfo_data_selected_id: .word 0,0
cepl_resourceinfo_data_selected_size: .word 0,0
cepl_resourceinfo_data_choice: .word 0
cepl_resourceinfo_data_wcol: .word 0
cepl_resourceinfo_data_wrow: .word 0
cepl_resourceinfo_data_ui_status: .word 0
cepl_resourceinfo_data_running_ui: .word 0
cepl_resourceinfo_data_view: .word 0
cepl_resourceinfo_data_allow_missing: .word 0
cepl_resourceinfo_data_number: .word 0,0
cepl_resourceinfo_data_number_arg: .word 0,0
cepl_resourceinfo_data_digit: .word 0
cepl_resourceinfo_data_numpos: .word 0
cepl_resourceinfo_data_place: .word 0,0
cepl_resourceinfo_data_numberlen: .word 0
cepl_resourceinfo_data_digit_active: .word 0
cepl_resourceinfo_data_show_digits: .word 0
cepl_resourceinfo_data_key: .word 0
cepl_resourceinfo_data_kind: .word 0
cepl_resourceinfo_data_text_length: .word 0
cepl_resourceinfo_data_label_limit: .word 0
cepl_resourceinfo_data_fw: .word 0
cepl_resourceinfo_data_inspect_dir: .word 0
cepl_resourceinfo_data_inspect_page: .word 0
cepl_resourceinfo_data_inspect_count: .word 0
cepl_resourceinfo_data_inspect_more: .word 0
cepl_resourceinfo_data_inspect_select: .word 0
cepl_resourceinfo_data_inspect_bad: .word 0
cepl_resourceinfo_data_inspect_limit: .word 0
cepl_resourceinfo_data_panel: .word 0
cepl_resourceinfo_data_base_page: .word 0,0
; ---- language arrays ----
cepl_resourceinfo_array_mime: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_identity: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_typeline: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_token: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_events: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_rbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_browse_label: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_numbuf: .byte 0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_decimal_places: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_input_text: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_page_keys: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_page_other: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_page_focus: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_row_keys: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_row_raw: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_row_data: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_row_other: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_row_ids: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_row_kind: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_full_name: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_value_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_message: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_temp_str: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_part_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourceinfo_array_compact_lines: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
