cepl_picker_fn_waitfile:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    LEA A1,cepl_picker_data_ok
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_picker_data_active
    MOV [A1],R0
cepl_picker_while_begin_10:
    LEA A0,cepl_picker_data_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_12
    JMP cepl_picker_while_end_11
cepl_picker_eq_true_12:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_picker_event_bounded_13
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_picker_event_done_14
cepl_picker_event_bounded_13:
    LEA A0,cepl_picker_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_picker_abi_after_15
    JMP A1
cepl_picker_abi_after_15:
cepl_picker_event_done_14:
    LEA A1,cepl_picker_data_ep
    MOV [A1],R0
    LEA A1,cepl_picker_data_op
    MOV [A1],R1
    LEA A1,cepl_picker_data_len
    MOV [A1],R3
    LEA A1,cepl_picker_data_io
    MOV [A1],R2
    LEA A0,cepl_picker_data_io
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_16
    LEA A0,cepl_picker_str_0
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_17
    JMP A1
cepl_picker_abi_after_17:
    JMP cepl_picker_fn_waitfile_return_0
cepl_picker_if_end_16:
    LEA A0,cepl_picker_data_ep
    MOV R0,[A0]
    LEA A0,cepl_picker_data_op
    MOV R1,[A0]
    LEA A0,cepl_picker_data_len
    MOV R2,[A0]
    LEA A0,cepl_picker_array_events
    FILE ACCEPT A0 R0 R1 R2
    LEA A1,cepl_picker_data_accepted
    MOV [A1],R0
    LEA A0,cepl_picker_data_accepted
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_19
    JMP cepl_picker_if_end_18
cepl_picker_eq_true_19:
    LEA A0,cepl_picker_str_1
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_20
    JMP A1
cepl_picker_abi_after_20:
    JMP cepl_picker_fn_waitfile_return_0
cepl_picker_if_end_18:
    LEA A0,cepl_picker_data_accepted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_22
    JMP cepl_picker_if_end_21
cepl_picker_eq_true_22:
    MOV R0,#0
    LEA A1,cepl_picker_data_active
    MOV [A1],R0
cepl_picker_if_end_21:
    LEA A0,cepl_picker_data_ep
    MOV R0,[A0]
    JZ R0,cepl_picker_eq_zero_true_24
    JMP cepl_picker_if_end_23
cepl_picker_eq_zero_true_24:
    LEA A0,cepl_picker_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_26
    JMP cepl_picker_if_end_25
cepl_picker_eq_true_26:
    LEA A0,cepl_picker_str_2
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_27
    JMP A1
cepl_picker_abi_after_27:
    JMP cepl_picker_fn_waitfile_return_0
cepl_picker_if_end_25:
cepl_picker_if_end_23:
    JMP cepl_picker_while_begin_10
cepl_picker_while_end_11:
    FILE STATUS
    LEA A1,cepl_picker_data_st
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_picker_data_ok
    MOV [A1],R0
cepl_picker_fn_waitfile_return_0:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_picker_fn_build_label:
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
cepl_picker_while_begin_28:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_picker_while_end_29
    MOV R0,[A3+8]
    MOV R1,#64
    LT R0,R1
    JZ R0,cepl_picker_if_else_30
    LEA A0,cepl_picker_array_rbuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+44],R0
    MOV R0,[A3+44]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_34
    JMP cepl_picker_if_else_32
cepl_picker_eq_true_34:
    MOV R0,[A3]
    MOV [A3+4],R0
    JMP cepl_picker_if_end_33
cepl_picker_if_else_32:
    MOV R0,[A3+44]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_37
    JMP cepl_picker_if_else_35
cepl_picker_eq_true_37:
    MOV R0,[A3]
    MOV [A3+4],R0
    JMP cepl_picker_if_end_36
cepl_picker_if_else_35:
    MOV R0,[A3+44]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_picker_if_else_38
    MOV R0,[A3+44]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_picker_if_end_40
    MOV R0,#63
    MOV [A3+44],R0
cepl_picker_if_end_40:
    MOV R0,[A3+44]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_42
    JMP cepl_picker_if_end_41
cepl_picker_eq_true_42:
    MOV R0,#63
    MOV [A3+44],R0
cepl_picker_if_end_41:
    LEA A0,cepl_picker_array_browse_label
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
    JMP cepl_picker_if_end_39
cepl_picker_if_else_38:
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,[A3+44]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_picker_if_else_43
    MOV R0,#1
    MOV [A3+32],R0
    JMP cepl_picker_if_end_44
cepl_picker_if_else_43:
    MOV R0,[A3+44]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_picker_if_else_45
    MOV R0,#1
    MOV [A3+12],R0
    JMP cepl_picker_if_end_46
cepl_picker_if_else_45:
    MOV R0,[A3+44]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_picker_if_else_47
    MOV R0,#2
    MOV [A3+12],R0
    JMP cepl_picker_if_end_48
cepl_picker_if_else_47:
    MOV R0,[A3+44]
    MOV R1,#245
    LT R0,R1
    JZ R0,cepl_picker_if_else_49
    MOV R0,#3
    MOV [A3+12],R0
    JMP cepl_picker_if_end_50
