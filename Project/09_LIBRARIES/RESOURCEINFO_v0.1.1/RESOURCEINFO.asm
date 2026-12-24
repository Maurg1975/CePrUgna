cepl_resourceinfo_fn_waitfile:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_ok
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_resourceinfo_data_st
    MOV [A1],R0
cepl_resourceinfo_while_begin_40:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceinfo_event_bounded_42
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceinfo_event_done_43
cepl_resourceinfo_event_bounded_42:
    LEA A0,cepl_resourceinfo_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceinfo_abi_after_44
    JMP A1
cepl_resourceinfo_abi_after_44:
cepl_resourceinfo_event_done_43:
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
    JZ R0,cepl_resourceinfo_if_end_45
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_45:
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_47
    JMP cepl_resourceinfo_if_end_46
cepl_resourceinfo_eq_zero_true_47:
    LEA A0,cepl_resourceinfo_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_49
    JMP cepl_resourceinfo_if_end_48
cepl_resourceinfo_eq_true_49:
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_48:
cepl_resourceinfo_if_end_46:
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
    JZ R0,cepl_resourceinfo_eq_true_51
    JMP cepl_resourceinfo_if_end_50
cepl_resourceinfo_eq_true_51:
    MOV R0,#4
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_50:
    LEA A0,cepl_resourceinfo_data_accepted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_53
    JMP cepl_resourceinfo_if_end_52
cepl_resourceinfo_eq_true_53:
    FILE STATUS
    LEA A1,cepl_resourceinfo_data_st
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_56
    JMP cepl_resourceinfo_if_else_54
cepl_resourceinfo_eq_zero_true_56:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_ok
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_55
cepl_resourceinfo_if_else_54:
    LEA A0,cepl_resourceinfo_data_st
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_58
    JMP cepl_resourceinfo_if_end_57
cepl_resourceinfo_eq_true_58:
    LEA A0,cepl_resourceinfo_data_allow_missing
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_60
    JMP cepl_resourceinfo_if_end_59
cepl_resourceinfo_eq_true_60:
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_59:
cepl_resourceinfo_if_end_57:
    LEA A0,cepl_resourceinfo_data_st
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_remote
    MOV [A1],R0
    MOV R0,#5
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_55:
    JMP cepl_resourceinfo_fn_waitfile_return_0
cepl_resourceinfo_if_end_52:
    JMP cepl_resourceinfo_while_begin_40
cepl_resourceinfo_while_end_41:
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
cepl_resourceinfo_while_begin_61:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_62
    MOV R0,[A3+8]
    LEA A1,cepl_resourceinfo_data_label_limit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_63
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
    JZ R0,cepl_resourceinfo_eq_true_66
    JMP cepl_resourceinfo_if_end_65
cepl_resourceinfo_eq_true_66:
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
    JZ R0,cepl_resourceinfo_if_end_67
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
    JZ R0,cepl_resourceinfo_eq_true_69
    JMP cepl_resourceinfo_if_end_68
cepl_resourceinfo_eq_true_69:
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
    JZ R0,cepl_resourceinfo_eq_true_71
    JMP cepl_resourceinfo_if_end_70
cepl_resourceinfo_eq_true_71:
    MOV R0,#63
    MOV [A3+44],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceinfo_if_end_70:
cepl_resourceinfo_if_end_68:
cepl_resourceinfo_if_end_67:
cepl_resourceinfo_if_end_65:
    MOV R0,[A3+44]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_72
    MOV R0,[A3+44]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_74
    MOV R0,#63
    MOV [A3+44],R0
cepl_resourceinfo_if_end_74:
    MOV R0,[A3+44]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_76
    JMP cepl_resourceinfo_if_end_75
cepl_resourceinfo_eq_true_76:
    MOV R0,#63
    MOV [A3+44],R0
cepl_resourceinfo_if_end_75:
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
    JMP cepl_resourceinfo_if_end_73
cepl_resourceinfo_if_else_72:
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,[A3+44]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_77
    MOV R0,#1
    MOV [A3+32],R0
    JMP cepl_resourceinfo_if_end_78
cepl_resourceinfo_if_else_77:
    MOV R0,[A3+44]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_79
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_resourceinfo_if_end_80
cepl_resourceinfo_if_else_79:
    MOV R0,[A3+44]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_81
    MOV R0,#2
    MOV [A3+12],R0
    JMP cepl_resourceinfo_if_end_82
cepl_resourceinfo_if_else_81:
    MOV R0,[A3+44]
    MOV R1,#245
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_83
    MOV R0,#3
    MOV [A3+12],R0
    JMP cepl_resourceinfo_if_end_84
cepl_resourceinfo_if_else_83:
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_84:
cepl_resourceinfo_if_end_82:
cepl_resourceinfo_if_end_80:
cepl_resourceinfo_if_end_78:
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
    JZ R0,cepl_resourceinfo_if_end_85
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_85:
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
    JZ R0,cepl_resourceinfo_if_end_86
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_86:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV R0,[A3+44]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_88
    JMP cepl_resourceinfo_if_end_87
cepl_resourceinfo_eq_true_88:
    MOV R0,#160
    MOV [A3+36],R0
cepl_resourceinfo_if_end_87:
    MOV R0,[A3+44]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_90
    JMP cepl_resourceinfo_if_end_89
cepl_resourceinfo_eq_true_90:
    MOV R0,#160
    MOV [A3+36],R0
cepl_resourceinfo_if_end_89:
    MOV R0,[A3+44]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_92
    JMP cepl_resourceinfo_if_end_91
cepl_resourceinfo_eq_true_92:
    MOV R0,#159
    MOV [A3+40],R0
cepl_resourceinfo_if_end_91:
    MOV R0,[A3+44]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_94
    JMP cepl_resourceinfo_if_end_93
cepl_resourceinfo_eq_true_94:
    MOV R0,#144
    MOV [A3+36],R0
cepl_resourceinfo_if_end_93:
    MOV R0,[A3+44]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_96
    JMP cepl_resourceinfo_if_end_95
cepl_resourceinfo_eq_true_96:
    MOV R0,#143
    MOV [A3+40],R0
cepl_resourceinfo_if_end_95:
    MOV R0,[A3+32]
    JZ R0,cepl_resourceinfo_eq_zero_true_98
    JMP cepl_resourceinfo_if_end_97
cepl_resourceinfo_eq_zero_true_98:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceinfo_while_begin_99:
    MOV R0,[A3+28]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_100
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
    JZ R0,cepl_resourceinfo_if_end_101
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_101:
    MOV R0,[A3+40]
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_102
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_102:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_99
cepl_resourceinfo_while_end_100:
cepl_resourceinfo_if_end_97:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_105
    JMP cepl_resourceinfo_if_else_103
cepl_resourceinfo_eq_true_105:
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
    JMP cepl_resourceinfo_if_end_104
cepl_resourceinfo_if_else_103:
    MOV R0,#0
    MOV [A3+28],R0
cepl_resourceinfo_while_begin_106:
    MOV R0,[A3+28]
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_107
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
    JMP cepl_resourceinfo_while_begin_106
cepl_resourceinfo_while_end_107:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
cepl_resourceinfo_if_end_104:
cepl_resourceinfo_if_end_73:
    JMP cepl_resourceinfo_if_end_64
cepl_resourceinfo_if_else_63:
    MOV R0,[A3]
    MOV [A3+4],R0
cepl_resourceinfo_if_end_64:
    JMP cepl_resourceinfo_while_begin_61
cepl_resourceinfo_while_end_62:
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
cepl_resourceinfo_while_begin_108:
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_while_end_109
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
    JMP cepl_resourceinfo_while_begin_108
cepl_resourceinfo_while_end_109:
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
cepl_resourceinfo_while_begin_110:
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_111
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
cepl_resourceinfo_while_begin_112:
    LEA A0,cepl_resourceinfo_data_digit_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_114
    JMP cepl_resourceinfo_while_end_113
cepl_resourceinfo_eq_true_114:
    LEA A0,cepl_resourceinfo_data_number
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_resourceinfo_data_place
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceinfo_u32_lt_heq_117
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceinfo_u32_lt_done_118
cepl_resourceinfo_u32_lt_heq_117:
    LEA A1,cepl_resourceinfo_data_place
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_resourceinfo_u32_lt_done_118:
    JZ R0,cepl_resourceinfo_if_else_115
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_digit_active
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_116
cepl_resourceinfo_if_else_115:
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
cepl_resourceinfo_if_end_116:
    JMP cepl_resourceinfo_while_begin_112
