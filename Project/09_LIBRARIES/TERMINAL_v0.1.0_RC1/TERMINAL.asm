cepl_terminal_fn_forget:
    MOV R0,#0
    LEA A1,cepl_terminal_data_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_cols
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_rows
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_model
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_colors
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_palette
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_active
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_count
    MOV [A1],R0
cepl_terminal_fn_forget_return_0:
    RET A2
cepl_terminal_fn_pack16:
    ADD A3,#-24
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_terminal_local_fill_29:
    JZ R1,cepl_terminal_local_fill_done_30
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_terminal_local_fill_29
cepl_terminal_local_fill_done_30:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A3+4]
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#8
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,[A3]
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+20]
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
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+20]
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
cepl_terminal_fn_pack16_return_1:
    ADD A3,#24
    RET A2
cepl_terminal_fn_pack8:
    ADD A3,#-20
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_terminal_local_fill_31:
    JZ R1,cepl_terminal_local_fill_done_32
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_terminal_local_fill_31
cepl_terminal_local_fill_done_32:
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
    LEA A0,cepl_terminal_array_tx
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
cepl_terminal_fn_pack8_return_2:
    ADD A3,#20
    RET A2
cepl_terminal_fn_copy_tx:
    ADD A3,#-32
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV [A3+12],R1
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
cepl_terminal_while_begin_33:
    MOV R0,[A3+16]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_34
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+20]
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
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    JMP cepl_terminal_while_begin_33
cepl_terminal_while_end_34:
cepl_terminal_fn_copy_tx_return_3:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_terminal_fn_query:
    ADD A3,#-92
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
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
    MOV R0,#0
    MOV [A3+88],R0
    MOV R0,#3
    MOV R1,#10
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_35
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_36
cepl_terminal_endpoint_bounded_35:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_37
    JMP A1
cepl_terminal_abi_after_37:
cepl_terminal_endpoint_done_36:
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_terminal_if_end_38
    MOV R0,[A3+4]
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_38:
    MOV R0,#3
    MOV R1,#11
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_39
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_40
cepl_terminal_endpoint_bounded_39:
    LEA A0,cepl_terminal_array_rx
    MOV A1,#ABI_EP_RECV
    LEA A2,cepl_terminal_abi_after_41
    JMP A1
cepl_terminal_abi_after_41:
cepl_terminal_endpoint_done_40:
    MOV [A3+8],R0
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_terminal_if_end_42
    MOV R0,[A3+4]
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_42:
    MOV R0,[A3+8]
    MOV R1,#12
    LT R0,R1
    JZ R0,cepl_terminal_if_end_43
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_43:
    LEA A0,cepl_terminal_array_rx
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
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
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#5
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#7
    MOV R0,[A0]
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#9
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#11
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+44],R0
    MOV R0,[A3+20]
    JZ R0,cepl_terminal_eq_zero_true_45
    JMP cepl_terminal_if_end_44
cepl_terminal_eq_zero_true_45:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_44:
    MOV R0,[A3+24]
    JZ R0,cepl_terminal_eq_zero_true_47
    JMP cepl_terminal_if_end_46
cepl_terminal_eq_zero_true_47:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_46:
    MOV R0,#3
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_48
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_48:
    MOV R0,[A3+28]
    JZ R0,cepl_terminal_eq_zero_true_51
    JMP cepl_terminal_if_else_49
cepl_terminal_eq_zero_true_51:
    MOV R0,[A3+32]
    JZ R0,cepl_terminal_if_end_52
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_52:
    MOV R0,[A3+36]
    JZ R0,cepl_terminal_if_end_53
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_53:
    JMP cepl_terminal_if_end_50
cepl_terminal_if_else_49:
    MOV R0,[A3+32]
    JZ R0,cepl_terminal_eq_zero_true_55
    JMP cepl_terminal_if_end_54