cepl_picker_if_else_49:
    MOV R0,#1
    MOV [A3+32],R0
cepl_picker_if_end_50:
cepl_picker_if_end_48:
cepl_picker_if_end_46:
cepl_picker_if_end_44:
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
    JZ R0,cepl_picker_if_end_51
    MOV R0,#1
    MOV [A3+32],R0
cepl_picker_if_end_51:
    MOV R0,[A3+8]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,#64
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_picker_if_end_52
    MOV R0,#1
    MOV [A3+32],R0
cepl_picker_if_end_52:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV R0,[A3+44]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_54
    JMP cepl_picker_if_end_53
cepl_picker_eq_true_54:
    MOV R0,#160
    MOV [A3+36],R0
cepl_picker_if_end_53:
    MOV R0,[A3+44]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_56
    JMP cepl_picker_if_end_55
cepl_picker_eq_true_56:
    MOV R0,#159
    MOV [A3+40],R0
cepl_picker_if_end_55:
    MOV R0,[A3+44]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_58
    JMP cepl_picker_if_end_57
cepl_picker_eq_true_58:
    MOV R0,#144
    MOV [A3+36],R0
cepl_picker_if_end_57:
    MOV R0,[A3+44]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_60
    JMP cepl_picker_if_end_59
cepl_picker_eq_true_60:
    MOV R0,#143
    MOV [A3+40],R0
cepl_picker_if_end_59:
    MOV R0,[A3+32]
    JZ R0,cepl_picker_eq_zero_true_62
    JMP cepl_picker_if_end_61
cepl_picker_eq_zero_true_62:
    MOV R0,#0
    MOV [A3+28],R0
cepl_picker_while_begin_63:
    MOV R0,[A3+28]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_picker_while_end_64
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
    LEA A0,cepl_picker_array_rbuf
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
    JZ R0,cepl_picker_if_end_65
    MOV R0,#1
    MOV [A3+32],R0
cepl_picker_if_end_65:
    MOV R0,[A3+40]
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_picker_if_end_66
    MOV R0,#1
    MOV [A3+32],R0
cepl_picker_if_end_66:
    MOV R0,#128
    MOV [A3+36],R0
    MOV R0,#191
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_picker_while_begin_63
cepl_picker_while_end_64:
cepl_picker_if_end_61:
    MOV R0,[A3+32]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_69
    JMP cepl_picker_if_else_67
cepl_picker_eq_true_69:
    LEA A0,cepl_picker_array_browse_label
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
    JMP cepl_picker_if_end_68
cepl_picker_if_else_67:
    MOV R0,#0
    MOV [A3+28],R0
cepl_picker_while_begin_70:
    MOV R0,[A3+28]
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_picker_while_end_71
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+28]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_picker_array_rbuf
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    LEA A0,cepl_picker_array_browse_label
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
    JMP cepl_picker_while_begin_70
cepl_picker_while_end_71:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
cepl_picker_if_end_68:
cepl_picker_if_end_39:
cepl_picker_if_end_36:
cepl_picker_if_end_33:
    JMP cepl_picker_if_end_31
cepl_picker_if_else_30:
    MOV R0,[A3]
    MOV [A3+4],R0
cepl_picker_if_end_31:
    JMP cepl_picker_while_begin_28
cepl_picker_while_end_29:
    LEA A0,cepl_picker_array_browse_label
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
cepl_picker_fn_build_label_return_1:
    ADD A3,#52
    RET A2
cepl_picker_fn_print_name:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE NAME_GET A0
    LEA A1,cepl_picker_data_resp
    MOV [A1],R0
    LEA A0,cepl_picker_data_resp
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_72
    LEA A0,cepl_picker_str_3
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_73
    JMP A1
cepl_picker_abi_after_73:
    JMP cepl_picker_fn_print_name_return_2
cepl_picker_if_end_72:
    CALL A2,cepl_picker_fn_waitfile
    LEA A0,cepl_picker_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_picker_if_end_74
    LEA A0,cepl_picker_str_4
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_75
    JMP A1
cepl_picker_abi_after_75:
    JMP cepl_picker_fn_print_name_return_2
cepl_picker_if_end_74:
    LEA A0,cepl_picker_data_st
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_76
    LEA A0,cepl_picker_data_st
    MOV R0,[A0]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_79
    JMP cepl_picker_if_else_77
cepl_picker_eq_true_79:
    MOV R0,#1
    LEA A1,cepl_picker_data_names_unsupported
    MOV [A1],R0
    LEA A0,cepl_picker_str_5
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_80
    JMP A1
cepl_picker_abi_after_80:
    JMP cepl_picker_if_end_78
cepl_picker_if_else_77:
    LEA A0,cepl_picker_data_st
    MOV R0,[A0]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_83
    JMP cepl_picker_if_else_81
cepl_picker_eq_true_83:
    LEA A0,cepl_picker_str_6
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_84
    JMP A1
cepl_picker_abi_after_84:
    JMP cepl_picker_if_end_82