cepl_resourceinfo_while_end_113:
    LEA A0,cepl_resourceinfo_data_digit
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_119
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_show_digits
    MOV [A1],R0
cepl_resourceinfo_if_end_119:
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_121
    JMP cepl_resourceinfo_if_end_120
cepl_resourceinfo_eq_true_121:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_show_digits
    MOV [A1],R0
cepl_resourceinfo_if_end_120:
    LEA A0,cepl_resourceinfo_data_show_digits
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_123
    JMP cepl_resourceinfo_if_end_122
cepl_resourceinfo_eq_true_123:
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
cepl_resourceinfo_if_end_122:
    LEA A0,cepl_resourceinfo_data_numpos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_110
cepl_resourceinfo_while_end_111:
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
    LEA A2,cepl_resourceinfo_abi_after_124
    JMP A1
cepl_resourceinfo_abi_after_124:
    MOV [A3+16],R0
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceinfo_addr_u16_low_125
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_126
cepl_resourceinfo_addr_u16_low_125:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_126:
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
cepl_resourceinfo_while_begin_127:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_while_end_128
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
    JMP cepl_resourceinfo_while_begin_127
cepl_resourceinfo_while_end_128:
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
    JZ R3,cepl_resourceinfo_text_copy_trunc_132
cepl_resourceinfo_text_copy_129:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourceinfo_text_copy_last_130
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceinfo_text_copy_fit_131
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
    JMP cepl_resourceinfo_text_copy_129
cepl_resourceinfo_text_copy_last_130:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourceinfo_text_copy_fit_131
    JMP cepl_resourceinfo_text_copy_trunc_132
cepl_resourceinfo_text_copy_fit_131:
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
    JMP cepl_resourceinfo_text_copy_done_133
cepl_resourceinfo_text_copy_trunc_132:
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
cepl_resourceinfo_text_copy_done_133:
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_136
    JMP cepl_resourceinfo_if_else_134
cepl_resourceinfo_eq_zero_true_136:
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
    JMP cepl_resourceinfo_if_end_135
cepl_resourceinfo_if_else_134:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,#0
    MOV [A0],R0
cepl_resourceinfo_if_end_135:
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
cepl_resourceinfo_text_len_pair_139:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceinfo_text_len_done_138
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceinfo_text_len_done_138
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceinfo_text_len_137
    JMP cepl_resourceinfo_text_len_pair_139
cepl_resourceinfo_text_len_137:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceinfo_text_len_done_138
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceinfo_text_len_137
cepl_resourceinfo_text_len_done_138:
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
    JZ R2,cepl_resourceinfo_addr_u16_low_140
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_141
cepl_resourceinfo_addr_u16_low_140:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_141:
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
    JZ R0,cepl_resourceinfo_eq_true_143
    JMP cepl_resourceinfo_if_end_142
cepl_resourceinfo_eq_true_143:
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
cepl_resourceinfo_if_end_142:
    MOV R0,[A3+8]
    JZ R0,cepl_resourceinfo_eq_zero_true_145
    JMP cepl_resourceinfo_if_end_144
cepl_resourceinfo_eq_zero_true_145:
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
cepl_resourceinfo_if_end_144:
cepl_resourceinfo_while_begin_146:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_147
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
    JZ R0,cepl_resourceinfo_if_end_148
    MOV R0,#63
    MOV [A3+16],R0
cepl_resourceinfo_if_end_148:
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
    JMP cepl_resourceinfo_while_begin_146
cepl_resourceinfo_while_end_147:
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
    JZ R0,cepl_resourceinfo_if_end_149
    JMP cepl_resourceinfo_fn_get_value_return_11
cepl_resourceinfo_if_end_149:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_152
    JMP cepl_resourceinfo_if_else_150
cepl_resourceinfo_eq_zero_true_152:
    CALL A2,cepl_resourceinfo_fn_waitfile
    LEA A0,cepl_resourceinfo_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_155
    JMP cepl_resourceinfo_if_else_153
cepl_resourceinfo_eq_true_155:
    FILE META_TYPE
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_157
    JMP cepl_resourceinfo_if_end_156
cepl_resourceinfo_eq_true_157:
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
cepl_resourceinfo_if_end_156:
    MOV R0,#193
    LEA A0,cepl_resourceinfo_array_value_buf
    FILE META_TYPED_TEXT A0 R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_display_value
    JMP cepl_resourceinfo_if_end_154
cepl_resourceinfo_if_else_153:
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
    JZ R0,cepl_resourceinfo_eq_true_160
    JMP cepl_resourceinfo_if_else_158
cepl_resourceinfo_eq_true_160:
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
    JMP cepl_resourceinfo_if_end_159
cepl_resourceinfo_if_else_158:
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
cepl_resourceinfo_if_end_159:
cepl_resourceinfo_if_end_154:
    JMP cepl_resourceinfo_if_end_151
cepl_resourceinfo_if_else_150:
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
cepl_resourceinfo_if_end_151:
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
    JZ R0,cepl_resourceinfo_if_end_161
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_161:
    CALL A2,cepl_resourceinfo_fn_waitfile
    LEA A0,cepl_resourceinfo_data_ok
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_163
    JMP cepl_resourceinfo_if_end_162
cepl_resourceinfo_eq_zero_true_163:
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_162:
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
    JZ R0,cepl_resourceinfo_if_end_164
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_164:
    CALL A2,cepl_resourceinfo_fn_waitfile
    LEA A0,cepl_resourceinfo_data_ok
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_166
    JMP cepl_resourceinfo_if_end_165
cepl_resourceinfo_eq_zero_true_166:
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_165:
    MOV R0,#161
    LEA A0,cepl_resourceinfo_array_value_buf
    FILE NAME_DATA A0 R0
    MOV [A3+4],R0
    MOV R0,#160
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_167
    MOV R0,#4
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_read_head_return_13
cepl_resourceinfo_if_end_167:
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
    JZ R0,cepl_resourceinfo_eq_true_169
    JMP cepl_resourceinfo_if_end_168
cepl_resourceinfo_eq_true_169:
    MOV A0,A3
    ADD A0,#8
    MOV A0,[A0]
    LEA A1,cepl_resourceinfo_str_11
cepl_resourceinfo_text_cmp_170:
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
    JZ R2,cepl_resourceinfo_text_cmp_same_171
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceinfo_text_cmp_greater_173
cepl_resourceinfo_text_cmp_less_172:
    MOV R0,#1
    JMP cepl_resourceinfo_text_cmp_done_174
cepl_resourceinfo_text_cmp_greater_173:
    MOV R0,#2
    JMP cepl_resourceinfo_text_cmp_done_174
cepl_resourceinfo_text_cmp_same_171:
    JZ R0,cepl_resourceinfo_text_cmp_done_174
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceinfo_text_cmp_170
cepl_resourceinfo_text_cmp_done_174:
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceinfo_eq_zero_true_176
    JMP cepl_resourceinfo_if_end_175
cepl_resourceinfo_eq_zero_true_176:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_editable
    MOV [A1],R0
cepl_resourceinfo_if_end_175:
    MOV A0,A3
    ADD A0,#8
    MOV A0,[A0]
    LEA A1,cepl_resourceinfo_str_12
cepl_resourceinfo_text_cmp_177:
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
    JZ R2,cepl_resourceinfo_text_cmp_same_178
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourceinfo_text_cmp_greater_180
cepl_resourceinfo_text_cmp_less_179:
    MOV R0,#1
    JMP cepl_resourceinfo_text_cmp_done_181
cepl_resourceinfo_text_cmp_greater_180:
    MOV R0,#2
    JMP cepl_resourceinfo_text_cmp_done_181
cepl_resourceinfo_text_cmp_same_178:
    JZ R0,cepl_resourceinfo_text_cmp_done_181
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourceinfo_text_cmp_177
cepl_resourceinfo_text_cmp_done_181:
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourceinfo_eq_zero_true_183
    JMP cepl_resourceinfo_if_end_182