cepl_terminal_eq_zero_true_55:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_54:
    MOV R0,[A3+36]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_56
    MOV R0,[A3+32]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_57
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_57:
    MOV R0,[A3+36]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_58
    MOV R0,[A3+36]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_59
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_59:
cepl_terminal_if_end_58:
cepl_terminal_if_end_56:
cepl_terminal_if_end_50:
    MOV R0,#34
    MOV R1,[A3+44]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_60
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_60:
    MOV R0,[A3+44]
    MOV [A3+48],R0
    MOV A0,A3
    ADD A0,#48
    MOV R0,[A0]
    MOV R1,R0
    MOV R0,#0
    ADD R0,R1
    ADD R1,R1
    ADD R0,R1
    ADD R1,R1
    ADD R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#48
    MOV R0,[A0]
    ADD R0,#12
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV R1,[A3+48]
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_61
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_61:
    MOV R0,[A3+44]
    JZ R0,cepl_terminal_eq_zero_true_63
    JMP cepl_terminal_if_end_62
cepl_terminal_eq_zero_true_63:
    MOV R0,[A3+40]
    JZ R0,cepl_terminal_if_end_64
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_64:
    MOV R0,#1
    MOV [A3+84],R0
cepl_terminal_if_end_62:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#12
    MOV [A1],A0
cepl_terminal_while_begin_65:
    MOV R0,[A3+52]
    MOV R1,[A3+44]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_66
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+60],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+68],R0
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
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+80],R0
    MOV R0,[A3+60]
    JZ R0,cepl_terminal_eq_zero_true_68
    JMP cepl_terminal_if_end_67
cepl_terminal_eq_zero_true_68:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_67:
    MOV R0,[A3+68]
    JZ R0,cepl_terminal_eq_zero_true_70
    JMP cepl_terminal_if_end_69
cepl_terminal_eq_zero_true_70:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_69:
    MOV R0,[A3+72]
    JZ R0,cepl_terminal_eq_zero_true_72
    JMP cepl_terminal_if_end_71
cepl_terminal_eq_zero_true_72:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_71:
    MOV R0,[A3+76]
    JZ R0,cepl_terminal_eq_zero_true_74
    JMP cepl_terminal_if_end_73
cepl_terminal_eq_zero_true_74:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_73:
    MOV R0,#256
    MOV R1,[A3+76]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_75
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_75:
    MOV R0,#1
    MOV R1,[A3+80]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_76
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_76:
    MOV R0,[A3+80]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_78
    JMP cepl_terminal_if_end_77
cepl_terminal_eq_true_78:
    MOV R0,#8
    MOV R1,[A3+68]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_79
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_79:
cepl_terminal_if_end_77:
    MOV R0,[A3+60]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_81
    JMP cepl_terminal_if_end_80
cepl_terminal_eq_true_81:
    MOV R0,[A3+68]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_82
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_82:
    MOV R0,[A3+72]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_83
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_83:
    MOV R0,[A3+76]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_84
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_84:
    MOV R0,[A3+80]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_85
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_85:
cepl_terminal_if_end_80:
    LEA A0,cepl_terminal_array_rx
    ADD A0,#12
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R2,#0
cepl_terminal_count_begin_86:
    MOV R0,R2
    MOV R1,[A3+52]
    LT R0,R1
    JZ R0,cepl_terminal_count_end_87
    MOV [A3+56],R2
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+64],R0
    MOV R0,[A3+60]
    MOV R1,[A3+64]
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_89
    JMP cepl_terminal_if_end_88
cepl_terminal_eq_true_89:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_88:
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#7
    MOV [A1],A0
    MOV R2,[A3+56]
    ADD R2,#1
    JMP cepl_terminal_count_begin_86
cepl_terminal_count_end_87:
    MOV [A3+56],R2
    MOV R0,[A3+60]
    MOV R1,[A3+40]
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_91
    JMP cepl_terminal_if_end_90
cepl_terminal_eq_true_91:
    MOV R0,#1
    MOV [A3+84],R0
cepl_terminal_if_end_90:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#7
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#52
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_65
cepl_terminal_while_end_66:
    MOV R0,[A3+84]
    JZ R0,cepl_terminal_eq_zero_true_93
    JMP cepl_terminal_if_end_92
cepl_terminal_eq_zero_true_93:
    MOV R0,#257
    JMP cepl_terminal_fn_query_return_4
cepl_terminal_if_end_92:
    MOV R0,#0
    MOV [A3+52],R0
