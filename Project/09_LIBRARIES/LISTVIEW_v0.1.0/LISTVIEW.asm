cepl_listview_fn_reset:
    ADD A3,#-4
    MOV R0,#0
    MOV [A3],R0
cepl_listview_while_begin_24:
    MOV R0,[A3]
    LEA A1,cepl_listview_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_listview_while_end_25
    LEA A0,cepl_listview_array_bases
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,#0
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_24
cepl_listview_while_end_25:
    MOV R0,#0
    LEA A1,cepl_listview_data_state
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_num
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_nc
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_widthv
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_flags
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_cur
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_topv
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_depth
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_repaint
    MOV [A1],R0
cepl_listview_fn_reset_return_0:
    ADD A3,#4
    RET A2
cepl_listview_fn_init:
    ADD A3,#-8
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_26
    MOV R0,#2
    JMP cepl_listview_fn_init_return_1
cepl_listview_if_end_26:
    MOV R0,[A3]
    JZ R0,cepl_listview_eq_zero_true_28
    JMP cepl_listview_if_end_27
cepl_listview_eq_zero_true_28:
    MOV R0,#5
    JMP cepl_listview_fn_init_return_1
cepl_listview_if_end_27:
    MOV R0,#32
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_listview_if_end_29
    MOV R0,#5
    JMP cepl_listview_fn_init_return_1
cepl_listview_if_end_29:
cepl_listview_while_begin_30:
    MOV R0,[A3+4]
    MOV R1,#180
    LT R0,R1
    JZ R0,cepl_listview_while_end_31
    LEA A0,cepl_listview_array_spaces
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,#32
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
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_30
cepl_listview_while_end_31:
    MOV R0,#1
    LEA A1,cepl_listview_data_state
    MOV [A1],R0
    MOV R0,#2
    LEA A1,cepl_listview_data_widthv
    MOV [A1],R0
    MOV R0,[A3]
    LEA A1,cepl_listview_data_depth
    MOV [A1],R0
    MOV R0,#0
cepl_listview_fn_init_return_1:
    ADD A3,#8
    RET A2
cepl_listview_fn_column:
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
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_listview_if_end_32
    MOV R0,#1
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_32:
    LEA A0,cepl_listview_data_nc
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_34
    JMP cepl_listview_if_end_33
cepl_listview_eq_true_34:
    MOV R0,#4
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_33:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_listview_u32_eq_zero_36
    MOV R0,#0
    JMP cepl_listview_u32_eq_done_37
cepl_listview_u32_eq_zero_36:
    MOV R0,#1
cepl_listview_u32_eq_done_37:
    JZ R0,cepl_listview_if_end_35
    MOV R0,#6
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_35:
    MOV R0,[A3+8]
    MOV R1,#2
    LT R0,R1
    JZ R0,cepl_listview_if_end_38
    MOV R0,#6
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_38:
    MOV R0,#256
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_listview_if_end_39
    MOV R0,#6
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_39:
    MOV R0,#1
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_listview_if_end_40
    MOV R0,#3
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_40:
    MOV R0,[A3+12]
    MOV R1,#3
    LT R0,R1
    JZ R0,cepl_listview_if_end_41
    MOV R0,#5
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_41:
    MOV R0,#178
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_listview_if_end_42
    MOV R0,#5
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_42:
    LEA A0,cepl_listview_data_widthv
    MOV R0,[A0]
    MOV [A3+20],R0
    LEA A0,cepl_listview_data_nc
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_43
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_listview_if_end_43:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+12]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,#180
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_listview_if_end_44
    MOV R0,#5
    JMP cepl_listview_fn_column_return_2
cepl_listview_if_end_44:
    MOV R0,[A3+20]
    LEA A1,cepl_listview_data_widthv
    MOV [A1],R0
    LEA A0,cepl_listview_array_bases
    LEA A1,cepl_listview_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_listview_array_strides
    LEA A1,cepl_listview_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+8]
    MOV [A0],R0
    LEA A0,cepl_listview_array_widths
    LEA A1,cepl_listview_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+12]
    MOV [A0],R0
    LEA A0,cepl_listview_array_sides
    LEA A1,cepl_listview_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+16]
    MOV [A0],R0
    LEA A0,cepl_listview_data_nc
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#0
cepl_listview_fn_column_return_2:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_listview_fn_slot:
    ADD A3,#-20
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_listview_array_bases
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#12
    MOV [A0],A1
    LEA A0,cepl_listview_array_strides
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    MOV A1,#ABI_MUL
    LEA A2,cepl_listview_abi_after_45
    JMP A1
cepl_listview_abi_after_45:
    MOV [A3+16],R0
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_listview_addr_u16_low_46
    ADD A0,R1
    JMP cepl_listview_addr_u16_done_47
cepl_listview_addr_u16_low_46:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_listview_addr_u16_done_47:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
cepl_listview_fn_slot_return_3:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_listview_fn_utfok:
    ADD A3,#-40
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
    MOV R0,#0
    MOV [A3+36],R0