cepl_resourceinfo_eq_zero_true_183:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_editable
    MOV [A1],R0
cepl_resourceinfo_if_end_182:
cepl_resourceinfo_if_end_168:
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
    JZ R0,cepl_resourceinfo_eq_true_185
    JMP cepl_resourceinfo_if_end_184
cepl_resourceinfo_eq_true_185:
    CALL A2,cepl_resourceinfo_fn_read_properties
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_184:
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
    JZ R0,cepl_resourceinfo_eq_true_187
    JMP cepl_resourceinfo_if_end_186
cepl_resourceinfo_eq_true_187:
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
cepl_resourceinfo_if_end_186:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_189
    JMP cepl_resourceinfo_if_end_188
cepl_resourceinfo_eq_true_189:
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
cepl_resourceinfo_if_end_188:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_191
    JMP cepl_resourceinfo_if_end_190
cepl_resourceinfo_eq_true_191:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_193
    JMP cepl_resourceinfo_if_end_192
cepl_resourceinfo_eq_zero_true_193:
    LEA A0,cepl_resourceinfo_data_inspect_dir
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_196
    JMP cepl_resourceinfo_if_else_194
cepl_resourceinfo_eq_zero_true_196:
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
    JMP cepl_resourceinfo_if_end_195
cepl_resourceinfo_if_else_194:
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
cepl_resourceinfo_if_end_195:
cepl_resourceinfo_if_end_192:
cepl_resourceinfo_if_end_190:
    LEA A0,cepl_resourceinfo_data_resp
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_197
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_197:
    CALL A2,cepl_resourceinfo_fn_waitfile
    LEA A0,cepl_resourceinfo_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_if_end_198
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_198:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_200
    JMP cepl_resourceinfo_if_end_199
cepl_resourceinfo_eq_true_200:
    FILE KEY_COUNT
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV [A1],R0
    FILE KEY_MORE
    LEA A1,cepl_resourceinfo_data_inspect_more
    MOV [A1],R0
cepl_resourceinfo_if_end_199:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_202
    JMP cepl_resourceinfo_if_end_201
cepl_resourceinfo_eq_true_202:
    FILE SUBJECT_COUNT
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV [A1],R0
    FILE SUBJECT_MORE
    LEA A1,cepl_resourceinfo_data_inspect_more
    MOV [A1],R0
cepl_resourceinfo_if_end_201:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_204
    JMP cepl_resourceinfo_if_end_203
cepl_resourceinfo_eq_true_204:
    FILE REL_COUNT
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV [A1],R0
    FILE REL_MORE
    LEA A1,cepl_resourceinfo_data_inspect_more
    MOV [A1],R0
cepl_resourceinfo_if_end_203:
    LEA A0,cepl_resourceinfo_data_inspect_limit
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_205
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_205:
cepl_resourceinfo_while_begin_206:
    MOV R0,[A3+16]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_207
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
    JZ R0,cepl_resourceinfo_eq_true_209
    JMP cepl_resourceinfo_if_end_208
cepl_resourceinfo_eq_true_209:
    MOV R0,[A3+16]
    MOV R1,#129
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE KEY_DATA R0 A0 R1
    MOV [A3+24],R0
cepl_resourceinfo_if_end_208:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_211
    JMP cepl_resourceinfo_if_end_210
cepl_resourceinfo_eq_true_211:
    MOV R0,[A3+16]
    MOV R1,#129
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+24],R0
cepl_resourceinfo_if_end_210:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_213
    JMP cepl_resourceinfo_if_end_212
cepl_resourceinfo_eq_true_213:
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
    JZ R0,cepl_resourceinfo_u32_eq_zero_215
    MOV R0,#0
    JMP cepl_resourceinfo_u32_eq_done_216
cepl_resourceinfo_u32_eq_zero_215:
    MOV R0,#1
cepl_resourceinfo_u32_eq_done_216:
    JZ R0,cepl_resourceinfo_if_end_214
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_214:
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
cepl_resourceinfo_if_end_212:
    MOV R0,[A3+24]
    JZ R0,cepl_resourceinfo_eq_zero_true_218
    JMP cepl_resourceinfo_if_end_217
cepl_resourceinfo_eq_zero_true_218:
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_217:
    MOV R0,#128
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_219
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_219:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_while_begin_206
cepl_resourceinfo_while_end_207:
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_220
    LEA A0,cepl_resourceinfo_data_inspect_count
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_222
    JMP cepl_resourceinfo_if_end_221
cepl_resourceinfo_eq_zero_true_222:
    JMP cepl_resourceinfo_fn_load_rows_return_15
cepl_resourceinfo_if_end_221:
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
cepl_resourceinfo_if_end_220:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_224
    JMP cepl_resourceinfo_if_end_223
cepl_resourceinfo_eq_true_224:
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceinfo_while_begin_225:
    MOV R0,[A3+16]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_226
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
    JMP cepl_resourceinfo_while_begin_225
cepl_resourceinfo_while_end_226:
cepl_resourceinfo_if_end_223:
    MOV R0,#0
    MOV [A3+16],R0
cepl_resourceinfo_while_begin_227:
    MOV R0,[A3+16]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_228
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
cepl_resourceinfo_text_len_pair_231:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceinfo_text_len_done_230
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceinfo_text_len_done_230
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceinfo_text_len_229
    JMP cepl_resourceinfo_text_len_pair_231
cepl_resourceinfo_text_len_229:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceinfo_text_len_done_230
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceinfo_text_len_229
cepl_resourceinfo_text_len_done_230:
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_display_value
    JMP cepl_resourceinfo_while_begin_227
cepl_resourceinfo_while_end_228:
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
    JZ R0,cepl_resourceinfo_eq_true_233
    JMP cepl_resourceinfo_if_end_232
cepl_resourceinfo_eq_true_233:
    FORM CLOSE
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_panel
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_234
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_end_234:
cepl_resourceinfo_if_end_232:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_236
    JMP cepl_resourceinfo_if_end_235
cepl_resourceinfo_eq_zero_true_236:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    MOV R2,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LISTVIEW COLUMN A0 R0 R1 R2
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_235:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_238
    JMP cepl_resourceinfo_if_end_237
cepl_resourceinfo_eq_zero_true_238:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_240
    JMP cepl_resourceinfo_if_end_239
cepl_resourceinfo_eq_zero_true_240:
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_239:
cepl_resourceinfo_if_end_237:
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
    JZ R0,cepl_resourceinfo_if_end_241
    MOV R0,#166
    LEA A1,cepl_resourceinfo_data_fw
    MOV [A1],R0
cepl_resourceinfo_if_end_241:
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
    JZ R2,cepl_resourceinfo_addr_u16_low_242
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_243
cepl_resourceinfo_addr_u16_low_242:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_243:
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
    JZ R0,cepl_resourceinfo_if_end_244
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_show_card_return_20
cepl_resourceinfo_if_end_244:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_panel
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_str_35
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_246
    JMP cepl_resourceinfo_if_end_245
cepl_resourceinfo_eq_zero_true_246:
    LEA A0,cepl_resourceinfo_str_36
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourceinfo_if_end_245:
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
    JZ R0,cepl_resourceinfo_if_end_247
    LEA A0,cepl_resourceinfo_str_38
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_editable
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_249
    JMP cepl_resourceinfo_if_end_248
cepl_resourceinfo_eq_true_249:
    LEA A0,cepl_resourceinfo_str_39
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourceinfo_if_end_248:
    MOV R0,#7
    MOV R1,#12
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourceinfo_fn_field_label
cepl_resourceinfo_if_end_247:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_251
    JMP cepl_resourceinfo_if_end_250
cepl_resourceinfo_eq_zero_true_251:
    MOV R0,#4
    LISTVIEW INIT R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_250:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_253
    JMP cepl_resourceinfo_if_end_252
cepl_resourceinfo_eq_zero_true_253:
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
cepl_resourceinfo_if_end_252:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_255
    JMP cepl_resourceinfo_if_end_254
cepl_resourceinfo_eq_zero_true_255:
    MOV R0,#5
    MOV R1,#5
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_254:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_257
    JMP cepl_resourceinfo_if_end_256
cepl_resourceinfo_eq_zero_true_257:
    MOV R0,#5
    FORM START R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_256:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_260
    JMP cepl_resourceinfo_if_else_258