cepl_terminal_while_begin_94:
    MOV R0,[A3+52]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_95
    LEA A0,cepl_terminal_array_rx
    MOV R1,[A3+52]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+88],R0
    LEA A0,cepl_terminal_array_caps
    MOV R1,[A3+52]
    ADD A0,R1
    MOV R0,[A3+88]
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
    ADD A0,#52
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_94
cepl_terminal_while_end_95:
    MOV R0,[A3+20]
    LEA A1,cepl_terminal_data_cap_cols
    MOV [A1],R0
    MOV R0,[A3+24]
    LEA A1,cepl_terminal_data_cap_rows
    MOV [A1],R0
    MOV R0,[A3+28]
    LEA A1,cepl_terminal_data_cap_model
    MOV [A1],R0
    MOV R0,[A3+32]
    LEA A1,cepl_terminal_data_cap_colors
    MOV [A1],R0
    MOV R0,[A3+36]
    LEA A1,cepl_terminal_data_cap_palette
    MOV [A1],R0
    MOV R0,[A3+40]
    LEA A1,cepl_terminal_data_cap_active
    MOV [A1],R0
    MOV R0,[A3+44]
    LEA A1,cepl_terminal_data_cap_count
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_terminal_data_ready
    MOV [A1],R0
    MOV R0,#0
cepl_terminal_fn_query_return_4:
    MOV A2,[A3]
    ADD A3,#92
    RET A2
cepl_terminal_fn_find:
    ADD A3,#-20
    MOV [A3],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#12
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_terminal_array_caps
    ADD A0,#12
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_terminal_while_begin_96:
    MOV R0,[A3+8]
    LEA A1,cepl_terminal_data_cap_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_97
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,[A3]
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_99
    JMP cepl_terminal_if_end_98
cepl_terminal_eq_true_99:
    MOV R0,[A3+12]
    JMP cepl_terminal_fn_find_return_5
cepl_terminal_if_end_98:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#7
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#7
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_96
cepl_terminal_while_end_97:
    MOV R0,#65535
cepl_terminal_fn_find_return_5:
    ADD A3,#20
    RET A2
cepl_terminal_fn_describe:
    ADD A3,#-32
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV [A3+12],R1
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
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_101
    JMP cepl_terminal_if_end_100
cepl_terminal_eq_zero_true_101:
    MOV R0,#258
    JMP cepl_terminal_fn_describe_return_6
cepl_terminal_if_end_100:
    MOV R0,[A3+4]
    LEA A1,cepl_terminal_data_cap_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_102
    JMP cepl_terminal_if_end_103
cepl_terminal_if_else_102:
    MOV R0,#261
    JMP cepl_terminal_fn_describe_return_6
cepl_terminal_if_end_103:
    MOV R0,[A3+12]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_terminal_if_end_104
    MOV R0,#260
    JMP cepl_terminal_fn_describe_return_6
cepl_terminal_if_end_104:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_terminal_u32_eq_zero_106
    MOV R0,#0
    JMP cepl_terminal_u32_eq_done_107
cepl_terminal_u32_eq_zero_106:
    MOV R0,#1
cepl_terminal_u32_eq_done_107:
    JZ R0,cepl_terminal_if_end_105
    MOV R0,#262
    JMP cepl_terminal_fn_describe_return_6
cepl_terminal_if_end_105:
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,R0
    MOV R0,#0
    ADD R0,R1
    ADD R1,R1
    ADD R0,R1
    ADD R1,R1
    ADD R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#12
    MOV [A0],R0
    LEA A0,cepl_terminal_array_caps
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R1,[A3+20]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_terminal_addr_u16_low_108
    ADD A0,R1
    JMP cepl_terminal_addr_u16_done_109
cepl_terminal_addr_u16_low_108:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_terminal_addr_u16_done_109:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#8
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV R0,#0
cepl_terminal_fn_describe_return_6:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_terminal_fn_columns:
    LEA A0,cepl_terminal_data_cap_cols
    MOV R0,[A0]
cepl_terminal_fn_columns_return_7:
    RET A2
cepl_terminal_fn_rows:
    LEA A0,cepl_terminal_data_cap_rows
    MOV R0,[A0]
cepl_terminal_fn_rows_return_8:
    RET A2