cepl_listview_while_begin_48:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_listview_while_end_49
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_listview_if_end_50
    MOV R0,#0
    JMP cepl_listview_fn_utfok_return_4
cepl_listview_if_end_50:
    MOV R0,[A3+16]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_52
    JMP cepl_listview_if_end_51
cepl_listview_eq_true_52:
    MOV R0,#0
    JMP cepl_listview_fn_utfok_return_4
cepl_listview_if_end_51:
    MOV R0,[A3+16]
    MOV R1,#128
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_if_end_53
    MOV R0,[A3+16]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_listview_if_end_54
    MOV R0,#0
    JMP cepl_listview_fn_utfok_return_4
cepl_listview_if_end_54:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,[A3+16]
    MOV R1,#224
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_if_end_55
    MOV R0,#2
    MOV [A3+24],R0
cepl_listview_if_end_55:
    MOV R0,[A3+16]
    MOV R1,#240
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_if_end_56
    MOV R0,#3
    MOV [A3+24],R0
cepl_listview_if_end_56:
    MOV R0,[A3+16]
    MOV R1,#245
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_if_end_57
    MOV R0,#0
    JMP cepl_listview_fn_utfok_return_4
cepl_listview_if_end_57:
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
    MOV R0,[A3+16]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_59
    JMP cepl_listview_if_end_58
cepl_listview_eq_true_59:
    MOV R0,#160
    MOV [A3+28],R0
cepl_listview_if_end_58:
    MOV R0,[A3+16]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_61
    JMP cepl_listview_if_end_60
cepl_listview_eq_true_61:
    MOV R0,#160
    MOV [A3+28],R0
cepl_listview_if_end_60:
    MOV R0,[A3+16]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_63
    JMP cepl_listview_if_end_62
cepl_listview_eq_true_63:
    MOV R0,#159
    MOV [A3+32],R0
cepl_listview_if_end_62:
    MOV R0,[A3+16]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_65
    JMP cepl_listview_if_end_64
cepl_listview_eq_true_65:
    MOV R0,#144
    MOV [A3+28],R0
cepl_listview_if_end_64:
    MOV R0,[A3+16]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_67
    JMP cepl_listview_if_end_66
cepl_listview_eq_true_67:
    MOV R0,#143
    MOV [A3+32],R0
cepl_listview_if_end_66:
cepl_listview_while_begin_68:
    MOV R0,[A3+24]
    JZ R0,cepl_listview_while_end_69
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_if_end_70
    MOV R0,#0
    JMP cepl_listview_fn_utfok_return_4
cepl_listview_if_end_70:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+16]
    MOV R1,#239
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_72
    JMP cepl_listview_if_end_71
cepl_listview_eq_true_72:
    MOV R0,[A3+24]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_75
    JMP cepl_listview_if_else_73
cepl_listview_eq_true_75:
    MOV R0,[A3+20]
    MOV [A3+36],R0
    JMP cepl_listview_if_end_74
cepl_listview_if_else_73:
    MOV R0,[A3+36]
    MOV R1,#187
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_77
    JMP cepl_listview_if_end_76
cepl_listview_eq_true_77:
    MOV R0,[A3+20]
    MOV R1,#191
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_79
    JMP cepl_listview_if_end_78
cepl_listview_eq_true_79:
    MOV R0,#0
    JMP cepl_listview_fn_utfok_return_4
cepl_listview_if_end_78:
cepl_listview_if_end_76:
cepl_listview_if_end_74:
cepl_listview_if_end_71:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,[A3+20]
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_listview_if_end_80
    MOV R0,#0
    JMP cepl_listview_fn_utfok_return_4
cepl_listview_if_end_80:
    MOV R0,[A3+32]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_listview_if_end_81
    MOV R0,#0
    JMP cepl_listview_fn_utfok_return_4
cepl_listview_if_end_81:
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_listview_while_begin_68
cepl_listview_while_end_69:
cepl_listview_if_end_53:
    JMP cepl_listview_while_begin_48
cepl_listview_while_end_49:
    MOV R0,#1
cepl_listview_fn_utfok_return_4:
    MOV A2,[A3]
    ADD A3,#40
    RET A2
cepl_listview_fn_measure:
    ADD A3,#-28
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_listview_u32_eq_zero_83
    MOV R0,#0
    JMP cepl_listview_u32_eq_done_84
cepl_listview_u32_eq_zero_83:
    MOV R0,#1
cepl_listview_u32_eq_done_84:
    JZ R0,cepl_listview_if_end_82
    MOV R0,#256
    JMP cepl_listview_fn_measure_return_5
cepl_listview_if_end_82:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
cepl_listview_while_begin_85:
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_listview_while_end_86
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_listview_eq_zero_true_88
    JMP cepl_listview_if_end_87
cepl_listview_eq_zero_true_88:
    MOV R0,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_listview_fn_utfok
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_90
    JMP cepl_listview_if_end_89
cepl_listview_eq_true_90:
    MOV R0,[A3+16]
    JMP cepl_listview_fn_measure_return_5