cepl_resourceinfo_eq_zero_true_260:
    FORM PAINT
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    JMP cepl_resourceinfo_if_pair_end_259
cepl_resourceinfo_if_else_258:
    CALL A2,cepl_resourceinfo_fn_close_panel
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_pair_end_259:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_262
    JMP cepl_resourceinfo_if_end_261
cepl_resourceinfo_eq_zero_true_262:
    JMP cepl_resourceinfo_fn_show_panel_return_21
cepl_resourceinfo_if_end_261:
    LEA A0,cepl_resourceinfo_data_inspect_bad
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_263
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_265
    JMP cepl_resourceinfo_if_end_264
cepl_resourceinfo_eq_zero_true_265:
    MOV R0,#4
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_264:
cepl_resourceinfo_if_end_263:
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_266
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_show_panel_return_21
cepl_resourceinfo_if_end_266:
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_267
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV [A1],R0
cepl_resourceinfo_if_end_267:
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
    JZ R0,cepl_resourceinfo_if_end_268
    MOV R0,#166
    LEA A1,cepl_resourceinfo_data_fw
    MOV [A1],R0
cepl_resourceinfo_if_end_268:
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
    JZ R0,cepl_resourceinfo_eq_true_271
    JMP cepl_resourceinfo_if_else_269
cepl_resourceinfo_eq_true_271:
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
    JMP cepl_resourceinfo_if_end_270
cepl_resourceinfo_if_else_269:
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_272
    LEA A0,cepl_resourceinfo_str_45
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
cepl_resourceinfo_if_end_272:
    LEA A0,cepl_resourceinfo_str_46
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_273
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceinfo_if_end_273:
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
    JZ R0,cepl_resourceinfo_u32_eq_zero_275
    MOV R0,#1
    JMP cepl_resourceinfo_u32_eq_done_276
cepl_resourceinfo_u32_eq_zero_275:
    MOV R0,#0
cepl_resourceinfo_u32_eq_done_276:
    JZ R0,cepl_resourceinfo_if_end_274
    MOV R0,#1
    MOV [A3+20],R0
cepl_resourceinfo_if_end_274:
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_277
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_resourceinfo_if_end_277:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_279
    JMP cepl_resourceinfo_if_end_278
cepl_resourceinfo_eq_true_279:
    LEA A0,cepl_resourceinfo_str_47
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_280
    LEA A0,cepl_resourceinfo_str_48
    MOV A1,A3
    ADD A1,#40
    MOV [A1],A0
cepl_resourceinfo_if_end_280:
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
cepl_resourceinfo_if_end_278:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_282
    JMP cepl_resourceinfo_if_end_281
cepl_resourceinfo_eq_true_282:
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
    JZ R0,cepl_resourceinfo_eq_true_284
    JMP cepl_resourceinfo_if_end_283
cepl_resourceinfo_eq_true_284:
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
cepl_resourceinfo_if_end_283:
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
cepl_resourceinfo_if_end_281:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_286
    JMP cepl_resourceinfo_if_end_285
cepl_resourceinfo_eq_true_286:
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
cepl_resourceinfo_if_end_285:
cepl_resourceinfo_if_end_270:
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R1,[A0]
    FORM BEGIN_UI R0 R1
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_287
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_show_panel_return_21
cepl_resourceinfo_if_end_287:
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
    JZ R0,cepl_resourceinfo_if_end_288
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
    JZ R2,cepl_resourceinfo_addr_u16_low_289
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_290
cepl_resourceinfo_addr_u16_low_289:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_290:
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
    JZ R0,cepl_resourceinfo_if_end_291
    LEA A0,cepl_resourceinfo_str_60
    CALL A2,cepl_resourceinfo_fn_add_suffix
cepl_resourceinfo_if_end_291:
cepl_resourceinfo_if_end_288:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_293
    JMP cepl_resourceinfo_if_end_292
cepl_resourceinfo_eq_zero_true_293:
    MOV R0,[A3+16]
    LISTVIEW INIT R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_292:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_295
    JMP cepl_resourceinfo_if_end_294
cepl_resourceinfo_eq_true_295:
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
cepl_resourceinfo_if_end_294:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_297
    JMP cepl_resourceinfo_if_end_296
cepl_resourceinfo_eq_true_297:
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
cepl_resourceinfo_if_end_296:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_299
    JMP cepl_resourceinfo_if_end_298
cepl_resourceinfo_eq_true_299:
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
cepl_resourceinfo_if_end_298:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_301
    JMP cepl_resourceinfo_if_end_300
cepl_resourceinfo_eq_true_301:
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
cepl_resourceinfo_if_end_300:
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
cepl_resourceinfo_while_begin_302:
    MOV R0,[A3+12]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_303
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
    JMP cepl_resourceinfo_while_begin_302
cepl_resourceinfo_while_end_303:
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceinfo_addr_u16_low_304
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_305
cepl_resourceinfo_addr_u16_low_304:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_305:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_307
    JMP cepl_resourceinfo_if_end_306
cepl_resourceinfo_eq_zero_true_307:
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
cepl_resourceinfo_if_end_306:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_309
    JMP cepl_resourceinfo_if_end_308
cepl_resourceinfo_eq_zero_true_309:
    MOV R0,#4
    MOV R1,#3
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_308:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_311
    JMP cepl_resourceinfo_if_end_310
cepl_resourceinfo_eq_zero_true_311:
    MOV R0,#4
    FORM START R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
cepl_resourceinfo_if_end_310:
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_314
    JMP cepl_resourceinfo_if_else_312
cepl_resourceinfo_eq_zero_true_314:
    FORM PAINT
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    JMP cepl_resourceinfo_if_pair_end_313
cepl_resourceinfo_if_else_312:
    CALL A2,cepl_resourceinfo_fn_close_panel
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_pair_end_313:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_316
    JMP cepl_resourceinfo_if_end_315
cepl_resourceinfo_eq_zero_true_316:
    MOV R0,#2
    JMP cepl_resourceinfo_fn_modal_return_22
cepl_resourceinfo_if_end_315:
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    MOV R1,#64
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_317
    MOV R0,#1
    MOV [A3+12],R0
cepl_resourceinfo_if_end_317:
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R0,[A0]
    MOV R1,#16
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_318
    MOV R0,#1
    MOV [A3+12],R0
cepl_resourceinfo_if_end_318:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_321
    JMP cepl_resourceinfo_if_else_319
cepl_resourceinfo_eq_zero_true_321:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_323
    JMP cepl_resourceinfo_if_end_322
cepl_resourceinfo_eq_zero_true_323:
    MOV R0,#1
    MOV [A3+24],R0
cepl_resourceinfo_if_end_322:
    JMP cepl_resourceinfo_if_end_320
cepl_resourceinfo_if_else_319:
    MOV R0,#48
    MOV [A3+16],R0
    LEA A0,cepl_resourceinfo_data_wcol
    MOV R0,[A0]
    LEA A0,cepl_resourceinfo_data_wrow
    MOV R1,[A0]
    FORM BEGIN_UI R0 R1
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_325
    JMP cepl_resourceinfo_if_end_324
cepl_resourceinfo_eq_zero_true_325:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,#1
    MOV R1,#1
    MOV R2,#2
    MOV R3,[A3+16]
    FORM LABEL R0 R1 R2 R3
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_327
    JMP cepl_resourceinfo_if_end_326
cepl_resourceinfo_eq_zero_true_327:
    MOV R0,#1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_326:
cepl_resourceinfo_if_end_324:
cepl_resourceinfo_if_end_320:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+56],R0
    MOV R0,[A3+56]
    JZ R0,cepl_resourceinfo_eq_zero_true_329
    JMP cepl_resourceinfo_if_end_328
cepl_resourceinfo_eq_zero_true_329:
    MOV R0,#6
    MOV [A3+20],R0
cepl_resourceinfo_if_end_328:
cepl_resourceinfo_while_begin_330:
    MOV R0,[A3+56]
    JZ R0,cepl_resourceinfo_while_end_331
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_if_else_332
    MOV R0,#0
    MOV [A3+56],R0
    JMP cepl_resourceinfo_if_end_333