cepl_terminal_fn_colormodel:
    LEA A0,cepl_terminal_data_cap_model
    MOV R0,[A0]
cepl_terminal_fn_colormodel_return_9:
    RET A2
cepl_terminal_fn_colorcount:
    LEA A0,cepl_terminal_data_cap_colors
    MOV R0,[A0]
cepl_terminal_fn_colorcount_return_10:
    RET A2
cepl_terminal_fn_palette:
    LEA A0,cepl_terminal_data_cap_palette
    MOV R0,[A0]
cepl_terminal_fn_palette_return_11:
    RET A2
cepl_terminal_fn_active:
    LEA A0,cepl_terminal_data_cap_active
    MOV R0,[A0]
cepl_terminal_fn_active_return_12:
    RET A2
cepl_terminal_fn_charsets:
    LEA A0,cepl_terminal_data_cap_count
    MOV R0,[A0]
cepl_terminal_fn_charsets_return_13:
    RET A2
cepl_terminal_fn_clear:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_111
    JMP cepl_terminal_if_end_110
cepl_terminal_eq_zero_true_111:
    MOV R0,#258
    JMP cepl_terminal_fn_clear_return_14
cepl_terminal_if_end_110:
    MOV R0,#3
    MOV R1,#8
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_112
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_113
cepl_terminal_endpoint_bounded_112:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_114
    JMP A1
cepl_terminal_abi_after_114:
cepl_terminal_endpoint_done_113:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_terminal_fn_clear_return_14:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_terminal_fn_clearline:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_116
    JMP cepl_terminal_if_end_115
cepl_terminal_eq_zero_true_116:
    MOV R0,#258
    JMP cepl_terminal_fn_clearline_return_15
cepl_terminal_if_end_115:
    MOV R0,#3
    MOV R1,#9
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_117
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_118
cepl_terminal_endpoint_bounded_117:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_119
    JMP A1
cepl_terminal_abi_after_119:
cepl_terminal_endpoint_done_118:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_terminal_fn_clearline_return_15:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_terminal_fn_cursor:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_121
    JMP cepl_terminal_if_end_120
cepl_terminal_eq_zero_true_121:
    MOV R0,#258
    JMP cepl_terminal_fn_cursor_return_16
cepl_terminal_if_end_120:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#2
    MOV R1,[A3+8]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#2
    MOV R2,#4
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_122
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_123
cepl_terminal_endpoint_bounded_122:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_124
    JMP A1
cepl_terminal_abi_after_124:
cepl_terminal_endpoint_done_123:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_terminal_fn_cursor_return_16:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_up:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_126
    JMP cepl_terminal_if_end_125
cepl_terminal_eq_zero_true_126:
    MOV R0,#258
    JMP cepl_terminal_fn_up_return_17
cepl_terminal_if_end_125:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#3
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_127
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_128
cepl_terminal_endpoint_bounded_127:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_129
    JMP A1
cepl_terminal_abi_after_129:
cepl_terminal_endpoint_done_128:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_up_return_17:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_down:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_131
    JMP cepl_terminal_if_end_130
cepl_terminal_eq_zero_true_131:
    MOV R0,#258
    JMP cepl_terminal_fn_down_return_18
cepl_terminal_if_end_130:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#4
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_132
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_133
cepl_terminal_endpoint_bounded_132:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_134
    JMP A1
cepl_terminal_abi_after_134:
cepl_terminal_endpoint_done_133:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_down_return_18:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_left:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_136
    JMP cepl_terminal_if_end_135
cepl_terminal_eq_zero_true_136:
    MOV R0,#258
    JMP cepl_terminal_fn_left_return_19
cepl_terminal_if_end_135:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#5
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_137
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_138
cepl_terminal_endpoint_bounded_137:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_139
    JMP A1
cepl_terminal_abi_after_139:
cepl_terminal_endpoint_done_138:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_left_return_19:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_right:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_141
    JMP cepl_terminal_if_end_140
cepl_terminal_eq_zero_true_141:
    MOV R0,#258
    JMP cepl_terminal_fn_right_return_20
cepl_terminal_if_end_140:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#6
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_142
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_143
cepl_terminal_endpoint_bounded_142:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_144
    JMP A1