cepl_listview_if_end_89:
    MOV R0,#256
    JMP cepl_listview_fn_measure_return_5
cepl_listview_if_end_87:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_85
cepl_listview_while_end_86:
    MOV R0,#256
cepl_listview_fn_measure_return_5:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_listview_fn_cells:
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
cepl_listview_while_begin_91:
    MOV R0,[A3+8]
    JZ R0,cepl_listview_while_end_92
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_listview_if_else_93
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_if_end_94
cepl_listview_if_else_93:
    MOV R0,#191
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_listview_if_end_95
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_listview_if_end_95:
cepl_listview_if_end_94:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_listview_while_begin_91
cepl_listview_while_end_92:
    MOV R0,[A3+12]
cepl_listview_fn_cells_return_6:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_listview_fn_keep_visible:
    ADD A3,#-4
    MOV R0,#0
    MOV [A3],R0
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    LEA A1,cepl_listview_data_topv
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_listview_if_end_96
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    LEA A1,cepl_listview_data_topv
    MOV [A1],R0
cepl_listview_if_end_96:
    LEA A0,cepl_listview_data_topv
    MOV R0,[A0]
    MOV [A3],R0
    MOV A0,A3
    MOV R0,[A0]
    LEA A1,cepl_listview_data_depth
    MOV R1,[A1]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    MOV R1,[A3]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_if_end_97
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    LEA A1,cepl_listview_data_topv
    MOV [A1],R0
    LEA A0,cepl_listview_data_topv
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_listview_data_topv
    MOV R0,[A0]
    LEA A1,cepl_listview_data_depth
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
cepl_listview_if_end_97:
cepl_listview_fn_keep_visible_return_7:
    ADD A3,#4
    RET A2
cepl_listview_fn_reject:
    ADD A3,#-4
    MOV [A3],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_num
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_flags
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_cur
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_topv
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_listview_data_repaint
    MOV [A1],R0
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_99
    JMP cepl_listview_if_end_98
cepl_listview_eq_true_99:
    MOV R0,#1
    LEA A1,cepl_listview_data_state
    MOV [A1],R0
cepl_listview_if_end_98:
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_101
    JMP cepl_listview_if_end_100
cepl_listview_eq_true_101:
    MOV R0,#4
    LEA A1,cepl_listview_data_state
    MOV [A1],R0
cepl_listview_if_end_100:
    MOV R0,[A3]
cepl_listview_fn_reject_return_8:
    ADD A3,#4
    RET A2
cepl_listview_fn_page:
    ADD A3,#-60
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV A2,A3
    ADD A2,#16
    MOV [A2],A1
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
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
    MOV R0,#0
    MOV [A3+44],R0
    MOV R0,#0
    MOV [A3+48],R0
    MOV R0,#0
    MOV [A3+52],R0
    MOV R0,#0
    MOV [A3+56],R0
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    JZ R0,cepl_listview_eq_zero_true_103
    JMP cepl_listview_if_end_102
cepl_listview_eq_zero_true_103:
    MOV R0,#1
    JMP cepl_listview_fn_page_return_9
cepl_listview_if_end_102:
    LEA A0,cepl_listview_data_nc
    MOV R0,[A0]
    JZ R0,cepl_listview_eq_zero_true_105
    JMP cepl_listview_if_end_104
cepl_listview_eq_zero_true_105:
    MOV R0,#1
    JMP cepl_listview_fn_page_return_9
cepl_listview_if_end_104:
    MOV R0,#32
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_listview_if_end_106
    MOV R0,#4
    CALL A2,cepl_listview_fn_reject
    MOV [A3+56],R0
    MOV R0,[A3+56]
    JMP cepl_listview_fn_page_return_9
cepl_listview_if_end_106:
    MOV R0,#3
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_listview_if_end_107
    MOV R0,#3
    CALL A2,cepl_listview_fn_reject
    MOV [A3+56],R0
    MOV R0,[A3+56]
    JMP cepl_listview_fn_page_return_9
cepl_listview_if_end_107:
    MOV R0,[A3+8]
    JZ R0,cepl_listview_if_end_108
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_listview_u32_eq_zero_110
    MOV R0,#0
    JMP cepl_listview_u32_eq_done_111
cepl_listview_u32_eq_zero_110:
    MOV R0,#1
cepl_listview_u32_eq_done_111:
    JZ R0,cepl_listview_if_end_109
    MOV R0,#6
    CALL A2,cepl_listview_fn_reject
    MOV [A3+56],R0
    MOV R0,[A3+56]
    JMP cepl_listview_fn_page_return_9
cepl_listview_if_end_109:
cepl_listview_if_end_108:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
cepl_listview_while_begin_112:
    MOV R0,[A3+20]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_listview_while_end_113
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#36
    MOV [A0],A1
    MOV R0,[A3+36]
    MOV R1,[A3+38]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_listview_u32_eq_zero_115
    MOV R0,#0
    JMP cepl_listview_u32_eq_done_116
cepl_listview_u32_eq_zero_115:
    MOV R0,#1