cepl_resourceinfo_if_else_332:
    MOV R0,#0
    MOV [A3+44],R0
    MOV R0,#0
    MOV [A3+48],R0
    MOV R0,#0
    MOV [A3+68],R0
cepl_resourceinfo_while_begin_334:
    MOV R0,[A3+44]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_335
    MOV R0,[A3+56]
    JZ R0,cepl_resourceinfo_eq_zero_true_338
    JMP cepl_resourceinfo_if_else_336
cepl_resourceinfo_eq_zero_true_338:
    MOV R0,[A3+16]
    MOV [A3+44],R0
    JMP cepl_resourceinfo_if_end_337
cepl_resourceinfo_if_else_336:
    MOV R0,[A3+56]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourceinfo_if_end_339
    MOV R0,#1
    MOV [A3+68],R0
cepl_resourceinfo_if_end_339:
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
cepl_resourceinfo_while_begin_340:
    MOV R0,[A3+56]
    MOV R1,#128
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_while_end_341
    MOV R0,[A3+56]
    MOV R1,#192
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_342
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
    JMP cepl_resourceinfo_if_end_343
cepl_resourceinfo_if_else_342:
    MOV R0,#0
    MOV [A3+56],R0
cepl_resourceinfo_if_end_343:
    JMP cepl_resourceinfo_while_begin_340
cepl_resourceinfo_while_end_341:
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
cepl_resourceinfo_if_end_337:
    JMP cepl_resourceinfo_while_begin_334
cepl_resourceinfo_while_end_335:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_345
    JMP cepl_resourceinfo_if_end_344
cepl_resourceinfo_eq_zero_true_345:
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
cepl_resourceinfo_if_end_344:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_348
    JMP cepl_resourceinfo_if_else_346
cepl_resourceinfo_eq_zero_true_348:
    LEA A0,cepl_resourceinfo_array_part_buf
    MOV A1,A3
    ADD A1,#60
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#60
    MOV A0,[A1]
    DIALOG PARAGRAPH A0
    MOV [A3+20],R0
    JMP cepl_resourceinfo_if_end_347
cepl_resourceinfo_if_else_346:
    MOV R0,[A3+36]
    MOV R1,#5
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_else_349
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
    JZ R0,cepl_resourceinfo_eq_zero_true_352
    JMP cepl_resourceinfo_if_end_351
cepl_resourceinfo_eq_zero_true_352:
    MOV R0,[A3+40]
    MOV A1,A3
    ADD A1,#60
    MOV A0,[A1]
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_351:
    JMP cepl_resourceinfo_if_end_350
cepl_resourceinfo_if_else_349:
    MOV R0,#4
    MOV [A3+20],R0
cepl_resourceinfo_if_end_350:
cepl_resourceinfo_if_end_347:
    MOV A0,A3
    ADD A0,#36
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceinfo_if_end_333:
    JMP cepl_resourceinfo_while_begin_330
cepl_resourceinfo_while_end_331:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_354
    JMP cepl_resourceinfo_if_end_353
cepl_resourceinfo_eq_zero_true_354:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_357
    JMP cepl_resourceinfo_if_else_355
cepl_resourceinfo_eq_zero_true_357:
    LEA A0,cepl_resourceinfo_str_62
    DIALOG START A0
    MOV [A3+20],R0
    JMP cepl_resourceinfo_if_end_356
cepl_resourceinfo_if_else_355:
    MOV R0,#10
    MOV R1,#9
    MOV R2,#2
    MOV R3,#10
    FORM BUTTON R0 R1 R2 R3
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_359
    JMP cepl_resourceinfo_if_end_358
cepl_resourceinfo_eq_zero_true_359:
    MOV R0,#10
    LEA A0,cepl_resourceinfo_str_63
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_358:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_361
    JMP cepl_resourceinfo_if_end_360
cepl_resourceinfo_eq_zero_true_361:
    MOV R0,#12
    MOV R1,#12
    MOV R2,#2
    MOV R3,[A3+16]
    FORM LABEL R0 R1 R2 R3
    MOV [A3+20],R0
cepl_resourceinfo_if_end_360:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_363
    JMP cepl_resourceinfo_if_end_362
cepl_resourceinfo_eq_zero_true_363:
    MOV R0,#12
    LEA A0,cepl_resourceinfo_str_64
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_362:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_365
    JMP cepl_resourceinfo_if_end_364
cepl_resourceinfo_eq_zero_true_365:
    MOV R0,#10
    FORM START R0
    MOV [A3+20],R0
cepl_resourceinfo_if_end_364:
cepl_resourceinfo_if_end_356:
cepl_resourceinfo_if_end_353:
    INPUT RESET
cepl_resourceinfo_while_begin_366:
    MOV R0,[A3+32]
    JZ R0,cepl_resourceinfo_eq_zero_true_368
    JMP cepl_resourceinfo_while_end_367
cepl_resourceinfo_eq_zero_true_368:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_if_else_369
    MOV R0,#2
    MOV [A3+32],R0
    JMP cepl_resourceinfo_if_end_370
cepl_resourceinfo_if_else_369:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_373
    JMP cepl_resourceinfo_if_else_371
cepl_resourceinfo_eq_zero_true_373:
    DIALOG PAINT
    MOV [A3+20],R0
    JMP cepl_resourceinfo_if_end_372
cepl_resourceinfo_if_else_371:
    FORM PAINT
    MOV [A3+20],R0
cepl_resourceinfo_if_end_372:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_375
    JMP cepl_resourceinfo_if_end_374
cepl_resourceinfo_eq_zero_true_375:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceinfo_event_bounded_376
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceinfo_event_done_377
cepl_resourceinfo_event_bounded_376:
    LEA A0,cepl_resourceinfo_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceinfo_abi_after_378
    JMP A1
cepl_resourceinfo_abi_after_378:
cepl_resourceinfo_event_done_377:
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
    JZ R0,cepl_resourceinfo_if_else_379
    MOV R0,#8
    MOV [A3+20],R0
    JMP cepl_resourceinfo_if_end_380
cepl_resourceinfo_if_else_379:
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_383
    JMP cepl_resourceinfo_if_else_381
cepl_resourceinfo_eq_zero_true_383:
    LEA A0,cepl_resourceinfo_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_385
    JMP cepl_resourceinfo_if_end_384
cepl_resourceinfo_eq_true_385:
    MOV R0,#8
    MOV [A3+20],R0
cepl_resourceinfo_if_end_384:
    JMP cepl_resourceinfo_if_end_382
cepl_resourceinfo_if_else_381:
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_ep
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_386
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
    JZ R0,cepl_resourceinfo_eq_zero_true_388
    JMP cepl_resourceinfo_if_end_387
cepl_resourceinfo_eq_zero_true_388:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_391
    JMP cepl_resourceinfo_if_else_389
cepl_resourceinfo_eq_zero_true_391:
    DIALOG STEP
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_eq_zero_true_393
    JMP cepl_resourceinfo_if_end_392
cepl_resourceinfo_eq_zero_true_393:
    DIALOG RESULT
    MOV [A3+32],R0
cepl_resourceinfo_if_end_392:
    JMP cepl_resourceinfo_if_end_390
cepl_resourceinfo_if_else_389:
    FORM STEP
    MOV [A3+20],R0
    FORM ACTION
    MOV [A3+64],R0
    MOV R0,[A3+64]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_395
    JMP cepl_resourceinfo_if_end_394
cepl_resourceinfo_eq_true_395:
    MOV R0,#2
    MOV [A3+32],R0
cepl_resourceinfo_if_end_394:
    MOV R0,[A3+64]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_397
    JMP cepl_resourceinfo_if_end_396
cepl_resourceinfo_eq_true_397:
    MOV R0,#1
    MOV [A3+32],R0
cepl_resourceinfo_if_end_396:
cepl_resourceinfo_if_end_390:
cepl_resourceinfo_if_end_387:
cepl_resourceinfo_if_end_386:
cepl_resourceinfo_if_end_382:
cepl_resourceinfo_if_end_380:
cepl_resourceinfo_if_end_374:
cepl_resourceinfo_if_end_370:
    JMP cepl_resourceinfo_while_begin_366
cepl_resourceinfo_while_end_367:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_399
    JMP cepl_resourceinfo_if_end_398