cepl_picker_if_else_81:
    LEA A0,cepl_picker_str_7
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_85
    JMP A1
cepl_picker_abi_after_85:
cepl_picker_if_end_82:
cepl_picker_if_end_78:
    JMP cepl_picker_fn_print_name_return_2
cepl_picker_if_end_76:
    MOV R0,#161
    LEA A0,cepl_picker_array_rbuf
    FILE NAME_DATA A0 R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_87
    JMP cepl_picker_if_end_86
cepl_picker_eq_true_87:
    LEA A0,cepl_picker_str_8
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_88
    JMP A1
cepl_picker_abi_after_88:
    JMP cepl_picker_fn_print_name_return_2
cepl_picker_if_end_86:
    MOV R0,[A3+8]
    JZ R0,cepl_picker_eq_zero_true_90
    JMP cepl_picker_if_end_89
cepl_picker_eq_zero_true_90:
    LEA A0,cepl_picker_str_9
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_91
    JMP A1
cepl_picker_abi_after_91:
    JMP cepl_picker_fn_print_name_return_2
cepl_picker_if_end_89:
    MOV R0,[A3+8]
    CALL A2,cepl_picker_fn_build_label
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_picker_eq_zero_true_94
    JMP cepl_picker_if_else_92
cepl_picker_eq_zero_true_94:
    LEA A0,cepl_picker_str_9
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_95
    JMP A1
cepl_picker_abi_after_95:
    JMP cepl_picker_if_end_93
cepl_picker_if_else_92:
    LEA A0,cepl_picker_array_browse_label
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_96
    JMP A1
cepl_picker_abi_after_96:
cepl_picker_if_end_93:
cepl_picker_fn_print_name_return_2:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_picker_fn_fetch_page:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV R0,#0
    LEA A1,cepl_picker_data_page_ready
    MOV [A1],R0
    LEA A0,cepl_picker_array_browse_history
    LEA A1,cepl_picker_data_page
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_picker_data_page_after
    MOV [A0],A1
    LEA A1,cepl_picker_data_page_after
    MOV A0,[A1]
    FILE META_CURSOR A0
    LEA A1,cepl_picker_data_resp
    MOV [A1],R0
    LEA A0,cepl_picker_data_resp
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_97
    LEA A0,cepl_picker_str_10
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_98
    JMP A1
cepl_picker_abi_after_98:
    JMP cepl_picker_fn_fetch_page_return_3
cepl_picker_if_end_97:
    ADD A3,#-12
    MOV R3,#8
    MOV A2,A3
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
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
    FILE META_FIND R0 A0 A1
    ADD A3,#12
    LEA A1,cepl_picker_data_resp
    MOV [A1],R0
    LEA A0,cepl_picker_data_resp
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_99
    LEA A0,cepl_picker_str_11
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_100
    JMP A1
cepl_picker_abi_after_100:
    JMP cepl_picker_fn_fetch_page_return_3
cepl_picker_if_end_99:
    CALL A2,cepl_picker_fn_waitfile
    LEA A0,cepl_picker_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_picker_if_end_101
    JMP cepl_picker_fn_fetch_page_return_3
cepl_picker_if_end_101:
    LEA A0,cepl_picker_data_st
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_102
    LEA A0,cepl_picker_str_12
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_103
    JMP A1
cepl_picker_abi_after_103:
    MOV R1,#10
    LEA A0,cepl_picker_data_st
    MOV R0,[A0]
    MOV A1,#ABI_PRINT16
    LEA A2,cepl_picker_abi_after_104
    JMP A1
cepl_picker_abi_after_104:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_abi_after_105
    JMP A1
cepl_picker_abi_after_105:
    JMP cepl_picker_fn_fetch_page_return_3
cepl_picker_if_end_102:
    FILE META_COUNT
    LEA A1,cepl_picker_data_page_count
    MOV [A1],R0
    FILE META_NEXT
    LEA A1,cepl_picker_data_page_next
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_picker_data_page_index
    MOV [A1],R0
cepl_picker_while_begin_106:
    LEA A0,cepl_picker_data_page_index
    MOV R0,[A0]
    LEA A1,cepl_picker_data_page_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_picker_while_end_107
    LEA A0,cepl_picker_data_page_index
    MOV R0,[A0]
    FILE META_ID R0
    LEA A1,cepl_picker_data_entry_id
    MOV [A1],A0
    LEA A0,cepl_picker_array_browse_ids
    LEA A1,cepl_picker_data_page_index
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_picker_data_entry_id
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_picker_data_page_index
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_picker_while_begin_106
cepl_picker_while_end_107:
    MOV R0,#1
    LEA A1,cepl_picker_data_page_ready
    MOV [A1],R0
cepl_picker_fn_fetch_page_return_3:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_picker_fn_choose:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV A0,#0
    LEA A1,cepl_picker_data_selected_id
    MOV [A1],A0
    MOV R0,#2
    LEA A1,cepl_picker_data_select_status
    MOV [A1],R0
    FILE INFLIGHT
    LEA A1,cepl_picker_data_inflight
    MOV [A1],R0
    LEA A0,cepl_picker_data_inflight
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_108
    LEA A0,cepl_picker_str_13
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_109
    JMP A1