cepl_listview_u32_eq_done_116:
    JZ R0,cepl_listview_if_end_114
    MOV R0,#3
    CALL A2,cepl_listview_fn_reject
    MOV [A3+56],R0
    MOV R0,[A3+56]
    JMP cepl_listview_fn_page_return_9
cepl_listview_if_end_114:
    MOV R0,#0
    MOV [A3+24],R0
cepl_listview_while_begin_117:
    MOV R0,[A3+24]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_listview_while_end_118
    LEA A0,cepl_listview_array_keys
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#40
    MOV [A0],A1
    MOV R0,[A3+36]
    MOV R1,[A3+38]
    MOV R2,[A3+40]
    MOV R3,[A3+42]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_listview_u32_eq_zero_120
    MOV R0,#0
    JMP cepl_listview_u32_eq_done_121
cepl_listview_u32_eq_zero_120:
    MOV R0,#1
cepl_listview_u32_eq_done_121:
    JZ R0,cepl_listview_if_end_119
    MOV R0,#3
    CALL A2,cepl_listview_fn_reject
    MOV [A3+56],R0
    MOV R0,[A3+56]
    JMP cepl_listview_fn_page_return_9
cepl_listview_if_end_119:
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_117
cepl_listview_while_end_118:
    MOV R0,[A3+36]
    MOV R1,[A3+38]
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_listview_u32_eq_zero_123
    MOV R0,#0
    JMP cepl_listview_u32_eq_done_124
cepl_listview_u32_eq_zero_123:
    MOV R0,#1
cepl_listview_u32_eq_done_124:
    JZ R0,cepl_listview_if_end_122
    MOV R0,[A3+20]
    MOV [A3+52],R0
cepl_listview_if_end_122:
    LEA A0,cepl_listview_array_keys
    MOV R1,[A3+20]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#40
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    ADD A0,#4
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_112
cepl_listview_while_end_113:
    MOV R0,#0
    MOV [A3+20],R0
cepl_listview_while_begin_125:
    MOV R0,[A3+20]
    LEA A1,cepl_listview_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_listview_while_end_126
    LEA A0,cepl_listview_array_strides
    MOV R1,[A3+20]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+48],R0
    MOV R0,#0
    MOV [A3+24],R0
cepl_listview_while_begin_127:
    MOV R0,[A3+8]
    MOV R1,[A3+24]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_while_end_128
    MOV R0,[A3+20]
    MOV R1,[A3+24]
    CALL A2,cepl_listview_fn_slot
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R0,[A3+48]
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    CALL A2,cepl_listview_fn_measure
    MOV [A3+44],R0
    MOV R0,[A3+44]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_130
    JMP cepl_listview_if_end_129
cepl_listview_eq_true_130:
    MOV R0,#6
    CALL A2,cepl_listview_fn_reject
    MOV [A3+56],R0
    MOV R0,[A3+56]
    JMP cepl_listview_fn_page_return_9
cepl_listview_if_end_129:
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_127
cepl_listview_while_end_128:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_125
cepl_listview_while_end_126:
    MOV R0,[A3+8]
    LEA A1,cepl_listview_data_num
    MOV [A1],R0
    MOV R0,[A3+12]
    LEA A1,cepl_listview_data_flags
    MOV [A1],R0
    MOV R0,[A3+52]
    LEA A1,cepl_listview_data_cur
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_topv
    MOV [A1],R0
    CALL A2,cepl_listview_fn_keep_visible
    MOV R0,#1
    LEA A1,cepl_listview_data_repaint
    MOV [A1],R0
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    JZ R0,cepl_listview_if_else_131
    MOV R0,#2
    LEA A1,cepl_listview_data_state
    MOV [A1],R0
    JMP cepl_listview_if_end_132
cepl_listview_if_else_131:
    MOV R0,#3
    LEA A1,cepl_listview_data_state
    MOV [A1],R0
cepl_listview_if_end_132:
    MOV R0,#0
cepl_listview_fn_page_return_9:
    MOV A2,[A3]
    ADD A3,#60
    RET A2
cepl_listview_fn_select_id:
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
cepl_listview_while_begin_133:
    MOV R0,[A3+8]
    LEA A1,cepl_listview_data_num
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_listview_while_end_134
    LEA A0,cepl_listview_array_keys
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#12
    MOV [A0],A1
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_listview_u32_eq_zero_136
    MOV R0,#0
    JMP cepl_listview_u32_eq_done_137
cepl_listview_u32_eq_zero_136:
    MOV R0,#1
cepl_listview_u32_eq_done_137:
    JZ R0,cepl_listview_if_end_135
    MOV R0,[A3+8]
    LEA A1,cepl_listview_data_cur
    MOV [A1],R0
    CALL A2,cepl_listview_fn_keep_visible
    MOV R0,#0
    JMP cepl_listview_fn_select_id_return_10
cepl_listview_if_end_135:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_133
cepl_listview_while_end_134:
    MOV R0,#3