cepl_resourceinfo_eq_true_399:
    MOV R0,[A3+12]
    JZ R0,cepl_resourceinfo_eq_zero_true_402
    JMP cepl_resourceinfo_if_else_400
cepl_resourceinfo_eq_zero_true_402:
    DIALOG CLOSE
    MOV [A3+28],R0
    JMP cepl_resourceinfo_if_end_401
cepl_resourceinfo_if_else_400:
    FORM CLOSE
    MOV [A3+28],R0
cepl_resourceinfo_if_end_401:
cepl_resourceinfo_if_end_398:
    INPUT RESET
    MOV R0,[A3+28]
    JZ R0,cepl_resourceinfo_if_end_403
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    MOV R0,#2
    JMP cepl_resourceinfo_fn_modal_return_22
cepl_resourceinfo_if_end_403:
    MOV R0,[A3+20]
    JZ R0,cepl_resourceinfo_if_end_404
    MOV R0,[A3+20]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_406
    JMP cepl_resourceinfo_if_end_405
cepl_resourceinfo_eq_true_406:
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_405:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    MOV R0,#2
    JMP cepl_resourceinfo_fn_modal_return_22
cepl_resourceinfo_if_end_404:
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
cepl_resourceinfo_while_begin_407:
    MOV R0,[A3]
    MOV R1,#17
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_408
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
    JMP cepl_resourceinfo_while_begin_407
cepl_resourceinfo_while_end_408:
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
    JZ R0,cepl_resourceinfo_if_end_409
    MOV R0,#16
    LEA A1,cepl_resourceinfo_data_inspect_limit
    MOV [A1],R0
cepl_resourceinfo_if_end_409:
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
    JZ R0,cepl_resourceinfo_if_else_410
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourceinfo_if_end_411
cepl_resourceinfo_if_else_410:
cepl_resourceinfo_while_begin_412:
    MOV R0,[A3+4]
    MOV R1,#16
    LT R0,R1
    JZ R0,cepl_resourceinfo_while_end_413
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
    JMP cepl_resourceinfo_while_begin_412
cepl_resourceinfo_while_end_413:
    LEA A1,cepl_resourceinfo_data_base_page
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_resourceinfo_if_end_411:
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
    JZ R0,cepl_resourceinfo_eq_true_415
    JMP cepl_resourceinfo_if_end_414
cepl_resourceinfo_eq_true_415:
    JMP cepl_resourceinfo_fn_turn_page_return_25
cepl_resourceinfo_if_end_414:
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
    JZ R0,cepl_resourceinfo_eq_true_418
    JMP cepl_resourceinfo_if_else_416
cepl_resourceinfo_eq_true_418:
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_420
    JMP cepl_resourceinfo_if_end_419
cepl_resourceinfo_eq_zero_true_420:
    JMP cepl_resourceinfo_fn_turn_page_return_25
cepl_resourceinfo_if_end_419:
    CALL A2,cepl_resourceinfo_fn_close_panel
    CALL A2,cepl_resourceinfo_fn_advance_cursor
    CALL A2,cepl_resourceinfo_fn_load_rows
    JMP cepl_resourceinfo_if_end_417
cepl_resourceinfo_if_else_416:
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_else_421
    CALL A2,cepl_resourceinfo_fn_close_panel
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    CALL A2,cepl_resourceinfo_fn_load_rows
    JMP cepl_resourceinfo_if_end_422
cepl_resourceinfo_if_else_421:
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
    JZ R0,cepl_resourceinfo_u32_eq_zero_424
    MOV R0,#0
    JMP cepl_resourceinfo_u32_eq_done_425
cepl_resourceinfo_u32_eq_zero_424:
    MOV R0,#1
cepl_resourceinfo_u32_eq_done_425:
    JZ R0,cepl_resourceinfo_if_end_423
    JMP cepl_resourceinfo_fn_turn_page_return_25
cepl_resourceinfo_if_end_423:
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
cepl_resourceinfo_while_begin_426:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,[A3+8]
    MOV R3,[A3+10]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceinfo_u32_lt_heq_428
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceinfo_u32_lt_done_429
cepl_resourceinfo_u32_lt_heq_428:
    MOV R2,[A3+8]
    MOV R3,[A3+10]
    LT R0,R2
cepl_resourceinfo_u32_lt_done_429:
    JZ R0,cepl_resourceinfo_while_end_427
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_432
    JMP cepl_resourceinfo_if_else_430
cepl_resourceinfo_eq_zero_true_432:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    JMP cepl_resourceinfo_if_end_431
cepl_resourceinfo_if_else_430:
    LEA A0,cepl_resourceinfo_data_inspect_bad
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_else_433
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    JMP cepl_resourceinfo_if_end_434
cepl_resourceinfo_if_else_433:
    CALL A2,cepl_resourceinfo_fn_advance_cursor
    CALL A2,cepl_resourceinfo_fn_load_rows
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_resourceinfo_if_end_434:
cepl_resourceinfo_if_end_431:
    JMP cepl_resourceinfo_while_begin_426
cepl_resourceinfo_while_end_427:
cepl_resourceinfo_if_end_422:
cepl_resourceinfo_if_end_417:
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
    JZ R0,cepl_resourceinfo_if_end_435
    JMP cepl_resourceinfo_fn_view_item_return_26
cepl_resourceinfo_if_end_435:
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
    JZ R0,cepl_resourceinfo_eq_true_437
    JMP cepl_resourceinfo_if_end_436
cepl_resourceinfo_eq_true_437:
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
cepl_resourceinfo_if_end_436:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_439
    JMP cepl_resourceinfo_if_end_438
cepl_resourceinfo_eq_true_439:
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
cepl_resourceinfo_if_end_438:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_441
    JMP cepl_resourceinfo_if_end_440
cepl_resourceinfo_eq_true_441:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_444
    JMP cepl_resourceinfo_if_else_442
cepl_resourceinfo_eq_zero_true_444:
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
    JMP cepl_resourceinfo_if_end_443
cepl_resourceinfo_if_else_442:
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
cepl_resourceinfo_if_end_443:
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
cepl_resourceinfo_if_end_440:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_446
    JMP cepl_resourceinfo_if_end_445
cepl_resourceinfo_eq_true_446:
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
cepl_resourceinfo_if_end_445:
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
    JZ R0,cepl_resourceinfo_eq_true_448
    JMP cepl_resourceinfo_if_end_447
cepl_resourceinfo_eq_true_448:
    MOV R0,#4
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
cepl_resourceinfo_if_end_447:
    LEA A0,cepl_resourceinfo_data_card_row
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_450
    JMP cepl_resourceinfo_if_end_449
cepl_resourceinfo_eq_true_450:
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
cepl_resourceinfo_if_end_449:
    LEA A0,cepl_resourceinfo_data_card_row
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_452
    JMP cepl_resourceinfo_if_end_451
cepl_resourceinfo_eq_true_452:
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_view
    MOV [A1],R0
cepl_resourceinfo_if_end_451:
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
    JZ R0,cepl_resourceinfo_if_end_453
    MOV R0,#122
    MOV R1,[A3+4]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_454
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_resourceinfo_if_end_454:
cepl_resourceinfo_if_end_453:
    LEA A0,cepl_resourceinfo_data_policy
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_456
    JMP cepl_resourceinfo_if_end_455
cepl_resourceinfo_eq_zero_true_456:
    JMP cepl_resourceinfo_fn_use_letter_return_28
cepl_resourceinfo_if_end_455:
    MOV A0,#0
    LEA A1,cepl_resourceinfo_data_other
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_458
    JMP cepl_resourceinfo_if_end_457
cepl_resourceinfo_eq_zero_true_458:
    MOV R0,[A3+4]
    MOV R1,#69
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_460
    JMP cepl_resourceinfo_if_end_459
cepl_resourceinfo_eq_true_460:
    LEA A0,cepl_resourceinfo_data_editable
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_462
    JMP cepl_resourceinfo_if_end_461
cepl_resourceinfo_eq_true_462:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_461:
cepl_resourceinfo_if_end_459:
    MOV R0,[A3+4]
    MOV R1,#68
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_464
    JMP cepl_resourceinfo_if_end_463
cepl_resourceinfo_eq_true_464:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_463:
    MOV R0,[A3+4]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_466
    JMP cepl_resourceinfo_if_end_465