cepl_terminal_abi_after_144:
cepl_terminal_endpoint_done_143:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_right_return_20:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_visible:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_146
    JMP cepl_terminal_if_end_145
cepl_terminal_eq_zero_true_146:
    MOV R0,#258
    JMP cepl_terminal_fn_visible_return_21
cepl_terminal_if_end_145:
    MOV R0,#1
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_147
    MOV R0,#259
    JMP cepl_terminal_fn_visible_return_21
cepl_terminal_if_end_147:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack8
    MOV R0,#3
    MOV R1,#7
    MOV R2,#1
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_148
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_149
cepl_terminal_endpoint_bounded_148:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_150
    JMP A1
cepl_terminal_abi_after_150:
cepl_terminal_endpoint_done_149:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_visible_return_21:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_colors:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_152
    JMP cepl_terminal_if_end_151
cepl_terminal_eq_zero_true_152:
    MOV R0,#258
    JMP cepl_terminal_fn_colors_return_22
cepl_terminal_if_end_151:
    LEA A0,cepl_terminal_data_cap_model
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_154
    JMP cepl_terminal_if_end_153
cepl_terminal_eq_zero_true_154:
    MOV R0,#261
    JMP cepl_terminal_fn_colors_return_22
cepl_terminal_if_end_153:
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_155
    MOV R0,[A3+4]
    LEA A1,cepl_terminal_data_cap_colors
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_156
    JMP cepl_terminal_if_end_157
cepl_terminal_if_else_156:
    MOV R0,#256
    JMP cepl_terminal_fn_colors_return_22
cepl_terminal_if_end_157:
cepl_terminal_if_end_155:
    MOV R0,[A3+8]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_158
    MOV R0,[A3+8]
    LEA A1,cepl_terminal_data_cap_colors
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_159
    JMP cepl_terminal_if_end_160
cepl_terminal_if_else_159:
    MOV R0,#256
    JMP cepl_terminal_fn_colors_return_22
cepl_terminal_if_end_160:
cepl_terminal_if_end_158:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#2
    MOV R1,[A3+8]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#12
    MOV R2,#4
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_161
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_162
cepl_terminal_endpoint_bounded_161:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_163
    JMP A1
cepl_terminal_abi_after_163:
cepl_terminal_endpoint_done_162:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_terminal_fn_colors_return_22:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_charset:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_165
    JMP cepl_terminal_if_end_164
cepl_terminal_eq_zero_true_165:
    MOV R0,#258
    JMP cepl_terminal_fn_charset_return_23
cepl_terminal_if_end_164:
    MOV R0,[A3+4]
    CALL A2,cepl_terminal_fn_find
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_167
    JMP cepl_terminal_if_end_166
cepl_terminal_eq_true_167:
    MOV R0,#261
    JMP cepl_terminal_fn_charset_return_23
cepl_terminal_if_end_166:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#13
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_168
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_169
cepl_terminal_endpoint_bounded_168:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_170
    JMP A1
cepl_terminal_abi_after_170:
cepl_terminal_endpoint_done_169:
    MOV [A3+8],R2
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_eq_zero_true_172
    JMP cepl_terminal_if_end_171
cepl_terminal_eq_zero_true_172:
    MOV R0,[A3+4]
    LEA A1,cepl_terminal_data_cap_active
    MOV [A1],R0
cepl_terminal_if_end_171:
    MOV R0,[A3+8]
cepl_terminal_fn_charset_return_23:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_check_utf8:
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
cepl_terminal_while_begin_173:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_174
    LEA A0,cepl_terminal_array_tx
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
    JZ R0,cepl_terminal_if_else_175
    MOV R0,[A3+8]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_terminal_if_end_177
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_178
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_24
cepl_terminal_if_end_178:
cepl_terminal_if_end_177:
    MOV R0,[A3+8]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_180
    JMP cepl_terminal_if_end_179
cepl_terminal_eq_true_180:
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_24
cepl_terminal_if_end_179:
    JMP cepl_terminal_if_end_176