cepl_listview_fn_select_id_return_10:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_listview_fn_selected:
    ADD A3,#-4
    MOV A0,#0
    MOV A1,A3
    MOV [A1],A0
    LEA A0,cepl_listview_data_num
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_138
    LEA A0,cepl_listview_array_keys
    LEA A1,cepl_listview_data_cur
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    MOV [A0],A1
cepl_listview_if_end_138:
    MOV A1,A3
    MOV A0,[A1]
cepl_listview_fn_selected_return_11:
    ADD A3,#4
    RET A2
cepl_listview_fn_row_index:
    LEA A0,cepl_listview_data_num
    MOV R0,[A0]
    JZ R0,cepl_listview_eq_zero_true_140
    JMP cepl_listview_if_end_139
cepl_listview_eq_zero_true_140:
    MOV R0,#65535
    JMP cepl_listview_fn_row_index_return_12
cepl_listview_if_end_139:
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
cepl_listview_fn_row_index_return_12:
    RET A2
cepl_listview_fn_top_row:
    LEA A0,cepl_listview_data_topv
    MOV R0,[A0]
cepl_listview_fn_top_row_return_13:
    RET A2
cepl_listview_fn_row_count:
    LEA A0,cepl_listview_data_num
    MOV R0,[A0]
cepl_listview_fn_row_count_return_14:
    RET A2
cepl_listview_fn_total_width:
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_listview_if_end_141
    MOV R0,#0
    JMP cepl_listview_fn_total_width_return_15
cepl_listview_if_end_141:
    LEA A0,cepl_listview_data_widthv
    MOV R0,[A0]
cepl_listview_fn_total_width_return_15:
    RET A2
cepl_listview_fn_total_height:
    ADD A3,#-4
    MOV R0,#0
    MOV [A3],R0
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_listview_if_end_142
    MOV R0,#0
    JMP cepl_listview_fn_total_height_return_16
cepl_listview_if_end_142:
    LEA A0,cepl_listview_data_depth
    MOV R0,[A0]
    MOV [A3],R0
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3]
cepl_listview_fn_total_height_return_16:
    ADD A3,#4
    RET A2
cepl_listview_fn_attach:
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_listview_if_end_143
    MOV R0,#1
    JMP cepl_listview_fn_attach_return_17
cepl_listview_if_end_143:
    MOV R0,#3
    LEA A1,cepl_listview_data_state
    MOV [A1],R0
    MOV R0,#0
cepl_listview_fn_attach_return_17:
    RET A2
cepl_listview_fn_navigate:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_listview_if_end_144
    MOV R0,#0
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_144:
    MOV R0,[A3+4]
    MOV R1,#75
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_146
    JMP cepl_listview_if_end_145
cepl_listview_eq_true_146:
    LEA A0,cepl_listview_data_flags
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_148
    JMP cepl_listview_if_end_147
cepl_listview_eq_true_148:
    MOV R0,#10
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_147:
    LEA A0,cepl_listview_data_flags
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_150
    JMP cepl_listview_if_end_149
cepl_listview_eq_true_150:
    MOV R0,#10
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_149:
    MOV R0,#0
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_145:
    MOV R0,[A3+4]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_152
    JMP cepl_listview_if_end_151
cepl_listview_eq_true_152:
    LEA A0,cepl_listview_data_flags
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_if_end_153
    MOV R0,#11
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_153:
    MOV R0,#0
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_151:
    LEA A0,cepl_listview_data_num
    MOV R0,[A0]
    JZ R0,cepl_listview_eq_zero_true_155
    JMP cepl_listview_if_end_154
cepl_listview_eq_zero_true_155:
    MOV R0,#0
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_154:
    MOV R0,[A3+4]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_157
    JMP cepl_listview_if_end_156
cepl_listview_eq_true_157:
    MOV R0,#9
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_156:
    MOV R0,[A3+4]
    MOV R1,#88
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_159
    JMP cepl_listview_if_end_158
cepl_listview_eq_true_159:
    MOV R0,#9
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_158:
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    MOV [A3+8],R0
    MOV R0,[A3+4]
    MOV R1,#74
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_161
    JMP cepl_listview_if_end_160
cepl_listview_eq_true_161:
    MOV R0,#0
    LEA A1,cepl_listview_data_cur
    MOV [A1],R0
cepl_listview_if_end_160:
    MOV R0,[A3+4]
    MOV R1,#77
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_163
    JMP cepl_listview_if_end_162
cepl_listview_eq_true_163:
    LEA A0,cepl_listview_data_num
    MOV R0,[A0]
    LEA A1,cepl_listview_data_cur
    MOV [A1],R0
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_listview_if_end_162:
    MOV R0,[A3+4]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_165
    JMP cepl_listview_if_end_164
cepl_listview_eq_true_165:
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_166
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_listview_if_end_166:
cepl_listview_if_end_164:
    MOV R0,[A3+4]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_168
    JMP cepl_listview_if_end_167
cepl_listview_eq_true_168:
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+12]
    LEA A1,cepl_listview_data_num
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_listview_if_end_169
    MOV R0,[A3+12]
    LEA A1,cepl_listview_data_cur
    MOV [A1],R0