cepl_resourceinfo_eq_true_466:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_465:
    JMP cepl_resourceinfo_fn_use_letter_return_28
cepl_resourceinfo_if_end_457:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_468
    JMP cepl_resourceinfo_if_end_467
cepl_resourceinfo_eq_true_468:
    JMP cepl_resourceinfo_fn_use_letter_return_28
cepl_resourceinfo_if_end_467:
    MOV R0,[A3+4]
    MOV R1,#65
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_470
    JMP cepl_resourceinfo_if_end_469
cepl_resourceinfo_eq_true_470:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_469:
    MOV R0,[A3+4]
    MOV R1,#68
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_472
    JMP cepl_resourceinfo_if_end_471
cepl_resourceinfo_eq_true_472:
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R0,[A0]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_473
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
    JZ R0,cepl_resourceinfo_eq_true_475
    JMP cepl_resourceinfo_if_end_474
cepl_resourceinfo_eq_true_475:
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
cepl_resourceinfo_if_end_474:
    MOV R0,[A3+4]
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
cepl_resourceinfo_if_end_473:
cepl_resourceinfo_if_end_471:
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
    JZ R0,cepl_resourceinfo_eq_true_477
    JMP cepl_resourceinfo_if_end_476
cepl_resourceinfo_eq_true_477:
    INPUT TEXTLEN
    LEA A1,cepl_resourceinfo_data_text_length
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_text_length
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_479
    JMP cepl_resourceinfo_if_end_478
cepl_resourceinfo_eq_true_479:
    MOV R0,#255
    LEA A0,cepl_resourceinfo_array_input_text
    INPUT TEXTCOPY A0 R0
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_481
    JMP cepl_resourceinfo_if_end_480
cepl_resourceinfo_eq_zero_true_481:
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
cepl_resourceinfo_if_end_480:
cepl_resourceinfo_if_end_478:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_476:
    LEA A0,cepl_resourceinfo_data_kind
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourceinfo_if_end_482
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_482:
    INPUT KEY
    LEA A1,cepl_resourceinfo_data_key
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_key
    MOV R0,[A0]
    MOV R1,#43
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_484
    JMP cepl_resourceinfo_if_end_483
cepl_resourceinfo_eq_true_484:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_486
    JMP cepl_resourceinfo_if_end_485
cepl_resourceinfo_eq_true_486:
    LEA A0,cepl_resourceinfo_data_inspect_dir
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_489
    JMP cepl_resourceinfo_if_else_487
cepl_resourceinfo_eq_zero_true_489:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_inspect_dir
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_488
cepl_resourceinfo_if_else_487:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_inspect_dir
    MOV [A1],R0
cepl_resourceinfo_if_end_488:
    CALL A2,cepl_resourceinfo_fn_close_panel
    CALL A2,cepl_resourceinfo_fn_reset_details
    CALL A2,cepl_resourceinfo_fn_load_rows
    CALL A2,cepl_resourceinfo_fn_show_panel
cepl_resourceinfo_if_end_485:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_483:
    LEA A0,cepl_resourceinfo_data_key
    MOV R0,[A0]
    MOV R1,#59
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_491
    JMP cepl_resourceinfo_if_end_490
cepl_resourceinfo_eq_true_491:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_490:
    FORM STEP
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_492
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_492:
    FORM ACTION
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_494
    JMP cepl_resourceinfo_if_end_493
cepl_resourceinfo_eq_true_494:
    CALL A2,cepl_resourceinfo_fn_close_panel
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_497
    JMP cepl_resourceinfo_if_else_495
cepl_resourceinfo_eq_zero_true_497:
    MOV R0,#256
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_496
cepl_resourceinfo_if_else_495:
    CALL A2,cepl_resourceinfo_fn_show_card
cepl_resourceinfo_if_end_496:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_493:
    MOV R0,[A3+4]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_499
    JMP cepl_resourceinfo_if_end_498
cepl_resourceinfo_eq_true_499:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_502
    JMP cepl_resourceinfo_if_else_500
cepl_resourceinfo_eq_zero_true_502:
    LISTVIEW INDEX
    LEA A1,cepl_resourceinfo_data_card_row
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_501
cepl_resourceinfo_if_else_500:
    LISTVIEW INDEX
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV [A1],R0
cepl_resourceinfo_if_end_501:
    FORM PAINT
    LEA A1,cepl_resourceinfo_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_503
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_end_503:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_498:
    MOV R0,[A3+4]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_505
    JMP cepl_resourceinfo_if_end_504
cepl_resourceinfo_eq_true_505:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_508
    JMP cepl_resourceinfo_if_else_506
cepl_resourceinfo_eq_zero_true_508:
    CALL A2,cepl_resourceinfo_fn_open_section
    JMP cepl_resourceinfo_if_end_507
cepl_resourceinfo_if_else_506:
    CALL A2,cepl_resourceinfo_fn_view_item
cepl_resourceinfo_if_end_507:
    JMP cepl_resourceinfo_fn_handle_return_29
cepl_resourceinfo_if_end_504:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_509
    MOV R0,[A3+4]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_511
    JMP cepl_resourceinfo_if_end_510
cepl_resourceinfo_eq_true_511:
    MOV R0,#0
    CALL A2,cepl_resourceinfo_fn_turn_page
cepl_resourceinfo_if_end_510:
    MOV R0,[A3+4]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_513
    JMP cepl_resourceinfo_if_end_512
cepl_resourceinfo_eq_true_513:
    MOV R0,#1
    CALL A2,cepl_resourceinfo_fn_turn_page
cepl_resourceinfo_if_end_512:
cepl_resourceinfo_if_end_509:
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
    JZ R0,cepl_resourceinfo_eq_zero_true_516
    JMP cepl_resourceinfo_if_else_514
cepl_resourceinfo_eq_zero_true_516:
    CALL A2,cepl_resourceinfo_fn_show_card
    JMP cepl_resourceinfo_if_end_515
cepl_resourceinfo_if_else_514:
    CALL A2,cepl_resourceinfo_fn_show_panel
cepl_resourceinfo_if_end_515:
cepl_resourceinfo_while_begin_517:
    LEA A0,cepl_resourceinfo_data_request
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_519
    JMP cepl_resourceinfo_while_end_518
cepl_resourceinfo_eq_zero_true_519:
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_520
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_running_ui
    MOV [A1],R0
cepl_resourceinfo_if_end_520:
    LEA A0,cepl_resourceinfo_data_running_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_523
    JMP cepl_resourceinfo_if_else_521
cepl_resourceinfo_eq_zero_true_523:
    MOV R0,#257
    LEA A1,cepl_resourceinfo_data_request
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_522
cepl_resourceinfo_if_else_521:
    MOV R0,#255
    LEA A0,cepl_resourceinfo_array_events
    TERMINAL POLL_UI A0 R0
    LEA A1,cepl_resourceinfo_data_len
    MOV [A1],R0
    LEA A0,cepl_resourceinfo_data_len
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_526
    JMP cepl_resourceinfo_if_else_524
cepl_resourceinfo_eq_true_526:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourceinfo_event_bounded_527
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourceinfo_event_done_528
cepl_resourceinfo_event_bounded_527:
    LEA A0,cepl_resourceinfo_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourceinfo_abi_after_529
    JMP A1
cepl_resourceinfo_abi_after_529:
cepl_resourceinfo_event_done_528:
    LEA A1,cepl_resourceinfo_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourceinfo_data_op
    MOV [A1],R1
    LEA A1,cepl_resourceinfo_data_len
    MOV [A1],R3
    LEA A1,cepl_resourceinfo_data_io
    MOV [A1],R2
    JMP cepl_resourceinfo_if_end_525
cepl_resourceinfo_if_else_524:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_io
    MOV [A1],R0
    TERMINAL UI_ENDPOINT
    LEA A1,cepl_resourceinfo_data_ep
    MOV [A1],R0
    TERMINAL UI_OPCODE
    LEA A1,cepl_resourceinfo_data_op
    MOV [A1],R0
cepl_resourceinfo_if_end_525:
    LEA A0,cepl_resourceinfo_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_else_530
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    JMP cepl_resourceinfo_if_end_531
cepl_resourceinfo_if_else_530:
    LEA A0,cepl_resourceinfo_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_534
    JMP cepl_resourceinfo_if_else_532