cepl_terminal_if_else_175:
    MOV R0,#128
    MOV [A3+20],R0
    MOV R0,#191
    MOV [A3+24],R0
    MOV R0,[A3+8]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_terminal_if_end_181
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_24
cepl_terminal_if_end_181:
    MOV R0,[A3+8]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_terminal_if_else_182
    MOV R0,#1
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_185
    JMP cepl_terminal_if_end_184
cepl_terminal_eq_true_185:
    MOV R0,#160
    MOV [A3+20],R0
cepl_terminal_if_end_184:
    JMP cepl_terminal_if_end_183
cepl_terminal_if_else_182:
    MOV R0,[A3+8]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_terminal_if_else_186
    MOV R0,#2
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_189
    JMP cepl_terminal_if_end_188
cepl_terminal_eq_true_189:
    MOV R0,#160
    MOV [A3+20],R0
cepl_terminal_if_end_188:
    MOV R0,[A3+8]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_191
    JMP cepl_terminal_if_end_190
cepl_terminal_eq_true_191:
    MOV R0,#159
    MOV [A3+24],R0
cepl_terminal_if_end_190:
    JMP cepl_terminal_if_end_187
cepl_terminal_if_else_186:
    MOV R0,#244
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_192
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_24
cepl_terminal_if_end_192:
    MOV R0,#3
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_194
    JMP cepl_terminal_if_end_193
cepl_terminal_eq_true_194:
    MOV R0,#144
    MOV [A3+20],R0
cepl_terminal_if_end_193:
    MOV R0,[A3+8]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_196
    JMP cepl_terminal_if_end_195
cepl_terminal_eq_true_196:
    MOV R0,#143
    MOV [A3+24],R0
cepl_terminal_if_end_195:
cepl_terminal_if_end_187:
cepl_terminal_if_end_183:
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
    JZ R0,cepl_terminal_if_end_197
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_24
cepl_terminal_if_end_197:
    MOV R0,#0
    MOV [A3+28],R0
cepl_terminal_while_begin_198:
    MOV R0,[A3+28]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_199
    LEA A0,cepl_terminal_array_tx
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
    JZ R0,cepl_terminal_if_end_200
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_24
cepl_terminal_if_end_200:
    MOV R0,[A3+24]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_201
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_24
cepl_terminal_if_end_201:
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
    JMP cepl_terminal_while_begin_198
cepl_terminal_while_end_199:
cepl_terminal_if_end_176:
    JMP cepl_terminal_while_begin_173
cepl_terminal_while_end_174:
    MOV R0,#0
cepl_terminal_fn_check_utf8_return_24:
    ADD A3,#36
    RET A2
cepl_terminal_fn_utf8:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_203
    JMP cepl_terminal_if_end_202
cepl_terminal_eq_zero_true_203:
    MOV R0,#258
    JMP cepl_terminal_fn_utf8_return_25
cepl_terminal_if_end_202:
    MOV R0,#255
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_204
    MOV R0,#260
    JMP cepl_terminal_fn_utf8_return_25
cepl_terminal_if_end_204:
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_205
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_terminal_u32_eq_zero_207
    MOV R0,#0
    JMP cepl_terminal_u32_eq_done_208
cepl_terminal_u32_eq_zero_207:
    MOV R0,#1
cepl_terminal_u32_eq_done_208:
    JZ R0,cepl_terminal_if_end_206
    MOV R0,#262
    JMP cepl_terminal_fn_utf8_return_25
cepl_terminal_if_end_206:
cepl_terminal_if_end_205:
    MOV R0,#0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_terminal_fn_copy_tx
    MOV R0,[A3+8]
    CALL A2,cepl_terminal_fn_check_utf8
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_terminal_if_end_209
    MOV R0,[A3+12]
    JMP cepl_terminal_fn_utf8_return_25
cepl_terminal_if_end_209:
    MOV R0,#3
    MOV R1,#1
    MOV R2,[A3+8]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_210
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_211
cepl_terminal_endpoint_bounded_210:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_212
    JMP A1
cepl_terminal_abi_after_212:
cepl_terminal_endpoint_done_211:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_terminal_fn_utf8_return_25:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_write_text:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_214
    JMP cepl_terminal_if_end_213
cepl_terminal_eq_zero_true_214:
    MOV R0,#258
    JMP cepl_terminal_fn_write_text_return_26