cepl_picker_abi_after_109:
    MOV R0,#3
    LEA A1,cepl_picker_data_select_status
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_picker_fn_choose_return_4
cepl_picker_if_end_108:
    MOV R0,#0
    LEA A1,cepl_picker_data_page
    MOV [A1],R0
    LEA A0,cepl_picker_array_browse_history
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,#0
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,#1
    LEA A1,cepl_picker_data_page_more
    MOV [A1],R0
cepl_picker_while_begin_110:
    LEA A0,cepl_picker_data_page_more
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_112
    JMP cepl_picker_while_end_111
cepl_picker_eq_true_112:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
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
    CALL A2,cepl_picker_fn_fetch_page
    ADD A3,#8
    LEA A0,cepl_picker_data_page_ready
    MOV R0,[A0]
    JZ R0,cepl_picker_eq_zero_true_114
    JMP cepl_picker_if_end_113
cepl_picker_eq_zero_true_114:
    MOV R0,#3
    LEA A1,cepl_picker_data_select_status
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_picker_fn_choose_return_4
cepl_picker_if_end_113:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_abi_after_115
    JMP A1
cepl_picker_abi_after_115:
    LEA A0,cepl_picker_str_14
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_116
    JMP A1
cepl_picker_abi_after_116:
    LEA A0,cepl_picker_str_15
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_117
    JMP A1
cepl_picker_abi_after_117:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_118
    JMP A1
cepl_picker_abi_after_118:
    LEA A0,cepl_picker_str_16
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_119
    JMP A1
cepl_picker_abi_after_119:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_120
    JMP A1
cepl_picker_abi_after_120:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_abi_after_121
    JMP A1
cepl_picker_abi_after_121:
    LEA A0,cepl_picker_data_page_count
    MOV R0,[A0]
    JZ R0,cepl_picker_eq_zero_true_124
    JMP cepl_picker_if_else_122
cepl_picker_eq_zero_true_124:
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    JZ R0,cepl_picker_eq_zero_true_127
    JMP cepl_picker_if_else_125
cepl_picker_eq_zero_true_127:
    LEA A0,cepl_picker_str_17
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_128
    JMP A1
cepl_picker_abi_after_128:
    MOV R0,#4
    LEA A1,cepl_picker_data_select_status
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_picker_fn_choose_return_4
    JMP cepl_picker_if_end_126
cepl_picker_if_else_125:
    LEA A0,cepl_picker_str_18
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_129
    JMP A1
cepl_picker_abi_after_129:
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_picker_if_end_126:
    JMP cepl_picker_if_end_123
cepl_picker_if_else_122:
    MOV R0,#0
    LEA A1,cepl_picker_data_names_unsupported
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_picker_data_page_index
    MOV [A1],R0
cepl_picker_while_begin_130:
    LEA A0,cepl_picker_data_page_index
    MOV R0,[A0]
    LEA A1,cepl_picker_data_page_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_picker_while_end_131
    LEA A0,cepl_picker_array_browse_ids
    LEA A1,cepl_picker_data_page_index
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_picker_data_entry_id
    MOV [A0],A1
    LEA A0,cepl_picker_data_page_index
    MOV R0,[A0]
    LEA A1,cepl_picker_data_temp
    MOV [A1],R0
    LEA A0,cepl_picker_data_temp
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R1,#10
    LEA A0,cepl_picker_data_temp
    MOV R0,[A0]
    MOV A1,#ABI_PRINT16
    LEA A2,cepl_picker_abi_after_132
    JMP A1
cepl_picker_abi_after_132:
    LEA A0,cepl_picker_str_19
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_133
    JMP A1
cepl_picker_abi_after_133:
    MOV R1,#10
    LEA A1,cepl_picker_data_entry_id
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_picker_abi_after_134
    JMP A1
cepl_picker_abi_after_134:
    LEA A0,cepl_picker_str_20
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_135
    JMP A1
cepl_picker_abi_after_135:
    LEA A1,cepl_picker_data_entry_id
    MOV A0,[A1]
    CALL A2,cepl_picker_fn_print_name
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_abi_after_136
    JMP A1
cepl_picker_abi_after_136:
    LEA A0,cepl_picker_data_page_index
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_picker_while_begin_130
cepl_picker_while_end_131:
    LEA A0,cepl_picker_data_names_unsupported
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_138
    JMP cepl_picker_if_end_137
cepl_picker_eq_true_138:
    LEA A0,cepl_picker_str_21
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_139
    JMP A1
cepl_picker_abi_after_139:
cepl_picker_if_end_137:
    LEA A0,cepl_picker_str_22
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_140
    JMP A1
cepl_picker_abi_after_140:
    LEA A0,cepl_picker_array_answer
    MOV R0,#32
    CALL A2,cepl_picker_helper_readline
    LEA A1,cepl_picker_data_st
    MOV [A1],R0
    LEA A0,cepl_picker_data_st
    MOV R0,[A0]
    JZ R0,cepl_picker_if_else_141
    LEA A0,cepl_picker_str_23
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_143
    JMP A1