cepl_listview_if_end_169:
cepl_listview_if_end_167:
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    JZ R0,cepl_listview_if_end_170
    CALL A2,cepl_listview_fn_keep_visible
    MOV R0,#8
    JMP cepl_listview_fn_navigate_return_18
cepl_listview_if_end_170:
    MOV R0,#0
cepl_listview_fn_navigate_return_18:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_listview_fn_dirty:
    LEA A0,cepl_listview_data_repaint
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_171
    MOV R0,#1
    JMP cepl_listview_fn_dirty_return_19
cepl_listview_if_end_171:
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    LEA A1,cepl_listview_data_lastcur
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_listview_if_end_172
    MOV R0,#1
    JMP cepl_listview_fn_dirty_return_19
cepl_listview_if_end_172:
    LEA A0,cepl_listview_data_topv
    MOV R0,[A0]
    LEA A1,cepl_listview_data_lasttop
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_listview_if_end_173
    MOV R0,#1
    JMP cepl_listview_fn_dirty_return_19
cepl_listview_if_end_173:
    MOV R0,#0
cepl_listview_fn_dirty_return_19:
    RET A2
cepl_listview_fn_pad:
    ADD A3,#-8
    MOV [A3],A2
    MOV [A3+4],R0
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_eq_zero_true_175
    JMP cepl_listview_if_end_174
cepl_listview_eq_zero_true_175:
    MOV R0,[A3+4]
    JZ R0,cepl_listview_if_end_176
    MOV R0,[A3+4]
    LEA A0,cepl_listview_array_spaces
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
cepl_listview_if_end_176:
cepl_listview_if_end_174:
cepl_listview_fn_pad_return_20:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_listview_fn_draw_cell:
    ADD A3,#-48
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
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
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    CALL A2,cepl_listview_fn_slot
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_listview_array_strides
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+44],R0
    LEA A0,cepl_listview_array_widths
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+24],R0
    LEA A0,cepl_listview_array_sides
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_listview_while_begin_177:
    MOV R0,[A3+20]
    MOV R1,[A3+44]
    LT R0,R1
    JZ R0,cepl_listview_while_end_178
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+40],R0
    MOV R0,[A3+40]
    JZ R0,cepl_listview_eq_zero_true_181
    JMP cepl_listview_if_else_179
cepl_listview_eq_zero_true_181:
    MOV R0,[A3+20]
    MOV [A3+44],R0
    JMP cepl_listview_if_end_180
cepl_listview_if_else_179:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_listview_if_end_180:
    JMP cepl_listview_while_begin_177
cepl_listview_while_end_178:
    MOV R0,[A3+40]
    JZ R0,cepl_listview_if_end_182
    MOV R0,#6
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
    JMP cepl_listview_fn_draw_cell_return_21
cepl_listview_if_end_182:
    MOV R0,[A3+20]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_listview_fn_cells
    MOV [A3+28],R0
    MOV R0,[A3+24]
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_listview_if_end_183
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#-3
    MOV [A0],R0
cepl_listview_while_begin_184:
    MOV R0,[A3+24]
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_listview_while_end_185
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+40],R0
    MOV R0,[A3+40]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_listview_if_else_186
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_listview_if_end_187
cepl_listview_if_else_186:
    MOV R0,#191
    MOV R1,[A3+40]
    LT R0,R1
    JZ R0,cepl_listview_if_end_188
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_listview_if_end_188:
cepl_listview_if_end_187:
    JMP cepl_listview_while_begin_184
cepl_listview_while_end_185:
    MOV R0,[A3+20]
    JZ R0,cepl_listview_if_end_189
    MOV R0,[A3+20]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
cepl_listview_if_end_189:
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_eq_zero_true_191
    JMP cepl_listview_if_end_190
cepl_listview_eq_zero_true_191:
    LEA A0,cepl_listview_str_0
    TERMINAL TEXT A0
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
cepl_listview_if_end_190:
    JMP cepl_listview_fn_draw_cell_return_21
cepl_listview_if_end_183:
    MOV R0,[A3+24]
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    MOV R1,[A3+28]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+36]
    JZ R0,cepl_listview_if_end_192
    MOV R0,[A3+32]
    CALL A2,cepl_listview_fn_pad
cepl_listview_if_end_192:
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_eq_zero_true_194
    JMP cepl_listview_if_end_193
cepl_listview_eq_zero_true_194:
    MOV R0,[A3+20]
    JZ R0,cepl_listview_if_end_195
    MOV R0,[A3+20]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
cepl_listview_if_end_195:
cepl_listview_if_end_193:
    MOV R0,[A3+36]
    JZ R0,cepl_listview_eq_zero_true_197
    JMP cepl_listview_if_end_196
cepl_listview_eq_zero_true_197:
    MOV R0,[A3+32]
    CALL A2,cepl_listview_fn_pad
cepl_listview_if_end_196:
cepl_listview_fn_draw_cell_return_21:
    MOV A2,[A3]
    ADD A3,#48
    RET A2