cepl_terminal_if_end_213:
    LEA A0,cepl_terminal_array_textbuf
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#256
    JZ R3,cepl_terminal_text_copy_trunc_218
cepl_terminal_text_copy_215:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_terminal_text_copy_last_216
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_terminal_text_copy_fit_217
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
    JMP cepl_terminal_text_copy_215
cepl_terminal_text_copy_last_216:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_terminal_text_copy_fit_217
    JMP cepl_terminal_text_copy_trunc_218
cepl_terminal_text_copy_fit_217:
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
    JMP cepl_terminal_text_copy_done_219
cepl_terminal_text_copy_trunc_218:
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
cepl_terminal_text_copy_done_219:
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_220
    MOV R0,#260
    JMP cepl_terminal_fn_write_text_return_26
cepl_terminal_if_end_220:
    LEA A0,cepl_terminal_array_textbuf
    MOV R0,#0
cepl_terminal_text_len_221:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_terminal_text_len_done_222
    ADD R0,#1
    ADD A0,#1
    JMP cepl_terminal_text_len_221
cepl_terminal_text_len_done_222:
    MOV [A3+12],R0
    MOV R0,[A3+12]
    LEA A0,cepl_terminal_array_textbuf
    CALL A2,cepl_terminal_fn_utf8
    MOV [A3+8],R0
    MOV R0,[A3+8]
cepl_terminal_fn_write_text_return_26:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_native:
    ADD A3,#-36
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_224
    JMP cepl_terminal_if_end_223
cepl_terminal_eq_zero_true_224:
    MOV R0,#258
    JMP cepl_terminal_fn_native_return_27
cepl_terminal_if_end_223:
    LEA A0,cepl_terminal_data_cap_active
    MOV R0,[A0]
    CALL A2,cepl_terminal_fn_find
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_226
    JMP cepl_terminal_if_end_225
cepl_terminal_eq_true_226:
    MOV R0,#261
    JMP cepl_terminal_fn_native_return_27
cepl_terminal_if_end_225:
    MOV R0,#255
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_227
    MOV R0,#260
    JMP cepl_terminal_fn_native_return_27
cepl_terminal_if_end_227:
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_228
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_terminal_u32_eq_zero_230
    MOV R0,#0
    JMP cepl_terminal_u32_eq_done_231
cepl_terminal_u32_eq_zero_230:
    MOV R0,#1
cepl_terminal_u32_eq_done_231:
    JZ R0,cepl_terminal_if_end_229
    MOV R0,#262
    JMP cepl_terminal_fn_native_return_27
cepl_terminal_if_end_229:
cepl_terminal_if_end_228:
    LEA A0,cepl_terminal_array_caps
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_terminal_addr_u16_low_232
    ADD A0,R1
    JMP cepl_terminal_addr_u16_done_233
cepl_terminal_addr_u16_low_232:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_terminal_addr_u16_done_233:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV R0,#0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_terminal_fn_copy_tx
cepl_terminal_while_begin_234:
    MOV R0,[A3+28]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_235
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+28]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV R0,[A3+32]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_236
    JMP cepl_terminal_if_end_237
cepl_terminal_if_else_236:
    MOV R0,#264
    JMP cepl_terminal_fn_native_return_27
cepl_terminal_if_end_237:
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_234
cepl_terminal_while_end_235:
    MOV R0,#3
    MOV R1,#14
    MOV R2,[A3+8]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_238
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_239
cepl_terminal_endpoint_bounded_238:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_240
    JMP A1
cepl_terminal_abi_after_240:
cepl_terminal_endpoint_done_239:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_terminal_fn_native_return_27:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_terminal_fn_glyphs:
    ADD A3,#-76
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV A2,A3
    ADD A2,#16
    MOV [A2],A0
    MOV [A3+20],R3
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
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
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_242
    JMP cepl_terminal_if_end_241
cepl_terminal_eq_zero_true_242:
    MOV R0,#258
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_241:
    MOV R0,[A3+4]
    CALL A2,cepl_terminal_fn_find
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_244
    JMP cepl_terminal_if_end_243