cepl_picker_abi_after_143:
    JMP cepl_picker_if_end_142
cepl_picker_if_else_141:
    LEA A0,cepl_picker_array_answer
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_picker_data_choice
    MOV [A1],R0
    LEA A0,cepl_picker_data_choice
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_145
    JMP cepl_picker_if_end_144
cepl_picker_eq_true_145:
    MOV R0,#0
    LEA A1,cepl_picker_data_page_more
    MOV [A1],R0
cepl_picker_if_end_144:
    LEA A0,cepl_picker_data_choice
    MOV R0,[A0]
    MOV R1,#113
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_147
    JMP cepl_picker_if_end_146
cepl_picker_eq_true_147:
    MOV R0,#0
    LEA A1,cepl_picker_data_page_more
    MOV [A1],R0
cepl_picker_if_end_146:
    LEA A0,cepl_picker_data_choice
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_149
    JMP cepl_picker_if_end_148
cepl_picker_eq_true_149:
    LEA A0,cepl_picker_data_page_next
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_picker_u32_eq_zero_152
    MOV R0,#1
    JMP cepl_picker_u32_eq_done_153
cepl_picker_u32_eq_zero_152:
    MOV R0,#0
cepl_picker_u32_eq_done_153:
    JZ R0,cepl_picker_if_else_150
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    MOV R1,#31
    LT R0,R1
    JZ R0,cepl_picker_if_else_154
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_picker_array_browse_history
    LEA A1,cepl_picker_data_page
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_picker_data_page_next
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    JMP cepl_picker_if_end_155
cepl_picker_if_else_154:
    LEA A0,cepl_picker_str_24
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_156
    JMP A1
cepl_picker_abi_after_156:
cepl_picker_if_end_155:
    JMP cepl_picker_if_end_151
cepl_picker_if_else_150:
    LEA A0,cepl_picker_str_25
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_157
    JMP A1
cepl_picker_abi_after_157:
cepl_picker_if_end_151:
cepl_picker_if_end_148:
    LEA A0,cepl_picker_data_choice
    MOV R0,[A0]
    MOV R1,#110
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_159
    JMP cepl_picker_if_end_158
cepl_picker_eq_true_159:
    LEA A0,cepl_picker_data_page_next
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_picker_u32_eq_zero_162
    MOV R0,#1
    JMP cepl_picker_u32_eq_done_163
cepl_picker_u32_eq_zero_162:
    MOV R0,#0
cepl_picker_u32_eq_done_163:
    JZ R0,cepl_picker_if_else_160
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    MOV R1,#31
    LT R0,R1
    JZ R0,cepl_picker_if_else_164
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_picker_array_browse_history
    LEA A1,cepl_picker_data_page
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_picker_data_page_next
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    JMP cepl_picker_if_end_165
cepl_picker_if_else_164:
    LEA A0,cepl_picker_str_24
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_166
    JMP A1
cepl_picker_abi_after_166:
cepl_picker_if_end_165:
    JMP cepl_picker_if_end_161
cepl_picker_if_else_160:
    LEA A0,cepl_picker_str_25
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_167
    JMP A1
cepl_picker_abi_after_167:
cepl_picker_if_end_161:
cepl_picker_if_end_158:
    LEA A0,cepl_picker_data_choice
    MOV R0,[A0]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_169
    JMP cepl_picker_if_end_168
cepl_picker_eq_true_169:
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_170
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_picker_if_end_170:
cepl_picker_if_end_168:
    LEA A0,cepl_picker_data_choice
    MOV R0,[A0]
    MOV R1,#112
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_172
    JMP cepl_picker_if_end_171
cepl_picker_eq_true_172:
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_173
    LEA A0,cepl_picker_data_page
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_picker_if_end_173:
cepl_picker_if_end_171:
    MOV R0,#48
    LEA A1,cepl_picker_data_choice
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_picker_if_end_174
    LEA A0,cepl_picker_data_choice
    MOV R0,[A0]
    MOV R1,#57
    LT R0,R1
    JZ R0,cepl_picker_if_end_175
    LEA A0,cepl_picker_data_choice
    MOV R0,[A0]
    LEA A1,cepl_picker_data_page_index
    MOV [A1],R0
    LEA A0,cepl_picker_data_page_index
    MOV R0,[A0]
    ADD R0,#-49
    MOV [A0],R0
    LEA A0,cepl_picker_data_page_index
    MOV R0,[A0]
    LEA A1,cepl_picker_data_page_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_picker_if_else_176
    LEA A0,cepl_picker_array_browse_ids
    LEA A1,cepl_picker_data_page_index
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_picker_data_selected_id
    MOV [A0],A1
    MOV R0,#1
    LEA A1,cepl_picker_data_select_status
    MOV [A1],R0
    LEA A1,cepl_picker_data_selected_id
    MOV A0,[A1]
    JMP cepl_picker_fn_choose_return_4
    JMP cepl_picker_if_end_177