cepl_resourceinfo_eq_zero_true_534:
    LEA A0,cepl_resourceinfo_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_536
    JMP cepl_resourceinfo_if_end_535
cepl_resourceinfo_eq_true_536:
    MOV R0,#3
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_535:
    JMP cepl_resourceinfo_if_end_533
cepl_resourceinfo_if_else_532:
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_ep
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_537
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
    JZ R0,cepl_resourceinfo_eq_zero_true_539
    JMP cepl_resourceinfo_if_end_538
cepl_resourceinfo_eq_zero_true_539:
    INPUT KIND
    LEA A1,cepl_resourceinfo_data_kind
    MOV [A1],R0
    CALL A2,cepl_resourceinfo_fn_handle
cepl_resourceinfo_if_end_538:
cepl_resourceinfo_if_end_537:
cepl_resourceinfo_if_end_533:
cepl_resourceinfo_if_end_531:
cepl_resourceinfo_if_end_522:
    JMP cepl_resourceinfo_while_begin_517
cepl_resourceinfo_while_end_518:
    CALL A2,cepl_resourceinfo_fn_close_panel
    INPUT RESET
    LEA A0,cepl_resourceinfo_data_running_ui
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_541
    JMP cepl_resourceinfo_if_end_540
cepl_resourceinfo_eq_zero_true_541:
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_543
    JMP cepl_resourceinfo_if_end_542
cepl_resourceinfo_eq_zero_true_543:
    MOV R0,#6
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
cepl_resourceinfo_if_end_542:
    MOV R0,#257
    JMP cepl_resourceinfo_fn_drive_return_30
cepl_resourceinfo_if_end_540:
    LEA A0,cepl_resourceinfo_data_request
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_545
    JMP cepl_resourceinfo_if_end_544
cepl_resourceinfo_eq_true_545:
    MOV R0,#0
    JMP cepl_resourceinfo_fn_drive_return_30
cepl_resourceinfo_if_end_544:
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
    JZ R0,cepl_resourceinfo_u32_eq_zero_547
    MOV R0,#0
    JMP cepl_resourceinfo_u32_eq_done_548
cepl_resourceinfo_u32_eq_zero_547:
    MOV R0,#1
cepl_resourceinfo_u32_eq_done_548:
    JZ R0,cepl_resourceinfo_if_end_546
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_546:
    MOV R0,#2
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_549
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_549:
    MOV R0,[A3+8]
    MOV R1,#52
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_550
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_550:
    MOV R0,[A3+12]
    MOV R1,#15
    LT R0,R1
    JZ R0,cepl_resourceinfo_if_end_551
    MOV R0,#2
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_551:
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
    JZ R0,cepl_resourceinfo_if_end_552
    MOV R0,#257
    JMP cepl_resourceinfo_fn_show_return_31
cepl_resourceinfo_if_end_552:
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
    JZ R0,cepl_resourceinfo_if_end_553
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_continue_view_return_32
cepl_resourceinfo_if_end_553:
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
    JZ R0,cepl_resourceinfo_if_end_554
    LEA A0,cepl_resourceinfo_data_card_row
    MOV R0,[A0]
    MOV [A3],R0
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourceinfo_if_end_554:
    MOV R0,[A3]
cepl_resourceinfo_fn_section_return_33:
    ADD A3,#4
    RET A2
cepl_resourceinfo_fn_incoming:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourceinfo_eq_true_556
    JMP cepl_resourceinfo_if_end_555
cepl_resourceinfo_eq_true_556:
    LEA A0,cepl_resourceinfo_data_inspect_dir
    MOV R0,[A0]
    JMP cepl_resourceinfo_fn_incoming_return_34
cepl_resourceinfo_if_end_555:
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
cepl_resourceinfo_text_len_pair_559:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourceinfo_text_len_done_558
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourceinfo_text_len_done_558
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourceinfo_text_len_557
    JMP cepl_resourceinfo_text_len_pair_559
cepl_resourceinfo_text_len_557:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourceinfo_text_len_done_558
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourceinfo_text_len_557
cepl_resourceinfo_text_len_done_558:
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
    JZ R0,cepl_resourceinfo_u32_eq_zero_561
    MOV R0,#0
    JMP cepl_resourceinfo_u32_eq_done_562
cepl_resourceinfo_u32_eq_zero_561:
    MOV R0,#1
cepl_resourceinfo_u32_eq_done_562:
    JZ R0,cepl_resourceinfo_if_end_560
    MOV R0,#65535
    JMP cepl_resourceinfo_fn_copy_key_return_36
cepl_resourceinfo_if_end_560:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_563
    MOV R0,#65535
    JMP cepl_resourceinfo_fn_copy_key_return_36
cepl_resourceinfo_if_end_563:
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
cepl_resourceinfo_fn_reload:
    ADD A3,#-20
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_resourceinfo_data_can_resume
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_565
    JMP cepl_resourceinfo_if_end_564
cepl_resourceinfo_eq_zero_true_565:
    MOV R0,#1
    LEA A1,cepl_resourceinfo_data_error_code
    MOV [A1],R0
    MOV R0,#257
    JMP cepl_resourceinfo_fn_reload_return_39
cepl_resourceinfo_if_end_564:
    MOV R0,#0
    LEA A1,cepl_resourceinfo_data_can_resume
    MOV [A1],R0
    CALL A2,cepl_resourceinfo_fn_read_head
    LEA A0,cepl_resourceinfo_data_error_code
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_566
    MOV R0,#257
    JMP cepl_resourceinfo_fn_reload_return_39
cepl_resourceinfo_if_end_566:
    LEA A0,cepl_resourceinfo_data_view
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_567
    LEA A1,cepl_resourceinfo_data_base_page
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_inspect_page
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourceinfo_addr_u16_low_568
    ADD A0,R1
    JMP cepl_resourceinfo_addr_u16_done_569
cepl_resourceinfo_addr_u16_low_568:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourceinfo_addr_u16_done_569:
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_inspect_select
    MOV R0,[A0]
    MOV [A3+12],R0
    CALL A2,cepl_resourceinfo_fn_reset_details
    CALL A2,cepl_resourceinfo_fn_load_rows
cepl_resourceinfo_while_begin_570:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourceinfo_u32_lt_heq_572
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourceinfo_u32_lt_done_573
cepl_resourceinfo_u32_lt_heq_572:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_resourceinfo_u32_lt_done_573:
    JZ R0,cepl_resourceinfo_while_end_571
    LEA A0,cepl_resourceinfo_data_inspect_more
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_eq_zero_true_576
    JMP cepl_resourceinfo_if_else_574
cepl_resourceinfo_eq_zero_true_576:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourceinfo_data_inspect_count
    MOV R0,[A0]
    MOV [A3+12],R0
    JMP cepl_resourceinfo_if_end_575
cepl_resourceinfo_if_else_574:
    LEA A0,cepl_resourceinfo_data_inspect_bad
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_else_577
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    JMP cepl_resourceinfo_if_end_578
cepl_resourceinfo_if_else_577:
    CALL A2,cepl_resourceinfo_fn_advance_cursor
    CALL A2,cepl_resourceinfo_fn_load_rows
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_resourceinfo_if_end_578:
cepl_resourceinfo_if_end_575:
    JMP cepl_resourceinfo_while_begin_570
cepl_resourceinfo_while_end_571:
    LEA A0,cepl_resourceinfo_data_inspect_count
    MOV R0,[A0]
    JZ R0,cepl_resourceinfo_if_end_579
    MOV R0,[A3+12]
    LEA A1,cepl_resourceinfo_data_inspect_count
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourceinfo_if_end_580
    LEA A0,cepl_resourceinfo_data_inspect_count
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_resourceinfo_if_end_580:
    MOV R0,[A3+12]
    LEA A1,cepl_resourceinfo_data_inspect_select
    MOV [A1],R0
cepl_resourceinfo_if_end_579:
cepl_resourceinfo_if_end_567:
    CALL A2,cepl_resourceinfo_fn_drive
    MOV [A3+16],R0
    MOV R0,[A3+16]
cepl_resourceinfo_fn_reload_return_39:
    MOV A2,[A3]
    ADD A3,#20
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