cepl_terminal_eq_true_244:
    MOV R0,#261
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_243:
    LEA A0,cepl_terminal_array_caps
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R1,[A3+28]
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_terminal_addr_u16_low_245
    ADD A0,R1
    JMP cepl_terminal_addr_u16_done_246
cepl_terminal_addr_u16_low_245:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_terminal_addr_u16_done_246:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+40],R0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+48],R0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+44],R0
    MOV R0,[A3+44]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_247
    MOV R0,#261
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_247:
    MOV R0,[A3+12]
    JZ R0,cepl_terminal_eq_zero_true_249
    JMP cepl_terminal_if_end_248
cepl_terminal_eq_zero_true_249:
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_248:
    MOV R0,#255
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_250
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_250:
    MOV R0,[A3+8]
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_251
    JMP cepl_terminal_if_end_252
cepl_terminal_if_else_251:
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_252:
    MOV R0,[A3+48]
    MOV [A3+56],R0
    MOV A0,A3
    ADD A0,#56
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+56]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_253
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_253:
    MOV R0,[A3+12]
    MOV [A3+52],R0
    MOV R0,[A3+52]
    MOV R1,[A3+40]
    MOV A1,#ABI_MUL
    LEA A2,cepl_terminal_abi_after_254
    JMP A1
cepl_terminal_abi_after_254:
    MOV [A3+52],R0
    MOV R0,#251
    MOV R1,[A3+52]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_255
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_255:
    MOV R0,[A3+20]
    MOV R1,[A3+52]
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_256
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_256:
    MOV R0,[A3+16]
    MOV R1,[A3+18]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_terminal_u32_eq_zero_258
    MOV R0,#0
    JMP cepl_terminal_u32_eq_done_259
cepl_terminal_u32_eq_zero_258:
    MOV R0,#1
cepl_terminal_u32_eq_done_259:
    JZ R0,cepl_terminal_if_end_257
    MOV R0,#262
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_257:
    MOV R0,#255
    MOV [A3+60],R0
cepl_terminal_while_begin_260:
    MOV R0,[A3+64]
    MOV R1,[A3+36]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_261
    MOV A0,A3
    ADD A0,#60
    MOV R0,[A0]
    SHR R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#64
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_260
cepl_terminal_while_end_261:
    MOV R0,#0
    MOV [A3+64],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
cepl_terminal_while_begin_262:
    MOV R0,[A3+64]
    MOV R1,[A3+52]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_263
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+68],R0
    MOV R0,[A3+68]
    MOV [A3+72],R0
    MOV A0,A3
    ADD A0,#72
    MOV R0,[A0]
    MOV R1,[A3+60]
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+72]
    JZ R0,cepl_terminal_if_end_264
    MOV R0,#265
    JMP cepl_terminal_fn_glyphs_return_28
cepl_terminal_if_end_264:
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#64
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_262
cepl_terminal_while_end_263:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#2
    MOV R1,[A3+8]
    CALL A2,cepl_terminal_fn_pack8
    MOV R0,#3
    MOV R1,[A3+12]
    CALL A2,cepl_terminal_fn_pack8
    MOV R0,#4
    MOV R1,[A3+20]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_terminal_fn_copy_tx
    MOV A0,A3
    ADD A0,#52
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    MOV R0,#3
    MOV R1,#15
    MOV R2,[A3+52]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_265
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_266
cepl_terminal_endpoint_bounded_265:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_267
    JMP A1
cepl_terminal_abi_after_267:
cepl_terminal_endpoint_done_266:
    MOV [A3+24],R2
    MOV R0,[A3+24]
cepl_terminal_fn_glyphs_return_28:
    MOV A2,[A3]
    ADD A3,#76
    RET A2
; ---- language scalar data ----
cepl_terminal_data_ready: .word 0
cepl_terminal_data_cap_cols: .word 0
cepl_terminal_data_cap_rows: .word 0
cepl_terminal_data_cap_model: .word 0
cepl_terminal_data_cap_colors: .word 0
cepl_terminal_data_cap_palette: .word 0
cepl_terminal_data_cap_active: .word 0
cepl_terminal_data_cap_count: .word 0
; ---- language arrays ----
cepl_terminal_array_tx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_terminal_array_rx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_terminal_array_caps: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_terminal_array_textbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