cepl_picker_if_else_176:
    LEA A0,cepl_picker_str_26
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_178
    JMP A1
cepl_picker_abi_after_178:
cepl_picker_if_end_177:
cepl_picker_if_end_175:
cepl_picker_if_end_174:
cepl_picker_if_end_142:
cepl_picker_if_end_123:
    JMP cepl_picker_while_begin_110
cepl_picker_while_end_111:
    MOV A0,#0
cepl_picker_fn_choose_return_4:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_picker_fn_last_id:
    LEA A1,cepl_picker_data_selected_id
    MOV A0,[A1]
cepl_picker_fn_last_id_return_5:
    RET A2
cepl_picker_fn_last_status:
    LEA A0,cepl_picker_data_select_status
    MOV R0,[A0]
cepl_picker_fn_last_status_return_6:
    RET A2
cepl_picker_fn_print_last:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_picker_data_select_status
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_180
    JMP cepl_picker_if_end_179
cepl_picker_eq_true_180:
    JMP cepl_picker_fn_print_last_return_7
cepl_picker_if_end_179:
    LEA A0,cepl_picker_data_select_status
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_picker_eq_true_183
    JMP cepl_picker_if_else_181
cepl_picker_eq_true_183:
    LEA A0,cepl_picker_str_27
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_184
    JMP A1
cepl_picker_abi_after_184:
    MOV R1,#10
    LEA A1,cepl_picker_data_selected_id
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_picker_abi_after_185
    JMP A1
cepl_picker_abi_after_185:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_abi_after_186
    JMP A1
cepl_picker_abi_after_186:
    JMP cepl_picker_if_end_182
cepl_picker_if_else_181:
    LEA A0,cepl_picker_str_28
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_187
    JMP A1
cepl_picker_abi_after_187:
cepl_picker_if_end_182:
cepl_picker_fn_print_last_return_7:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_picker_fn_select_text:
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-8
    LEA A0,cepl_picker_str_29
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_picker_str_30
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_picker_fn_choose
    ADD A3,#8
    LEA A1,cepl_picker_data_entry_id
    MOV [A1],A0
    CALL A2,cepl_picker_fn_print_last
cepl_picker_fn_select_text_return_8:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_picker_fn_select_interactive:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_picker_str_31
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_188
    JMP A1
cepl_picker_abi_after_188:
    LEA A0,cepl_picker_array_filter_key
    MOV R0,#129
    CALL A2,cepl_picker_helper_readline
    LEA A1,cepl_picker_data_st
    MOV [A1],R0
    LEA A0,cepl_picker_data_st
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_189
    LEA A0,cepl_picker_str_32
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_190
    JMP A1
cepl_picker_abi_after_190:
    JMP cepl_picker_fn_select_interactive_return_9
cepl_picker_if_end_189:
    LEA A0,cepl_picker_str_33
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_191
    JMP A1
cepl_picker_abi_after_191:
    LEA A0,cepl_picker_array_filter_value
    MOV R0,#193
    CALL A2,cepl_picker_helper_readline
    LEA A1,cepl_picker_data_st
    MOV [A1],R0
    LEA A0,cepl_picker_data_st
    MOV R0,[A0]
    JZ R0,cepl_picker_if_end_192
    LEA A0,cepl_picker_str_34
    MOV A1,#ABI_WRITE
    LEA A2,cepl_picker_abi_after_193
    JMP A1
cepl_picker_abi_after_193:
    JMP cepl_picker_fn_select_interactive_return_9
cepl_picker_if_end_192:
    LEA A0,cepl_picker_array_filter_key
    LEA A1,cepl_picker_data_key_name
    MOV [A1],A0
    LEA A0,cepl_picker_array_filter_value
    LEA A1,cepl_picker_data_value_name
    MOV [A1],A0
    ADD A3,#-8
    LEA A1,cepl_picker_data_key_name
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A1,cepl_picker_data_value_name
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
    CALL A2,cepl_picker_fn_choose
    ADD A3,#8
    LEA A1,cepl_picker_data_entry_id
    MOV [A1],A0
    CALL A2,cepl_picker_fn_print_last
cepl_picker_fn_select_interactive_return_9:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
; ---- shared CONSOLE READ helper ----
cepl_picker_helper_readline:
    ADD A3,#-20
    MOV [A3],A2
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R1,R0
    ADD R1,#-1
    MOV [A3+8],R1
    MOV R1,#0
    MOV [A3+12],R1
    MOV [A3+16],R1
cepl_picker_helper_readline_loop:
    MOV A1,#ABI_GETC
    LEA A2,cepl_picker_helper_readline_loop_abi_getc_after
    JMP A1
cepl_picker_helper_readline_loop_abi_getc_after:
    JZ R2,cepl_picker_helper_readline_iook
    JMP cepl_picker_helper_readline_ioerr