cepl_listview_fn_draw_row:
    ADD A3,#-36
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#7
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_198
    JMP cepl_listview_fn_draw_row_return_22
cepl_listview_if_end_198:
    LEA A0,cepl_listview_data_y0
    MOV R0,[A0]
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    MOV R1,[A3+4]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,[A3+4]
    JZ R0,cepl_listview_eq_zero_true_201
    JMP cepl_listview_if_else_199
cepl_listview_eq_zero_true_201:
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#14
    MOV [A3+20],R0
    JMP cepl_listview_if_end_200
cepl_listview_if_else_199:
    LEA A0,cepl_listview_data_topv
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    MOV R1,[A3+4]
    ADD R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV R0,[A3+12]
    LEA A1,cepl_listview_data_num
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_listview_if_end_202
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    MOV R1,[A3+12]
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_204
    JMP cepl_listview_if_end_203
cepl_listview_eq_true_204:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,#14
    MOV [A3+16],R0
    LEA A0,cepl_listview_data_style
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_206
    JMP cepl_listview_if_end_205
cepl_listview_eq_true_206:
    MOV R0,#15
    MOV [A3+16],R0
    MOV R0,#4
    MOV [A3+20],R0
    MOV R0,#2
    MOV [A3+24],R0
cepl_listview_if_end_205:
cepl_listview_if_end_203:
cepl_listview_if_end_202:
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_listview_if_end_200:
    LEA A0,cepl_listview_data_style
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_208
    JMP cepl_listview_if_end_207
cepl_listview_eq_true_208:
    MOV R0,#8
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
cepl_listview_if_end_207:
    LEA A0,cepl_listview_data_color
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_209
    MOV R0,[A3+16]
    MOV R1,[A3+20]
    TERMINAL COLORS R0 R1
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_210
    JMP cepl_listview_fn_draw_row_return_22
cepl_listview_if_end_210:
cepl_listview_if_end_209:
    MOV R0,[A3+8]
    LEA A0,cepl_listview_data_x0
    MOV R1,[A0]
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_211
    JMP cepl_listview_fn_draw_row_return_22
cepl_listview_if_end_211:
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_213
    JMP cepl_listview_if_end_212
cepl_listview_eq_true_213:
    LEA A0,cepl_listview_data_widthv
    MOV R0,[A0]
    CALL A2,cepl_listview_fn_pad
    JMP cepl_listview_fn_draw_row_return_22
cepl_listview_if_end_212:
    LEA A0,cepl_listview_data_num
    MOV R0,[A0]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_listview_if_end_214
    LEA A0,cepl_listview_data_num
    MOV R0,[A0]
    JZ R0,cepl_listview_eq_zero_true_216
    JMP cepl_listview_if_end_215
cepl_listview_eq_zero_true_216:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_218
    JMP cepl_listview_if_end_217
cepl_listview_eq_true_218:
    LEA A0,cepl_listview_data_widthv
    MOV R0,[A0]
    MOV R1,#11
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_if_end_219
    LEA A0,cepl_listview_str_1
    TERMINAL TEXT A0
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
    LEA A0,cepl_listview_data_widthv
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#-11
    MOV [A0],R0
    MOV R0,[A3+32]
    CALL A2,cepl_listview_fn_pad
    JMP cepl_listview_fn_draw_row_return_22
cepl_listview_if_end_219:
cepl_listview_if_end_217:
cepl_listview_if_end_215:
    LEA A0,cepl_listview_data_widthv
    MOV R0,[A0]
    CALL A2,cepl_listview_fn_pad
    JMP cepl_listview_fn_draw_row_return_22
cepl_listview_if_end_214:
    MOV R0,[A3+24]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_222
    JMP cepl_listview_if_else_220
cepl_listview_eq_true_222:
    LEA A0,cepl_listview_str_2
    TERMINAL TEXT A0
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
    JMP cepl_listview_if_end_221
cepl_listview_if_else_220:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_listview_eq_true_225
    JMP cepl_listview_if_else_223
cepl_listview_eq_true_225:
    LEA A0,cepl_listview_str_3
    TERMINAL TEXT A0
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
    JMP cepl_listview_if_end_224
cepl_listview_if_else_223:
    MOV R0,#2
    CALL A2,cepl_listview_fn_pad
cepl_listview_if_end_224:
cepl_listview_if_end_221:
cepl_listview_while_begin_226:
    MOV R0,[A3+28]
    LEA A1,cepl_listview_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_listview_while_end_227
    MOV R0,[A3+28]
    JZ R0,cepl_listview_if_end_228
    MOV R0,#2
    CALL A2,cepl_listview_fn_pad
cepl_listview_if_end_228:
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_229
    JMP cepl_listview_fn_draw_row_return_22
cepl_listview_if_end_229:
    MOV R0,[A3+28]
    MOV R1,[A3+12]
    CALL A2,cepl_listview_fn_draw_cell
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_230
    JMP cepl_listview_fn_draw_row_return_22