cepl_picker_helper_readline_iook:
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,R0
    ADD R1,#-10
    JZ R1,cepl_picker_helper_readline_lineend
    MOV R1,R0
    ADD R1,#-8
    JZ R1,cepl_picker_helper_readline_backspace
    MOV R1,R0
    ADD R1,#-127
    JZ R1,cepl_picker_helper_readline_backspace
    MOV R1,[A3+12]
    MOV R2,[A3+8]
    SUB R1,R2
    JZ R1,cepl_picker_helper_readline_full
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    MOV R1,[A3+12]
    ADD R1,#1
    MOV [A3+12],R1
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_helper_readline_loop_abi_putc_after
    JMP A1
cepl_picker_helper_readline_loop_abi_putc_after:
    JMP cepl_picker_helper_readline_loop
cepl_picker_helper_readline_backspace:
    MOV R1,[A3+12]
    JZ R1,cepl_picker_helper_readline_loop
    ADD R1,#-1
    MOV [A3+12],R1
    MOV R0,#0x0008
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_helper_readline_backspace_abi1_after
    JMP A1
cepl_picker_helper_readline_backspace_abi1_after:
    MOV R0,#0x0020
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_helper_readline_backspace_abi2_after
    JMP A1
cepl_picker_helper_readline_backspace_abi2_after:
    MOV R0,#0x0008
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_helper_readline_backspace_abi3_after
    JMP A1
cepl_picker_helper_readline_backspace_abi3_after:
    JMP cepl_picker_helper_readline_loop
cepl_picker_helper_readline_full:
    MOV R1,#1
    MOV [A3+16],R1
    JMP cepl_picker_helper_readline_loop
cepl_picker_helper_readline_ioerr:
    MOV R1,#2
    MOV [A3+16],R1
    JMP cepl_picker_helper_readline_finish
cepl_picker_helper_readline_lineend:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_picker_helper_readline_lineend_abi_after
    JMP A1
cepl_picker_helper_readline_lineend_abi_after:
cepl_picker_helper_readline_finish:
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    MOV R1,[A3+12]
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
    MOV R0,[A3+16]
    MOV A2,[A3]
    ADD A3,#20
    RET A2
; ---- language string literals ----
cepl_picker_str_0: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x4C,0x49,0x4E,0x4B,0x20,0x65,0x72,0x72,0x6F,0x72,0x0A,0x00
cepl_picker_str_1: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x6D,0x61,0x6C,0x66,0x6F,0x72,0x6D,0x65,0x64,0x20,0x46,0x49,0x4C,0x45,0x20,0x72,0x65,0x73,0x70,0x6F,0x6E,0x73,0x65,0x0A,0x00
cepl_picker_str_2: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x73,0x79,0x73,0x74,0x65,0x6D,0x20,0x65,0x72,0x72,0x6F,0x72,0x0A,0x00
cepl_picker_str_3: .byte 0x5B,0x6E,0x61,0x6D,0x65,0x20,0x73,0x65,0x6E,0x64,0x20,0x65,0x72,0x72,0x6F,0x72,0x5D,0x00
cepl_picker_str_4: .byte 0x5B,0x6E,0x61,0x6D,0x65,0x20,0x72,0x65,0x73,0x70,0x6F,0x6E,0x73,0x65,0x20,0x65,0x72,0x72,0x6F,0x72,0x5D,0x00
cepl_picker_str_5: .byte 0x5B,0x6E,0x61,0x6D,0x65,0x20,0x75,0x6E,0x73,0x75,0x70,0x70,0x6F,0x72,0x74,0x65,0x64,0x5D,0x00
cepl_picker_str_6: .byte 0x5B,0x6E,0x61,0x6D,0x65,0x20,0x74,0x6F,0x6F,0x20,0x6C,0x6F,0x6E,0x67,0x5D,0x00
cepl_picker_str_7: .byte 0x5B,0x6E,0x61,0x6D,0x65,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x5D,0x00
cepl_picker_str_8: .byte 0x5B,0x69,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x6E,0x61,0x6D,0x65,0x5D,0x00
cepl_picker_str_9: .byte 0x5B,0x75,0x6E,0x6E,0x61,0x6D,0x65,0x64,0x5D,0x00
cepl_picker_str_10: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x69,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x63,0x75,0x72,0x73,0x6F,0x72,0x0A,0x00
cepl_picker_str_11: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x4D,0x45,0x54,0x41,0x5F,0x46,0x49,0x4E,0x44,0x20,0x73,0x65,0x6E,0x64,0x20,0x65,0x72,0x72,0x6F,0x72,0x0A,0x00
cepl_picker_str_12: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x4D,0x45,0x54,0x41,0x5F,0x46,0x49,0x4E,0x44,0x20,0x73,0x74,0x61,0x74,0x75,0x73,0x20,0x00
cepl_picker_str_13: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x46,0x49,0x4C,0x45,0x20,0x72,0x65,0x71,0x75,0x65,0x73,0x74,0x20,0x61,0x6C,0x72,0x65,0x61,0x64,0x79,0x20,0x61,0x63,0x74,0x69,0x76,0x65,0x0A,0x00
cepl_picker_str_14: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x53,0x20,0x28,0x66,0x69,0x6C,0x74,0x65,0x72,0x65,0x64,0x20,0x62,0x79,0x20,0x6D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x29,0x0A,0x00
cepl_picker_str_15: .byte 0x46,0x69,0x6C,0x74,0x65,0x72,0x3A,0x20,0x00
cepl_picker_str_16: .byte 0x20,0x3D,0x20,0x00
cepl_picker_str_17: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x69,0x6E,0x67,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x73,0x0A,0x00
cepl_picker_str_18: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x45,0x6E,0x64,0x20,0x6F,0x66,0x20,0x72,0x65,0x73,0x75,0x6C,0x74,0x73,0x0A,0x00
cepl_picker_str_19: .byte 0x29,0x20,0x49,0x44,0x20,0x00
cepl_picker_str_20: .byte 0x20,0x20,0x00
cepl_picker_str_21: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x4E,0x41,0x4D,0x45,0x5F,0x47,0x45,0x54,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x20,0x28,0x75,0x70,0x64,0x61,0x74,0x65,0x20,0x42,0x72,0x6F,0x77,0x73,0x65,0x72,0x20,0x43,0x6C,0x69,0x65,0x6E,0x74,0x29,0x0A,0x00
cepl_picker_str_22: .byte 0x31,0x2D,0x38,0x20,0x53,0x65,0x6C,0x65,0x63,0x74,0x20,0x7C,0x20,0x4E,0x20,0x4E,0x65,0x78,0x74,0x20,0x7C,0x20,0x50,0x20,0x50,0x72,0x65,0x76,0x69,0x6F,0x75,0x73,0x20,0x7C,0x20,0x51,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x0A,0x00
cepl_picker_str_23: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x69,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x69,0x6E,0x70,0x75,0x74,0x0A,0x00
cepl_picker_str_24: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x70,0x61,0x67,0x65,0x20,0x6C,0x69,0x6D,0x69,0x74,0x20,0x28,0x33,0x32,0x29,0x0A,0x00
cepl_picker_str_25: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x6C,0x61,0x73,0x74,0x20,0x70,0x61,0x67,0x65,0x0A,0x00
cepl_picker_str_26: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x69,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x73,0x65,0x6C,0x65,0x63,0x74,0x69,0x6F,0x6E,0x0A,0x00
cepl_picker_str_27: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x53,0x65,0x6C,0x65,0x63,0x74,0x65,0x64,0x20,0x49,0x44,0x20,0x00
cepl_picker_str_28: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x4E,0x6F,0x20,0x73,0x65,0x6C,0x65,0x63,0x74,0x65,0x64,0x20,0x49,0x44,0x0A,0x00
cepl_picker_str_29: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x00
cepl_picker_str_30: .byte 0x74,0x65,0x78,0x74,0x2F,0x70,0x6C,0x61,0x69,0x6E,0x00
cepl_picker_str_31: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x6B,0x65,0x79,0x20,0x28,0x65,0x2E,0x67,0x2E,0x20,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x29,0x3A,0x0A,0x00
cepl_picker_str_32: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x6B,0x65,0x79,0x0A,0x00
cepl_picker_str_33: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x76,0x61,0x6C,0x75,0x65,0x20,0x28,0x65,0x2E,0x67,0x2E,0x20,0x61,0x70,0x70,0x6C,0x69,0x63,0x61,0x74,0x69,0x6F,0x6E,0x2F,0x6F,0x63,0x74,0x65,0x74,0x2D,0x73,0x74,0x72,0x65,0x61,0x6D,0x29,0x3A,0x0A,0x00
cepl_picker_str_34: .byte 0x50,0x49,0x43,0x4B,0x45,0x52,0x3A,0x20,0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x76,0x61,0x6C,0x75,0x65,0x0A,0x00
; ---- language scalar data ----
cepl_picker_data_key_name: .word 0,0
cepl_picker_data_value_name: .word 0,0
cepl_picker_data_ep: .word 0
cepl_picker_data_op: .word 0
cepl_picker_data_len: .word 0
cepl_picker_data_io: .word 0
cepl_picker_data_accepted: .word 0
cepl_picker_data_st: .word 0
cepl_picker_data_ok: .word 0
cepl_picker_data_active: .word 0
cepl_picker_data_resp: .word 0
cepl_picker_data_inflight: .word 0
cepl_picker_data_page: .word 0
cepl_picker_data_page_count: .word 0
cepl_picker_data_page_index: .word 0
cepl_picker_data_page_ready: .word 0
cepl_picker_data_page_more: .word 0
cepl_picker_data_page_next: .word 0,0
cepl_picker_data_page_after: .word 0,0
cepl_picker_data_entry_id: .word 0,0
cepl_picker_data_choice: .word 0
cepl_picker_data_selected_id: .word 0,0
cepl_picker_data_select_status: .word 0
cepl_picker_data_names_unsupported: .word 0
cepl_picker_data_temp: .word 0
; ---- language arrays ----
cepl_picker_array_events: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_picker_array_rbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_picker_array_browse_label: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_picker_array_browse_ids: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_picker_array_browse_history: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_picker_array_answer: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_picker_array_filter_key: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_picker_array_filter_value: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