cepl_listview_if_end_230:
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_226
cepl_listview_while_end_227:
cepl_listview_fn_draw_row_return_22:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_listview_fn_paint:
    ADD A3,#-28
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV [A3+16],R3
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    LEA A0,cepl_listview_data_state
    MOV R0,[A0]
    MOV R1,#3
    LT R0,R1
    JZ R0,cepl_listview_if_end_231
    MOV R0,#1
    JMP cepl_listview_fn_paint_return_23
cepl_listview_if_end_231:
    MOV R0,[A3+4]
    LEA A1,cepl_listview_data_y0
    MOV [A1],R0
    MOV R0,[A3+8]
    LEA A1,cepl_listview_data_x0
    MOV [A1],R0
    MOV R0,[A3+12]
    LEA A1,cepl_listview_data_style
    MOV [A1],R0
    MOV R0,[A3+16]
    LEA A1,cepl_listview_data_color
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_io
    MOV [A1],R0
    LEA A0,cepl_listview_data_repaint
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_232
    MOV R0,#0
    CALL A2,cepl_listview_fn_draw_row
cepl_listview_if_end_232:
    LEA A0,cepl_listview_data_topv
    MOV R0,[A0]
    LEA A1,cepl_listview_data_lasttop
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_listview_if_end_233
    MOV R0,#1
    LEA A1,cepl_listview_data_repaint
    MOV [A1],R0
cepl_listview_if_end_233:
    LEA A0,cepl_listview_data_style
    MOV R0,[A0]
    LEA A1,cepl_listview_data_laststyle
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_listview_if_end_234
    MOV R0,#1
    LEA A1,cepl_listview_data_repaint
    MOV [A1],R0
cepl_listview_if_end_234:
    LEA A0,cepl_listview_data_repaint
    MOV R0,[A0]
    JZ R0,cepl_listview_if_else_235
    MOV R0,#1
    MOV [A3+20],R0
cepl_listview_while_begin_237:
    LEA A0,cepl_listview_data_depth
    MOV R0,[A0]
    MOV R1,[A3+20]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_listview_while_end_238
    MOV R0,[A3+20]
    CALL A2,cepl_listview_fn_draw_row
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_listview_while_begin_237
cepl_listview_while_end_238:
    JMP cepl_listview_if_end_236
cepl_listview_if_else_235:
    LEA A0,cepl_listview_data_lastcur
    MOV R0,[A0]
    LEA A1,cepl_listview_data_cur
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_listview_if_end_239
    LEA A0,cepl_listview_data_lastcur
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    LEA A1,cepl_listview_data_topv
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+20]
    CALL A2,cepl_listview_fn_draw_row
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    LEA A1,cepl_listview_data_topv
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+20]
    CALL A2,cepl_listview_fn_draw_row
cepl_listview_if_end_239:
cepl_listview_if_end_236:
    LEA A0,cepl_listview_data_io
    MOV R0,[A0]
    JZ R0,cepl_listview_if_end_240
    MOV R0,#8
    JMP cepl_listview_fn_paint_return_23
cepl_listview_if_end_240:
    LEA A0,cepl_listview_data_cur
    MOV R0,[A0]
    LEA A1,cepl_listview_data_lastcur
    MOV [A1],R0
    LEA A0,cepl_listview_data_topv
    MOV R0,[A0]
    LEA A1,cepl_listview_data_lasttop
    MOV [A1],R0
    LEA A0,cepl_listview_data_style
    MOV R0,[A0]
    LEA A1,cepl_listview_data_laststyle
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_listview_data_repaint
    MOV [A1],R0
    MOV R0,#0
cepl_listview_fn_paint_return_23:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
; ---- language string literals ----
cepl_listview_str_0: .byte 0x2E,0x2E,0x2E,0x00
cepl_listview_str_1: .byte 0x20,0x20,0x28,0x65,0x6D,0x70,0x74,0x79,0x29,0x20,0x20,0x00
cepl_listview_str_2: .byte 0x3E,0x20,0x00
cepl_listview_str_3: .byte 0x2A,0x20,0x00
; ---- language scalar data ----
cepl_listview_data_state: .word 0
cepl_listview_data_depth: .word 0
cepl_listview_data_nc: .word 0
cepl_listview_data_widthv: .word 0
cepl_listview_data_num: .word 0
cepl_listview_data_flags: .word 0
cepl_listview_data_cur: .word 0
cepl_listview_data_topv: .word 0
cepl_listview_data_lasttop: .word 0
cepl_listview_data_lastcur: .word 0
cepl_listview_data_laststyle: .word 0
cepl_listview_data_repaint: .word 0
cepl_listview_data_io: .word 0
cepl_listview_data_y0: .word 0
cepl_listview_data_x0: .word 0
cepl_listview_data_style: .word 0
cepl_listview_data_color: .word 0
; ---- language arrays ----
cepl_listview_array_bases: .word 0,0,0,0,0,0,0,0
cepl_listview_array_strides: .word 0,0,0,0
cepl_listview_array_widths: .word 0,0,0,0
cepl_listview_array_sides: .word 0,0,0,0
cepl_listview_array_keys: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_listview_array_spaces: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
