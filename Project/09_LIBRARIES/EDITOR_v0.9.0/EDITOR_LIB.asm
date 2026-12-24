cepl_editor_fn_doc_low16:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_editor_array_doc_low
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_editor_array_doc_low
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV R0,[A3+12]
cepl_editor_fn_doc_low16_return_0:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_editor_fn_doc_release:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_ti_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_45
    JMP cepl_editor_if_end_44
cepl_editor_eq_true_45:
    MOV R0,#0
    TEXTINPUT CLOSE R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_46
    LEA A0,cepl_editor_str_0
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_47
    JMP A1
cepl_editor_abi_after_47:
    MOV R0,#501
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_doc_release_return_1
cepl_editor_if_end_46:
    MOV R0,#0
    LEA A1,cepl_editor_data_ti_active
    MOV [A1],R0
cepl_editor_if_end_44:
    LEA A0,cepl_editor_data_ti_bound
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_49
    JMP cepl_editor_if_end_48
cepl_editor_eq_true_49:
    MOV R0,#0
    LEA A0,cepl_editor_array_pool_ids
    TEXTINPUT CONFIGURE A0 R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_50
    LEA A0,cepl_editor_str_1
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_51
    JMP A1
cepl_editor_abi_after_51:
    MOV R0,#502
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_doc_release_return_1
cepl_editor_if_end_50:
    MOV R0,#0
    LEA A1,cepl_editor_data_ti_bound
    MOV [A1],R0
cepl_editor_if_end_48:
cepl_editor_while_begin_52:
    MOV R0,#0
    LEA A1,cepl_editor_data_pool_n
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_53
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    LEA A1,cepl_editor_data_pool_id
    MOV [A1],R0
    LEA A0,cepl_editor_data_pool_id
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_editor_array_pool_ids
    LEA A1,cepl_editor_data_pool_id
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    LEA A1,cepl_editor_data_pool_id
    MOV [A1],R0
    LEA A0,cepl_editor_data_pool_id
    MOV R0,[A0]
    MEMORY POOL_DESTROY R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_54
    LEA A0,cepl_editor_str_2
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_55
    JMP A1
cepl_editor_abi_after_55:
    MOV R0,#503
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_doc_release_return_1
cepl_editor_if_end_54:
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_editor_while_begin_52
cepl_editor_while_end_53:
cepl_editor_fn_doc_release_return_1:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_doc_init:
    ADD A3,#-12
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#1
    MOV [A3+8],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_doc_ok
    MOV [A1],R0
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_56
    LEA A0,cepl_editor_str_3
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_57
    JMP A1
cepl_editor_abi_after_57:
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_56:
    LEA A0,cepl_editor_data_ti_active
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_58
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_58:
    LEA A0,cepl_editor_data_ti_bound
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_59
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_59:
    MEMORY INFO
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_60
    LEA A0,cepl_editor_str_4
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_61
    JMP A1
cepl_editor_abi_after_61:
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_60:
    MOV R0,#0
    LEA A1,cepl_editor_data_pool_total
    MOV [A1],R0
    MOV R0,#64
    MOV [A3+4],R0
cepl_editor_while_begin_62:
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_64
    JMP cepl_editor_while_end_63
cepl_editor_eq_true_64:
    MOV R0,#16384
    MOV R1,[A3+4]
    MEMORY POOL_CREATE R0 R1
    LEA A1,cepl_editor_data_pool_id
    MOV [A1],R0
    LEA A0,cepl_editor_data_pool_id
    MOV R0,[A0]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_67
    JMP cepl_editor_if_else_65
cepl_editor_eq_true_67:
    MOV R0,[A3+4]
    MOV R1,#64
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_70
    JMP cepl_editor_if_else_68
cepl_editor_eq_true_70:
    MOV R0,#32
    MOV [A3+4],R0
    JMP cepl_editor_if_end_69
cepl_editor_if_else_68:
    MOV R0,[A3+4]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_73
    JMP cepl_editor_if_else_71
cepl_editor_eq_true_73:
    MOV R0,#16
    MOV [A3+4],R0
    JMP cepl_editor_if_end_72
cepl_editor_if_else_71:
    MOV R0,[A3+4]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_76
    JMP cepl_editor_if_else_74
cepl_editor_eq_true_76:
    MOV R0,#8
    MOV [A3+4],R0
    JMP cepl_editor_if_end_75
cepl_editor_if_else_74:
    MOV R0,[A3+4]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_79
    JMP cepl_editor_if_else_77
cepl_editor_eq_true_79:
    MOV R0,#4
    MOV [A3+4],R0
    JMP cepl_editor_if_end_78
cepl_editor_if_else_77:
    MOV R0,[A3+4]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_82
    JMP cepl_editor_if_else_80
cepl_editor_eq_true_82:
    MOV R0,#2
    MOV [A3+4],R0
    JMP cepl_editor_if_end_81
cepl_editor_if_else_80:
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_85
    JMP cepl_editor_if_else_83
cepl_editor_eq_true_85:
    MOV R0,#1
    MOV [A3+4],R0
    JMP cepl_editor_if_end_84
cepl_editor_if_else_83:
    MOV R0,#0
    MOV [A3+4],R0
cepl_editor_if_end_84:
cepl_editor_if_end_81:
cepl_editor_if_end_78:
cepl_editor_if_end_75:
cepl_editor_if_end_72:
cepl_editor_if_end_69:
    JMP cepl_editor_if_end_66
cepl_editor_if_else_65:
    LEA A0,cepl_editor_array_pool_ids
    LEA A1,cepl_editor_data_pool_n
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    LEA A1,cepl_editor_data_pool_id
    MOV R0,[A1]
    MOV [A0],R0
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_editor_data_pool_total
    MOV R0,[A0]
    MOV R1,[A3+4]
    ADD R0,R1
    MOV [A0],R0
cepl_editor_if_end_66:
    MOV R0,[A3+4]
    JZ R0,cepl_editor_eq_zero_true_87
    JMP cepl_editor_if_end_86
cepl_editor_eq_zero_true_87:
    MOV R0,#0
    MOV [A3+8],R0
cepl_editor_if_end_86:
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_89
    JMP cepl_editor_if_end_88
cepl_editor_eq_true_89:
    MOV R0,#0
    MOV [A3+8],R0
cepl_editor_if_end_88:
    JMP cepl_editor_while_begin_62
cepl_editor_while_end_63:
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_91
    JMP cepl_editor_if_end_90
cepl_editor_eq_zero_true_91:
    LEA A0,cepl_editor_str_5
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_92
    JMP A1
cepl_editor_abi_after_92:
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_90:
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    LEA A0,cepl_editor_array_pool_ids
    TEXTINPUT CONFIGURE A0 R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_93
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_93:
    MOV R0,#1
    LEA A1,cepl_editor_data_ti_bound
    MOV [A1],R0
    MOV R0,#0
    MOV R1,#0
    MOV R2,#1
    MOV A0,#4194304
    TEXTINPUT OPEN R0 A0 R1 R2
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_94
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_94:
    MOV R0,#1
    LEA A1,cepl_editor_data_ti_active
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_ti_edit_count
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_editor_data_view_end
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_editor_data_anchor_line
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_editor_data_anchor_pos
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_editor_data_doc_ok
    MOV [A1],R0
cepl_editor_fn_doc_init_return_2:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_editor_fn_doc_get:
    ADD A3,#-20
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
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_96
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_97
cepl_editor_u32_lt_heq_96:
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_97:
    JZ R0,cepl_editor_if_end_95
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    LEA A1,cepl_editor_data_view_base
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_99
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_100
cepl_editor_u32_lt_heq_99:
    LEA A1,cepl_editor_data_view_base
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_100:
    JZ R0,cepl_editor_if_end_98
    MOV A0,#0
    LEA A1,cepl_editor_data_view_end
    MOV [A1],A0
cepl_editor_if_end_98:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    LEA A1,cepl_editor_data_view_end
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_103
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_104
cepl_editor_u32_lt_heq_103:
    LEA A1,cepl_editor_data_view_end
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_104:
    JZ R0,cepl_editor_if_else_101
    JMP cepl_editor_if_end_102
cepl_editor_if_else_101:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_editor_data_view_base
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#511
    MOV R3,#0
    NAND R0,R2
    NAND R0,R0
    NAND R1,R3
    NAND R1,R1
    MOV [A3+12],R0
    MOV [A3+14],R1
    LEA A0,cepl_editor_data_view_base
    ADD A3,#-4
    MOV R1,[A3+16]
    MOV R2,[A3+18]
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
    LEA A1,cepl_editor_data_doclen
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    ADD A3,#-4
    LEA A1,cepl_editor_data_view_base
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
    MOV R0,#512
    MOV [A3+8],R0
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#512
    MOV R3,#0
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_106
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_107
cepl_editor_u32_lt_heq_106:
    MOV R2,#512
    MOV R3,#0
    LT R0,R2
cepl_editor_u32_lt_done_107:
    JZ R0,cepl_editor_if_end_105
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    MOV [A3+8],R0
cepl_editor_if_end_105:
    ADD A3,#-16
    MOV R3,#0
    MOV A2,A3
    MOV [A2],R3
    LEA A0,cepl_editor_array_view_buf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A1,cepl_editor_data_view_base
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV R3,[A3+24]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R1,[A2]
    TEXTINPUT READ R0 A0 A1 R1
    ADD A3,#16
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_108
    MOV R0,#504
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_editor_fn_doc_get_return_3
cepl_editor_if_end_108:
    LEA A1,cepl_editor_data_view_base
    MOV A0,[A1]
    LEA A1,cepl_editor_data_view_end
    MOV [A1],A0
    MOV R1,[A3+8]
    LEA A1,cepl_editor_data_view_end
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_109
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_110
cepl_editor_addr_u16_low_109:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_110:
    MOV [A1],A0
cepl_editor_if_end_102:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    ADD A3,#-4
    LEA A1,cepl_editor_data_view_base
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
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    MOV [A3+8],R0
    LEA A0,cepl_editor_array_view_buf
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
cepl_editor_if_end_95:
    MOV R0,[A3+16]
cepl_editor_fn_doc_get_return_3:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_editor_fn_sync_doc:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    TEXTINPUT LENGTH R0
    LEA A1,cepl_editor_data_doclen
    MOV [A1],A0
    MOV R0,#0
    TEXTINPUT CURSOR R0
    LEA A1,cepl_editor_data_pos
    MOV [A1],A0
cepl_editor_fn_sync_doc_return_4:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_edit_changed:
    ADD A3,#-8
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,#0
    LEA A1,cepl_editor_data_view_end
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    LEA A1,cepl_editor_data_anchor_pos
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_112
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_113
cepl_editor_u32_lt_heq_112:
    LEA A1,cepl_editor_data_anchor_pos
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_113:
    JZ R0,cepl_editor_if_end_111
    MOV A0,#0
    LEA A1,cepl_editor_data_anchor_line
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_editor_data_anchor_pos
    MOV [A1],A0
cepl_editor_if_end_111:
    CALL A2,cepl_editor_fn_sync_doc
    LEA A0,cepl_editor_data_ti_edit_count
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_dirty
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_exit_armed
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
cepl_editor_fn_edit_changed_return_5:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_ti_insert:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A1,cepl_editor_data_pos
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    TEXTINPUT INSERT R0 A0 R1
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_114
    LEA A0,cepl_editor_str_6
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_115
    JMP A1
cepl_editor_abi_after_115:
    MOV R0,#0
    JMP cepl_editor_fn_ti_insert_return_6
cepl_editor_if_end_114:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_edit_changed
    MOV R0,#1
cepl_editor_fn_ti_insert_return_6:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_editor_fn_ti_erase:
    ADD A3,#-8
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_118
    JMP cepl_editor_if_else_116
cepl_editor_eq_true_118:
    MOV R0,#0
    TEXTINPUT BACKSPACE R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    JMP cepl_editor_if_end_117
cepl_editor_if_else_116:
    MOV R0,#0
    TEXTINPUT DELETE R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_117:
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_119
    MOV R0,#0
    JMP cepl_editor_fn_ti_erase_return_7
cepl_editor_if_end_119:
    MOV R0,#0
    TEXTINPUT CURSOR R0
    LEA A1,cepl_editor_data_pos
    MOV [A1],A0
    LEA A1,cepl_editor_data_pos
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_edit_changed
    MOV R0,#1
cepl_editor_fn_ti_erase_return_7:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_import_flush:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_import_n
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_121
    JMP cepl_editor_if_end_120
cepl_editor_eq_zero_true_121:
    JMP cepl_editor_fn_import_flush_return_8
cepl_editor_if_end_120:
    MOV R0,#0
    LEA A0,cepl_editor_data_import_n
    MOV R1,[A0]
    LEA A0,cepl_editor_array_import_buf
    TEXTINPUT INSERT R0 A0 R1
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_122
    LEA A0,cepl_editor_str_7
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_123
    JMP A1
cepl_editor_abi_after_123:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_import_flush_return_8
cepl_editor_if_end_122:
    MOV R0,#0
    LEA A1,cepl_editor_data_import_n
    MOV [A1],R0
    CALL A2,cepl_editor_fn_sync_doc
cepl_editor_fn_import_flush_return_8:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_import_byte:
    ADD A3,#-8
    MOV [A3],A2
    MOV [A3+4],R0
    LEA A0,cepl_editor_data_import_cr
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_125
    JMP cepl_editor_if_end_124
cepl_editor_eq_true_125:
    MOV R0,#0
    LEA A1,cepl_editor_data_import_cr
    MOV [A1],R0
    MOV R0,[A3+4]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_127
    JMP cepl_editor_if_end_126
cepl_editor_eq_true_127:
    JMP cepl_editor_fn_import_byte_return_9
cepl_editor_if_end_126:
cepl_editor_if_end_124:
    MOV R0,[A3+4]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_129
    JMP cepl_editor_if_end_128
cepl_editor_eq_true_129:
    MOV R0,#10
    MOV [A3+4],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_import_cr
    MOV [A1],R0
cepl_editor_if_end_128:
    LEA A0,cepl_editor_array_import_buf
    LEA A1,cepl_editor_data_import_n
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A3+4]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_editor_data_import_n
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_editor_data_import_tail
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_130
    LEA A0,cepl_editor_data_import_tail
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_editor_if_end_131
cepl_editor_if_else_130:
    MOV R0,#193
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_editor_if_end_132
    MOV R0,[A3+4]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_editor_if_else_133
    MOV R0,#1
    LEA A1,cepl_editor_data_import_tail
    MOV [A1],R0
    JMP cepl_editor_if_end_134
cepl_editor_if_else_133:
    MOV R0,[A3+4]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_editor_if_else_135
    MOV R0,#2
    LEA A1,cepl_editor_data_import_tail
    MOV [A1],R0
    JMP cepl_editor_if_end_136
cepl_editor_if_else_135:
    MOV R0,[A3+4]
    MOV R1,#245
    LT R0,R1
    JZ R0,cepl_editor_if_end_137
    MOV R0,#3
    LEA A1,cepl_editor_data_import_tail
    MOV [A1],R0
cepl_editor_if_end_137:
cepl_editor_if_end_136:
cepl_editor_if_end_134:
cepl_editor_if_end_132:
cepl_editor_if_end_131:
    LEA A0,cepl_editor_data_import_tail
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_139
    JMP cepl_editor_if_end_138
cepl_editor_eq_zero_true_139:
    MOV R0,#16379
    LEA A1,cepl_editor_data_import_n
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_end_140
    CALL A2,cepl_editor_fn_import_flush
cepl_editor_if_end_140:
cepl_editor_if_end_138:
cepl_editor_fn_import_byte_return_9:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_waitfile:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
cepl_editor_while_begin_141:
    LEA A0,cepl_editor_data_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_143
    JMP cepl_editor_while_end_142
cepl_editor_eq_true_143:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_editor_event_bounded_144
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_editor_event_done_145
cepl_editor_event_bounded_144:
    LEA A0,cepl_editor_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_editor_abi_after_146
    JMP A1
cepl_editor_abi_after_146:
cepl_editor_event_done_145:
    LEA A1,cepl_editor_data_ep
    MOV [A1],R0
    LEA A1,cepl_editor_data_op
    MOV [A1],R1
    LEA A1,cepl_editor_data_len
    MOV [A1],R3
    LEA A1,cepl_editor_data_io
    MOV [A1],R2
    LEA A0,cepl_editor_data_io
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_147
    LEA A0,cepl_editor_str_8
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_148
    JMP A1
cepl_editor_abi_after_148:
    JMP cepl_editor_fn_waitfile_return_10
cepl_editor_if_end_147:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    LEA A0,cepl_editor_data_op
    MOV R1,[A0]
    LEA A0,cepl_editor_data_len
    MOV R2,[A0]
    LEA A0,cepl_editor_array_events
    FILE ACCEPT A0 R0 R1 R2
    LEA A1,cepl_editor_data_accepted
    MOV [A1],R0
    LEA A0,cepl_editor_data_accepted
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_150
    JMP cepl_editor_if_end_149
cepl_editor_eq_true_150:
    LEA A0,cepl_editor_str_9
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_151
    JMP A1
cepl_editor_abi_after_151:
    JMP cepl_editor_fn_waitfile_return_10
cepl_editor_if_end_149:
    LEA A0,cepl_editor_data_accepted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_153
    JMP cepl_editor_if_end_152
cepl_editor_eq_true_153:
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
cepl_editor_if_end_152:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_155
    JMP cepl_editor_if_end_154
cepl_editor_eq_zero_true_155:
    LEA A0,cepl_editor_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_157
    JMP cepl_editor_if_end_156
cepl_editor_eq_true_157:
    LEA A0,cepl_editor_str_10
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_158
    JMP A1
cepl_editor_abi_after_158:
    JMP cepl_editor_fn_waitfile_return_10
cepl_editor_if_end_156:
cepl_editor_if_end_154:
    JMP cepl_editor_while_begin_141
cepl_editor_while_end_142:
    FILE STATUS
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
cepl_editor_fn_waitfile_return_10:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_request_ok:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_159
    JMP cepl_editor_fn_request_ok_return_11
cepl_editor_if_end_159:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_160
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    LEA A0,cepl_editor_str_11
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_161
    JMP A1
cepl_editor_abi_after_161:
    MOV R1,#10
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    MOV A1,#ABI_PRINT16
    LEA A2,cepl_editor_abi_after_162
    JMP A1
cepl_editor_abi_after_162:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_163
    JMP A1
cepl_editor_abi_after_163:
cepl_editor_if_end_160:
cepl_editor_fn_request_ok_return_11:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_load_doc:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_open_by_id
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_165
    JMP cepl_editor_if_end_164
cepl_editor_eq_zero_true_165:
    MOV A0,#0
    LEA A1,cepl_editor_data_resource_id
    MOV [A1],A0
cepl_editor_if_end_164:
    MOV A0,#0
    LEA A1,cepl_editor_data_doclen
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_editor_data_pos
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_editor_data_handlev
    MOV [A1],R0
    LEA A0,cepl_editor_data_open_by_id
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_168
    JMP cepl_editor_if_else_166
cepl_editor_eq_true_168:
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    FILE STAT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_169
    LEA A0,cepl_editor_str_12
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_170
    JMP A1
cepl_editor_abi_after_170:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_169:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_171
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_171:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_172
    LEA A0,cepl_editor_str_13
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_173
    JMP A1
cepl_editor_abi_after_173:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_172:
    FILE SIZE
    LEA A1,cepl_editor_data_filesize
    MOV [A1],A0
    JMP cepl_editor_if_end_167
cepl_editor_if_else_166:
    MOV A0,#0
    LEA A1,cepl_editor_data_filesize
    MOV [A1],A0
    LEA A0,cepl_editor_str_14
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_174
    JMP A1
cepl_editor_abi_after_174:
    MOV R0,#1
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_167:
    CALL A2,cepl_editor_fn_check_metadata
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_175
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_175:
    MOV R0,#0
    MOV R1,#64
    LEA A1,cepl_editor_data_filesize
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_177
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_178
cepl_editor_u32_lt_heq_177:
    LEA A1,cepl_editor_data_filesize
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_178:
    JZ R0,cepl_editor_if_end_176
    LEA A0,cepl_editor_str_15
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_179
    JMP A1
cepl_editor_abi_after_179:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_176:
    MOV R0,#0
    LEA A1,cepl_editor_data_import_n
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_import_tail
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_import_cr
    MOV [A1],R0
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    FILE OPENREAD A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_180
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_180:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_181
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_181:
    FILE HANDLE
    LEA A1,cepl_editor_data_handlev
    MOV [A1],R0
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_183
    JMP cepl_editor_if_end_182
cepl_editor_eq_zero_true_183:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_182:
    MOV A0,#0
    LEA A1,cepl_editor_data_offset32
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
cepl_editor_while_begin_184:
    LEA A0,cepl_editor_data_more
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_186
    JMP cepl_editor_while_end_185
cepl_editor_eq_true_186:
    MOV R0,#192
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    LEA A0,cepl_editor_data_temp
    MOV R1,[A0]
    LEA A1,cepl_editor_data_offset32
    MOV A0,[A1]
    FILE READ R0 A0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_187
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_187:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_188
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_188:
    MOV R0,#192
    LEA A0,cepl_editor_array_rbuf
    FILE DATA A0 R0
    LEA A1,cepl_editor_data_text_len
    MOV [A1],R0
    LEA A0,cepl_editor_data_text_len
    MOV R0,[A0]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_190
    JMP cepl_editor_if_end_189
cepl_editor_eq_true_190:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_189:
    FILE EOF
    LEA A1,cepl_editor_data_eofv
    MOV [A1],R0
    LEA A0,cepl_editor_data_text_len
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_192
    JMP cepl_editor_if_end_191
cepl_editor_eq_zero_true_192:
    LEA A0,cepl_editor_data_eofv
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_193
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_193:
    MOV R0,#0
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
cepl_editor_if_end_191:
    LEA A0,cepl_editor_data_eofv
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_195
    JMP cepl_editor_if_end_194
cepl_editor_eq_true_195:
    MOV R0,#0
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
cepl_editor_if_end_194:
    MOV R0,#0
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
cepl_editor_while_begin_196:
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_197
    LEA A0,cepl_editor_array_rbuf
    LEA A1,cepl_editor_data_temp
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_editor_data_b
    MOV [A1],R0
    LEA A0,cepl_editor_data_b
    MOV R0,[A0]
    CALL A2,cepl_editor_fn_import_byte
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_198
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_198:
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_196
cepl_editor_while_end_197:
    LEA A0,cepl_editor_data_text_len
    MOV R1,[A0]
    LEA A1,cepl_editor_data_offset32
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_199
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_200
cepl_editor_addr_u16_low_199:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_200:
    MOV [A1],A0
    JMP cepl_editor_while_begin_184
cepl_editor_while_end_185:
    LEA A0,cepl_editor_data_offset32
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_filesize
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_202
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_203
cepl_editor_u32_eq_zero_202:
    MOV R0,#0
cepl_editor_u32_eq_done_203:
    JZ R0,cepl_editor_if_end_201
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_201:
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    FILE CLOSE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_204
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_204:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_206
    JMP cepl_editor_if_end_205
cepl_editor_eq_true_206:
    MOV R0,#0
    LEA A1,cepl_editor_data_handlev
    MOV [A1],R0
cepl_editor_if_end_205:
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_207
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_207:
    LEA A0,cepl_editor_data_import_tail
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_208
    LEA A0,cepl_editor_str_16
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_209
    JMP A1
cepl_editor_abi_after_209:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_208:
    CALL A2,cepl_editor_fn_import_flush
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_210
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_210:
    MOV R0,#0
    TEXTINPUT HOME R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    CALL A2,cepl_editor_fn_sync_doc
cepl_editor_fn_load_doc_return_12:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_cleanup:
    ADD A3,#-12
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_212
    JMP cepl_editor_if_end_211
cepl_editor_eq_zero_true_212:
    JMP cepl_editor_fn_cleanup_return_13
cepl_editor_if_end_211:
    FILE INFLIGHT
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_editor_if_end_213
    LEA A0,cepl_editor_str_17
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_214
    JMP A1
cepl_editor_abi_after_214:
    JMP cepl_editor_fn_cleanup_return_13
cepl_editor_if_end_213:
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    FILE CLOSE R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_editor_if_end_215
    LEA A0,cepl_editor_str_18
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_216
    JMP A1
cepl_editor_abi_after_216:
    JMP cepl_editor_fn_cleanup_return_13
cepl_editor_if_end_215:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_218
    JMP cepl_editor_if_end_217
cepl_editor_eq_true_218:
    MOV R0,#0
    LEA A1,cepl_editor_data_handlev
    MOV [A1],R0
cepl_editor_if_end_217:
cepl_editor_fn_cleanup_return_13:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_editor_fn_is_cont:
    ADD A3,#-4
    MOV [A3],R0
    MOV R0,[A3]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_editor_if_end_219
    MOV R0,#0
    JMP cepl_editor_fn_is_cont_return_14
cepl_editor_if_end_219:
    MOV R0,[A3]
    MOV R1,#192
    LT R0,R1
    JZ R0,cepl_editor_if_end_220
    MOV R0,#1
    JMP cepl_editor_fn_is_cont_return_14
cepl_editor_if_end_220:
    MOV R0,#0
cepl_editor_fn_is_cont_return_14:
    ADD A3,#4
    RET A2
cepl_editor_fn_page_move:
    ADD A3,#-28
    MOV [A3],A2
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
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    LEA A0,cepl_editor_data_body_rows
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_editor_while_begin_221:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_editor_while_end_222
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_225
    JMP cepl_editor_if_else_223
cepl_editor_eq_true_225:
    MOV R0,#0
    TEXTINPUT DOWN R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    JMP cepl_editor_if_end_224
cepl_editor_if_else_223:
    MOV R0,#0
    TEXTINPUT UP R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_224:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_221
cepl_editor_while_end_222:
    CALL A2,cepl_editor_fn_sync_doc
    MOV R0,#0
    TEXTINPUT GET_LINE R0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_228
    JMP cepl_editor_if_else_226
cepl_editor_eq_true_228:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#24
    ADD A3,#-4
    MOV R1,[A3+20]
    MOV R2,[A3+22]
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
    LEA A0,cepl_editor_data_topline
    ADD A3,#-4
    MOV R1,[A3+28]
    MOV R2,[A3+30]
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
    JMP cepl_editor_if_end_227
cepl_editor_if_else_226:
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#24
    ADD A3,#-4
    MOV R1,[A3+24]
    MOV R2,[A3+26]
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
    LEA A0,cepl_editor_data_topline
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+24]
    MOV R3,[A3+26]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_231
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_232
cepl_editor_u32_lt_heq_231:
    MOV R2,[A3+24]
    MOV R3,[A3+26]
    LT R0,R2
cepl_editor_u32_lt_done_232:
    JZ R0,cepl_editor_if_else_229
    MOV A0,#0
    LEA A1,cepl_editor_data_topline
    MOV [A1],A0
    JMP cepl_editor_if_end_230
cepl_editor_if_else_229:
    LEA A0,cepl_editor_data_topline
    ADD A3,#-4
    MOV R1,[A3+28]
    MOV R2,[A3+30]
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
cepl_editor_if_end_230:
cepl_editor_if_end_227:
cepl_editor_fn_page_move_return_15:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_editor_fn_recompute:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,cepl_editor_fn_sync_doc
    MOV R0,#0
    TEXTINPUT GET_LINE R0
    LEA A1,cepl_editor_data_cur_line
    MOV [A1],A0
    MOV R0,#0
    TEXTINPUT GET_COLUMN R0
    LEA A1,cepl_editor_data_cur_col
    MOV [A1],A0
    LEA A0,cepl_editor_data_cur_line
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_topline
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_234
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_235
cepl_editor_u32_lt_heq_234:
    LEA A1,cepl_editor_data_topline
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_235:
    JZ R0,cepl_editor_if_end_233
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_topline
    MOV [A1],A0
cepl_editor_if_end_233:
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_tmp32
    MOV [A1],A0
    LEA A0,cepl_editor_data_body_rows
    MOV R1,[A0]
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_236
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_237
cepl_editor_addr_u16_low_236:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_237:
    MOV [A1],A0
    LEA A0,cepl_editor_data_cur_line
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_240
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_241
cepl_editor_u32_lt_heq_240:
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_241:
    JZ R0,cepl_editor_if_else_238
    JMP cepl_editor_if_end_239
cepl_editor_if_else_238:
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_topline
    MOV [A1],A0
    LEA A1,cepl_editor_data_body_rows
    MOV R1,[A1]
    LEA A0,cepl_editor_data_topline
    MOV R0,[A0]
    MOV R2,R0
    MOV R3,R2
    LT R3,R1
    SUB R0,R1
    MOV R2,[A0+2]
    SUB R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_editor_if_end_239:
    LEA A0,cepl_editor_data_cur_col
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_243
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_244
cepl_editor_u32_lt_heq_243:
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_244:
    JZ R0,cepl_editor_if_end_242
    LEA A1,cepl_editor_data_cur_col
    MOV A0,[A1]
    LEA A1,cepl_editor_data_leftcol
    MOV [A1],A0
cepl_editor_if_end_242:
    LEA A1,cepl_editor_data_leftcol
    MOV A0,[A1]
    LEA A1,cepl_editor_data_tmp32
    MOV [A1],A0
    LEA A0,cepl_editor_data_width
    MOV R1,[A0]
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_245
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_246
cepl_editor_addr_u16_low_245:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_246:
    MOV [A1],A0
    LEA A0,cepl_editor_data_cur_col
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_249
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_250
cepl_editor_u32_lt_heq_249:
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_250:
    JZ R0,cepl_editor_if_else_247
    JMP cepl_editor_if_end_248
cepl_editor_if_else_247:
    LEA A1,cepl_editor_data_cur_col
    MOV A0,[A1]
    LEA A1,cepl_editor_data_leftcol
    MOV [A1],A0
    LEA A1,cepl_editor_data_width
    MOV R1,[A1]
    LEA A0,cepl_editor_data_leftcol
    MOV R0,[A0]
    MOV R2,R0
    MOV R3,R2
    LT R3,R1
    SUB R0,R1
    MOV R2,[A0+2]
    SUB R2,R3
    MOV [A0],R0
    MOV [A0+2],R2
    LEA A1,cepl_editor_data_leftcol
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_editor_if_end_248:
cepl_editor_fn_recompute_return_16:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_flush_out:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_out_len
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_252
    JMP cepl_editor_if_end_251
cepl_editor_eq_zero_true_252:
    JMP cepl_editor_fn_flush_out_return_17
cepl_editor_if_end_251:
    LEA A0,cepl_editor_data_out_len
    MOV R0,[A0]
    LEA A0,cepl_editor_array_outbuf
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_253
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
cepl_editor_if_end_253:
    MOV R0,#0
    LEA A1,cepl_editor_data_out_len
    MOV [A1],R0
cepl_editor_fn_flush_out_return_17:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_draw_line:
    ADD A3,#-20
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
    LEA A1,cepl_editor_data_out_len
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_editor_data_vc
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
cepl_editor_while_begin_254:
    MOV R0,[A3+4]
    JZ R0,cepl_editor_eq_zero_true_256
    JMP cepl_editor_while_end_255
cepl_editor_eq_zero_true_256:
    LEA A0,cepl_editor_data_lp
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_259
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_260
cepl_editor_u32_eq_zero_259:
    MOV R0,#1
cepl_editor_u32_eq_done_260:
    JZ R0,cepl_editor_if_else_257
    MOV R0,#1
    MOV [A3+4],R0
    JMP cepl_editor_if_end_258
cepl_editor_if_else_257:
    LEA A1,cepl_editor_data_lp
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_get
    MOV [A3+8],R0
    LEA A1,cepl_editor_data_lp
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_263
    JMP cepl_editor_if_else_261
cepl_editor_eq_true_263:
    MOV R0,#1
    MOV [A3+4],R0
    JMP cepl_editor_if_end_262
cepl_editor_if_else_261:
    MOV R0,[A3+8]
    CALL A2,cepl_editor_fn_is_cont
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_265
    JMP cepl_editor_if_end_264
cepl_editor_eq_zero_true_265:
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_editor_data_vc
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_268
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_269
cepl_editor_u32_lt_heq_268:
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_269:
    JZ R0,cepl_editor_if_else_266
    JMP cepl_editor_if_end_267
cepl_editor_if_else_266:
    LEA A0,cepl_editor_data_vc
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_draw_skip
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_272
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_273
cepl_editor_u32_lt_heq_272:
    LEA A1,cepl_editor_data_draw_skip
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_273:
    JZ R0,cepl_editor_if_else_270
    JMP cepl_editor_if_end_271
cepl_editor_if_else_270:
    LEA A1,cepl_editor_data_leftcol
    MOV A0,[A1]
    LEA A1,cepl_editor_data_tmp32
    MOV [A1],A0
    LEA A0,cepl_editor_data_width
    MOV R1,[A0]
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_274
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_275
cepl_editor_addr_u16_low_274:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_275:
    MOV [A1],A0
    LEA A0,cepl_editor_data_vc
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_277
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_278
cepl_editor_u32_lt_heq_277:
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_278:
    JZ R0,cepl_editor_if_end_276
    MOV R0,#1
    MOV [A3+16],R0
cepl_editor_if_end_276:
cepl_editor_if_end_271:
cepl_editor_if_end_267:
    LEA A1,cepl_editor_data_vc
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,[A3+8]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_280
    JMP cepl_editor_if_end_279
cepl_editor_eq_true_280:
    MOV R0,#32
    MOV [A3+8],R0
cepl_editor_if_end_279:
cepl_editor_if_end_264:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_282
    JMP cepl_editor_if_end_281
cepl_editor_eq_true_282:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_284
    JMP cepl_editor_if_end_283
cepl_editor_eq_zero_true_284:
    MOV R0,#248
    LEA A1,cepl_editor_data_out_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_end_285
    CALL A2,cepl_editor_fn_flush_out
cepl_editor_if_end_285:
cepl_editor_if_end_283:
    LEA A0,cepl_editor_array_outbuf
    LEA A1,cepl_editor_data_out_len
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A3+8]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_editor_data_out_len
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_editor_if_end_281:
cepl_editor_if_end_262:
cepl_editor_if_end_258:
    JMP cepl_editor_while_begin_254
cepl_editor_while_end_255:
    CALL A2,cepl_editor_fn_flush_out
cepl_editor_fn_draw_line_return_18:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_editor_fn_snapshot:
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_old_line
    MOV [A1],A0
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_old_top
    MOV [A1],A0
    LEA A1,cepl_editor_data_leftcol
    MOV A0,[A1]
    LEA A1,cepl_editor_data_old_left
    MOV [A1],A0
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    LEA A1,cepl_editor_data_old_dirty
    MOV [A1],R0
    LEA A0,cepl_editor_data_save_notice
    MOV R0,[A0]
    LEA A1,cepl_editor_data_old_notice
    MOV [A1],R0
    LEA A0,cepl_editor_data_exit_armed
    MOV R0,[A0]
    LEA A1,cepl_editor_data_old_exit
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
    LEA A1,cepl_editor_data_cur_col
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_col
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_editor_data_paint_erase
    MOV [A1],R0
cepl_editor_fn_snapshot_return_19:
    RET A2
cepl_editor_fn_paint_header:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    TERMINAL CLEARLINE
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV R0,#0
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_str_19
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_287
    JMP cepl_editor_if_end_286
cepl_editor_eq_true_287:
    LEA A0,cepl_editor_str_20
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_286:
cepl_editor_fn_paint_header_return_20:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_paint_footer:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    TERMINAL CLEARLINE
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_exit_armed
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_290
    JMP cepl_editor_if_else_288
cepl_editor_eq_true_290:
    LEA A0,cepl_editor_str_21
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_289
cepl_editor_if_else_288:
    LEA A0,cepl_editor_data_save_notice
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_293
    JMP cepl_editor_if_else_291
cepl_editor_eq_true_293:
    LEA A0,cepl_editor_str_22
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_292
cepl_editor_if_else_291:
    LEA A0,cepl_editor_data_save_notice
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_296
    JMP cepl_editor_if_else_294
cepl_editor_eq_true_296:
    LEA A0,cepl_editor_str_23
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_295
cepl_editor_if_else_294:
    LEA A0,cepl_editor_str_24
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_295:
cepl_editor_if_end_292:
cepl_editor_if_end_289:
cepl_editor_fn_paint_footer_return_21:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_line_start:
    ADD A3,#-24
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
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
    LEA A1,cepl_editor_data_anchor_pos
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A1,cepl_editor_data_anchor_line
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
cepl_editor_while_begin_297:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_299
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_300
cepl_editor_u32_lt_heq_299:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_editor_u32_lt_done_300:
    JZ R0,cepl_editor_while_end_298
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_302
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_303
cepl_editor_u32_eq_zero_302:
    MOV R0,#1
cepl_editor_u32_eq_done_303:
    JZ R0,cepl_editor_if_end_301
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    JMP cepl_editor_fn_line_start_return_22
cepl_editor_if_end_301:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_get
    MOV [A3+16],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,[A3+16]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_305
    JMP cepl_editor_if_end_304
cepl_editor_eq_true_305:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_editor_if_end_304:
    JMP cepl_editor_while_begin_297
cepl_editor_while_end_298:
cepl_editor_while_begin_306:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_308
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_309
cepl_editor_u32_lt_heq_308:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_editor_u32_lt_done_309:
    JZ R0,cepl_editor_while_end_307
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_311
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_312
cepl_editor_u32_eq_zero_311:
    MOV R0,#1
cepl_editor_u32_eq_done_312:
    JZ R0,cepl_editor_if_end_310
    MOV A0,#0
    JMP cepl_editor_fn_line_start_return_22
cepl_editor_if_end_310:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    MOV R0,#1
    MOV [A3+20],R0
cepl_editor_while_begin_313:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_315
    JMP cepl_editor_while_end_314
cepl_editor_eq_true_315:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_318
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_319
cepl_editor_u32_eq_zero_318:
    MOV R0,#1
cepl_editor_u32_eq_done_319:
    JZ R0,cepl_editor_if_else_316
    MOV R0,#0
    MOV [A3+20],R0
    JMP cepl_editor_if_end_317
cepl_editor_if_else_316:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_get
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_321
    JMP cepl_editor_if_end_320
cepl_editor_eq_true_321:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
cepl_editor_if_end_320:
cepl_editor_if_end_317:
    JMP cepl_editor_while_begin_313
cepl_editor_while_end_314:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    JMP cepl_editor_while_begin_306
cepl_editor_while_end_307:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_editor_fn_line_start_return_22:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_editor_fn_paint_rows:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_paint_start
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_topline
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_323
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_324
cepl_editor_u32_lt_heq_323:
    LEA A1,cepl_editor_data_topline
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_324:
    JZ R0,cepl_editor_if_end_322
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
cepl_editor_if_end_322:
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_line_start
    LEA A1,cepl_editor_data_anchor_pos
    MOV [A1],A0
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_anchor_line
    MOV [A1],A0
    LEA A1,cepl_editor_data_paint_start
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_line_start
    LEA A1,cepl_editor_data_lp
    MOV [A1],A0
    LEA A1,cepl_editor_data_paint_start
    MOV A0,[A1]
    LEA A1,cepl_editor_data_tmp32
    MOV [A1],A0
    LEA A0,cepl_editor_data_tmp32
    ADD A3,#-4
    LEA A1,cepl_editor_data_topline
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
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    LEA A1,cepl_editor_data_row
    MOV [A1],R0
    LEA A0,cepl_editor_data_row
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_editor_while_begin_325:
    LEA A0,cepl_editor_data_row
    MOV R0,[A0]
    LEA A1,cepl_editor_data_temp
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_326
    MOV A0,#0
    LEA A1,cepl_editor_data_draw_skip
    MOV [A1],A0
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_328
    JMP cepl_editor_if_end_327
cepl_editor_eq_true_328:
    LEA A1,cepl_editor_data_paint_col
    MOV A0,[A1]
    LEA A1,cepl_editor_data_draw_skip
    MOV [A1],A0
    LEA A0,cepl_editor_data_draw_skip
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_330
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_331
cepl_editor_u32_lt_heq_330:
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_331:
    JZ R0,cepl_editor_if_end_329
    LEA A1,cepl_editor_data_leftcol
    MOV A0,[A1]
    LEA A1,cepl_editor_data_draw_skip
    MOV [A1],A0
cepl_editor_if_end_329:
    LEA A1,cepl_editor_data_draw_skip
    MOV A0,[A1]
    LEA A1,cepl_editor_data_tmp32
    MOV [A1],A0
    LEA A0,cepl_editor_data_tmp32
    ADD A3,#-4
    LEA A1,cepl_editor_data_leftcol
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
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    LEA A1,cepl_editor_data_temp2
    MOV [A1],R0
    LEA A0,cepl_editor_data_row
    MOV R0,[A0]
    LEA A0,cepl_editor_data_temp2
    MOV R1,[A0]
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    CALL A2,cepl_editor_fn_draw_line
    LEA A0,cepl_editor_data_stop
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_333
    JMP cepl_editor_if_end_332
cepl_editor_eq_true_333:
    JMP cepl_editor_fn_paint_rows_return_23
cepl_editor_if_end_332:
    LEA A0,cepl_editor_data_paint_erase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_335
    JMP cepl_editor_if_end_334
cepl_editor_eq_true_335:
    LEA A1,cepl_editor_data_leftcol
    MOV A0,[A1]
    LEA A1,cepl_editor_data_tmp32
    MOV [A1],A0
    LEA A0,cepl_editor_data_width
    MOV R1,[A0]
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_336
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_337
cepl_editor_addr_u16_low_336:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_337:
    MOV [A1],A0
    LEA A0,cepl_editor_data_vc
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_339
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_340
cepl_editor_u32_lt_heq_339:
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_340:
    JZ R0,cepl_editor_if_end_338
    LEA A0,cepl_editor_str_25
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_338:
cepl_editor_if_end_334:
    JMP cepl_editor_fn_paint_rows_return_23
cepl_editor_if_end_327:
    LEA A0,cepl_editor_data_row
    MOV R0,[A0]
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    TERMINAL CLEARLINE
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_row
    MOV R0,[A0]
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    CALL A2,cepl_editor_fn_draw_line
    LEA A0,cepl_editor_data_stop
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_342
    JMP cepl_editor_if_end_341
cepl_editor_eq_true_342:
    JMP cepl_editor_fn_paint_rows_return_23
cepl_editor_if_end_341:
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_344
    JMP cepl_editor_if_end_343
cepl_editor_eq_true_344:
    JMP cepl_editor_fn_paint_rows_return_23
cepl_editor_if_end_343:
    LEA A0,cepl_editor_data_row
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_editor_while_begin_325
cepl_editor_while_end_326:
cepl_editor_fn_paint_rows_return_23:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_place_cursor:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_tmp32
    MOV [A1],A0
    LEA A0,cepl_editor_data_tmp32
    ADD A3,#-4
    LEA A1,cepl_editor_data_topline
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
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    LEA A1,cepl_editor_data_cur_col
    MOV A0,[A1]
    LEA A1,cepl_editor_data_tmp32
    MOV [A1],A0
    LEA A0,cepl_editor_data_tmp32
    ADD A3,#-4
    LEA A1,cepl_editor_data_leftcol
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
    LEA A1,cepl_editor_data_tmp32
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    LEA A1,cepl_editor_data_temp2
    MOV [A1],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    LEA A0,cepl_editor_data_temp2
    MOV R1,[A0]
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_fn_place_cursor_return_24:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_update_view:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_stop
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_346
    JMP cepl_editor_if_end_345
cepl_editor_eq_true_346:
    JMP cepl_editor_fn_update_view_return_25
cepl_editor_if_end_345:
    CALL A2,cepl_editor_fn_recompute
    LEA A0,cepl_editor_data_old_top
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_topline
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_348
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_349
cepl_editor_u32_eq_zero_348:
    MOV R0,#0
cepl_editor_u32_eq_done_349:
    JZ R0,cepl_editor_if_end_347
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
cepl_editor_if_end_347:
    LEA A0,cepl_editor_data_old_left
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_351
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_352
cepl_editor_u32_eq_zero_351:
    MOV R0,#0
cepl_editor_u32_eq_done_352:
    JZ R0,cepl_editor_if_end_350
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
cepl_editor_if_end_350:
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_354
    JMP cepl_editor_if_end_353
cepl_editor_eq_true_354:
    LEA A0,cepl_editor_data_old_line
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_cur_line
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_356
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_357
cepl_editor_u32_eq_zero_356:
    MOV R0,#0
cepl_editor_u32_eq_done_357:
    JZ R0,cepl_editor_if_end_355
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
    LEA A0,cepl_editor_data_old_line
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_cur_line
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_359
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_360
cepl_editor_u32_lt_heq_359:
    LEA A1,cepl_editor_data_cur_line
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_360:
    JZ R0,cepl_editor_if_end_358
    LEA A1,cepl_editor_data_old_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
cepl_editor_if_end_358:
cepl_editor_if_end_355:
cepl_editor_if_end_353:
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_361
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_362
cepl_editor_if_else_361:
    LEA A0,cepl_editor_data_old_dirty
    MOV R0,[A0]
    LEA A1,cepl_editor_data_dirty
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_else_363
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_364
cepl_editor_if_else_363:
    LEA A0,cepl_editor_data_old_notice
    MOV R0,[A0]
    LEA A1,cepl_editor_data_save_notice
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_else_365
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_366
cepl_editor_if_else_365:
    LEA A0,cepl_editor_data_old_exit
    MOV R0,[A0]
    LEA A1,cepl_editor_data_exit_armed
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_end_367
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_367:
cepl_editor_if_end_366:
cepl_editor_if_end_364:
cepl_editor_if_end_362:
    LEA A0,cepl_editor_data_old_dirty
    MOV R0,[A0]
    LEA A1,cepl_editor_data_dirty
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_end_368
    CALL A2,cepl_editor_fn_paint_header
cepl_editor_if_end_368:
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_369
    CALL A2,cepl_editor_fn_paint_rows
    LEA A0,cepl_editor_data_stop
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_371
    JMP cepl_editor_if_end_370
cepl_editor_eq_true_371:
    JMP cepl_editor_fn_update_view_return_25
cepl_editor_if_end_370:
cepl_editor_if_end_369:
    LEA A0,cepl_editor_data_old_notice
    MOV R0,[A0]
    LEA A1,cepl_editor_data_save_notice
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_else_372
    CALL A2,cepl_editor_fn_paint_footer
    JMP cepl_editor_if_end_373
cepl_editor_if_else_372:
    LEA A0,cepl_editor_data_old_exit
    MOV R0,[A0]
    LEA A1,cepl_editor_data_exit_armed
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_end_374
    CALL A2,cepl_editor_fn_paint_footer
cepl_editor_if_end_374:
cepl_editor_if_end_373:
    CALL A2,cepl_editor_fn_place_cursor
    MOV R0,#1
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_fn_update_view_return_25:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_first_draw:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,cepl_editor_fn_recompute
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    TERMINAL CLEAR
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_375
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    JMP cepl_editor_fn_first_draw_return_26
cepl_editor_if_end_375:
    CALL A2,cepl_editor_fn_paint_header
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
    CALL A2,cepl_editor_fn_paint_rows
    LEA A0,cepl_editor_data_stop
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_377
    JMP cepl_editor_if_end_376
cepl_editor_eq_true_377:
    JMP cepl_editor_fn_first_draw_return_26
cepl_editor_if_end_376:
    CALL A2,cepl_editor_fn_paint_footer
    CALL A2,cepl_editor_fn_place_cursor
    MOV R0,#1
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_fn_first_draw_return_26:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_insert_text:
    ADD A3,#-20
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#224
    INPUT DOWN R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_editor_eq_zero_true_380
    JMP cepl_editor_if_else_378
cepl_editor_eq_zero_true_380:
    MOV R0,#228
    INPUT DOWN R0
    MOV [A3+16],R0
    JMP cepl_editor_if_pair_end_379
cepl_editor_if_else_378:
    JMP cepl_editor_fn_insert_text_return_27
cepl_editor_if_pair_end_379:
    INPUT TEXTLEN
    LEA A1,cepl_editor_data_text_len
    MOV [A1],R0
    LEA A0,cepl_editor_data_text_len
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_382
    JMP cepl_editor_if_end_381
cepl_editor_eq_zero_true_382:
    JMP cepl_editor_fn_insert_text_return_27
cepl_editor_if_end_381:
    MOV R0,#255
    LEA A0,cepl_editor_array_textbuf
    INPUT TEXTCOPY A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_383
    JMP cepl_editor_fn_insert_text_return_27
cepl_editor_if_end_383:
    MOV R0,#0
    MOV [A3+4],R0
cepl_editor_while_begin_384:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_385
    LEA A0,cepl_editor_array_textbuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_387
    JMP cepl_editor_if_end_386
cepl_editor_eq_true_387:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_end_388
    LEA A0,cepl_editor_array_textbuf
    LEA A1,cepl_editor_data_temp
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_editor_data_b
    MOV [A1],R0
    LEA A0,cepl_editor_data_b
    MOV R0,[A0]
    MOV R1,#160
    LT R0,R1
    JZ R0,cepl_editor_if_end_389
    LEA A0,cepl_editor_data_b
    MOV R0,[A0]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_editor_if_else_390
    JMP cepl_editor_if_end_391
cepl_editor_if_else_390:
    JMP cepl_editor_fn_insert_text_return_27
cepl_editor_if_end_391:
cepl_editor_if_end_389:
cepl_editor_if_end_388:
cepl_editor_if_end_386:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_384
cepl_editor_while_end_385:
    MOV R0,#0
    LEA A1,cepl_editor_data_required
    MOV [A1],R0
    MOV R0,#0
    MOV [A3+4],R0
cepl_editor_while_begin_392:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_393
    LEA A0,cepl_editor_array_textbuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_396
    JMP cepl_editor_if_else_394
cepl_editor_eq_true_396:
    LEA A0,cepl_editor_data_required
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_if_end_395
cepl_editor_if_else_394:
    MOV R0,[A3+8]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_399
    JMP cepl_editor_if_else_397
cepl_editor_eq_true_399:
    LEA A0,cepl_editor_data_required
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    JMP cepl_editor_if_end_398
cepl_editor_if_else_397:
    MOV R0,[A3+8]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_editor_if_else_400
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_403
    JMP cepl_editor_if_end_402
cepl_editor_eq_true_403:
    LEA A0,cepl_editor_data_required
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_editor_if_end_402:
    JMP cepl_editor_if_end_401
cepl_editor_if_else_400:
    MOV R0,[A3+8]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_editor_if_end_404
    LEA A0,cepl_editor_data_required
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_editor_if_end_404:
cepl_editor_if_end_401:
cepl_editor_if_end_398:
cepl_editor_if_end_395:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_392
cepl_editor_while_end_393:
    CALL A2,cepl_editor_fn_snapshot
    MOV R0,#0
    LEA A1,cepl_editor_data_page_goal_valid
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_ti_nlen
    MOV [A1],R0
    MOV R0,#0
    MOV [A3+4],R0
cepl_editor_while_begin_405:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_406
    LEA A0,cepl_editor_array_textbuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_409
    JMP cepl_editor_if_else_407
cepl_editor_eq_true_409:
    LEA A0,cepl_editor_array_ti_normal
    LEA A1,cepl_editor_data_ti_nlen
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,#10
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_editor_data_ti_nlen
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    JMP cepl_editor_if_end_408
cepl_editor_if_else_407:
    MOV R0,[A3+8]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_412
    JMP cepl_editor_if_else_410
cepl_editor_eq_true_412:
    MOV R2,#0
cepl_editor_count_begin_413:
    MOV R0,R2
    MOV R1,#4
    LT R0,R1
    JZ R0,cepl_editor_count_end_414
    MOV [A3+12],R2
    LEA A0,cepl_editor_array_ti_normal
    LEA A1,cepl_editor_data_ti_nlen
    MOV R1,[A1]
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
    LEA A0,cepl_editor_data_ti_nlen
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R2,[A3+12]
    ADD R2,#1
    JMP cepl_editor_count_begin_413
cepl_editor_count_end_414:
    MOV [A3+12],R2
    JMP cepl_editor_if_end_411
cepl_editor_if_else_410:
    MOV R0,[A3+8]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_editor_if_else_415
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_418
    JMP cepl_editor_if_end_417
cepl_editor_eq_true_418:
    LEA A0,cepl_editor_array_ti_normal
    LEA A1,cepl_editor_data_ti_nlen
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,#10
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_editor_data_ti_nlen
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_417:
    JMP cepl_editor_if_end_416
cepl_editor_if_else_415:
    MOV R0,[A3+8]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_editor_if_end_419
    LEA A0,cepl_editor_array_ti_normal
    LEA A1,cepl_editor_data_ti_nlen
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A3+8]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_editor_data_ti_nlen
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_editor_if_end_419:
cepl_editor_if_end_416:
cepl_editor_if_end_411:
cepl_editor_if_end_408:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_405
cepl_editor_while_end_406:
    LEA A0,cepl_editor_data_ti_nlen
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_421
    JMP cepl_editor_if_end_420
cepl_editor_eq_zero_true_421:
    JMP cepl_editor_fn_insert_text_return_27
cepl_editor_if_end_420:
    LEA A0,cepl_editor_data_ti_nlen
    MOV R0,[A0]
    LEA A0,cepl_editor_array_ti_normal
    CALL A2,cepl_editor_fn_ti_insert
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_423
    JMP cepl_editor_if_end_422
cepl_editor_eq_true_423:
    CALL A2,cepl_editor_fn_update_view
cepl_editor_if_end_422:
cepl_editor_fn_insert_text_return_27:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_editor_fn_valid_type:
    ADD A3,#-16
    MOV R0,#0
    MOV [A3],R0
    MOV R0,#5
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_editor_array_mimebuf
    MOV R0,#0
    MOV R3,#64
cepl_editor_text_len_pair_426:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_editor_text_len_done_425
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_editor_text_len_done_425
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_editor_text_len_424
    JMP cepl_editor_text_len_pair_426
cepl_editor_text_len_424:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_editor_text_len_done_425
    ADD R0,#1
    ADD A0,#1
    JMP cepl_editor_text_len_424
cepl_editor_text_len_done_425:
    MOV [A3],R0
    MOV R0,[A3]
    MOV R1,#6
    LT R0,R1
    JZ R0,cepl_editor_if_end_427
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_28
cepl_editor_if_end_427:
    LEA A0,cepl_editor_array_mimebuf
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#116
    SUB R0,R1
    JZ R0,cepl_editor_if_end_428
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_28
cepl_editor_if_end_428:
    LEA A0,cepl_editor_array_mimebuf
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#101
    SUB R0,R1
    JZ R0,cepl_editor_if_end_429
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_28
cepl_editor_if_end_429:
    LEA A0,cepl_editor_array_mimebuf
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#120
    SUB R0,R1
    JZ R0,cepl_editor_if_end_430
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_28
cepl_editor_if_end_430:
    LEA A0,cepl_editor_array_mimebuf
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#116
    SUB R0,R1
    JZ R0,cepl_editor_if_end_431
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_28
cepl_editor_if_end_431:
    LEA A0,cepl_editor_array_mimebuf
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#47
    SUB R0,R1
    JZ R0,cepl_editor_if_end_432
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_28
cepl_editor_if_end_432:
cepl_editor_while_begin_433:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_editor_while_end_434
    LEA A0,cepl_editor_array_mimebuf
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,[A3+8]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_435
    MOV R0,#122
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_436
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_436:
cepl_editor_if_end_435:
    MOV R0,[A3+8]
    MOV R1,#48
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_437
    MOV R0,#57
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_438
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_438:
cepl_editor_if_end_437:
    MOV R0,[A3+4]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_440
    JMP cepl_editor_if_end_439
cepl_editor_eq_true_440:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_442
    JMP cepl_editor_if_end_441
cepl_editor_eq_zero_true_442:
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_28
cepl_editor_if_end_441:
cepl_editor_if_end_439:
    MOV R0,[A3+8]
    MOV R1,#46
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_444
    JMP cepl_editor_if_end_443
cepl_editor_eq_true_444:
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_443:
    MOV R0,[A3+8]
    MOV R1,#45
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_446
    JMP cepl_editor_if_end_445
cepl_editor_eq_true_446:
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_445:
    MOV R0,[A3+8]
    MOV R1,#43
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_448
    JMP cepl_editor_if_end_447
cepl_editor_eq_true_448:
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_447:
    MOV R0,[A3+8]
    MOV R1,#95
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_450
    JMP cepl_editor_if_end_449
cepl_editor_eq_true_450:
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_449:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_452
    JMP cepl_editor_if_end_451
cepl_editor_eq_zero_true_452:
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_28
cepl_editor_if_end_451:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_433
cepl_editor_while_end_434:
    MOV R0,#1
cepl_editor_fn_valid_type_return_28:
    ADD A3,#16
    RET A2
cepl_editor_fn_check_metadata:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    LEA A0,cepl_editor_data_resource_id
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_454
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_455
cepl_editor_u32_eq_zero_454:
    MOV R0,#1
cepl_editor_u32_eq_done_455:
    JZ R0,cepl_editor_if_end_453
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_453:
    LEA A0,cepl_editor_array_mimebuf
    LEA A1,cepl_editor_str_26
    MOV R3,#129
    JZ R3,cepl_editor_text_copy_trunc_459
cepl_editor_text_copy_456:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_editor_text_copy_last_457
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_editor_text_copy_fit_458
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
    JMP cepl_editor_text_copy_456
cepl_editor_text_copy_last_457:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_editor_text_copy_fit_458
    JMP cepl_editor_text_copy_trunc_459
cepl_editor_text_copy_fit_458:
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
    JMP cepl_editor_text_copy_done_460
cepl_editor_text_copy_trunc_459:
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
cepl_editor_text_copy_done_460:
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    ADD A3,#-8
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_editor_str_27
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET A0 A1
    ADD A3,#8
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_461
    LEA A0,cepl_editor_str_28
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_462
    JMP A1
cepl_editor_abi_after_462:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_461:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_463
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_463:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_466
    JMP cepl_editor_if_else_464
cepl_editor_eq_zero_true_466:
    MOV R0,#129
    LEA A0,cepl_editor_array_mimebuf
    FILE META_TEXT A0 R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_468
    JMP cepl_editor_if_end_467
cepl_editor_eq_true_468:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_467:
    CALL A2,cepl_editor_fn_valid_type
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_469
    LEA A0,cepl_editor_str_29
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_470
    JMP A1
cepl_editor_abi_after_470:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_469:
    JMP cepl_editor_if_end_465
cepl_editor_if_else_464:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_if_end_471
    LEA A0,cepl_editor_str_30
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_472
    JMP A1
cepl_editor_abi_after_472:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_471:
cepl_editor_if_end_465:
    ADD A3,#-8
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_editor_str_31
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET A0 A1
    ADD A3,#8
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_473
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_473:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_474
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_474:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_477
    JMP cepl_editor_if_else_475
cepl_editor_eq_zero_true_477:
    LEA A0,cepl_editor_str_32
    FILE META_EQUALS A0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_478
    LEA A0,cepl_editor_str_33
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_479
    JMP A1
cepl_editor_abi_after_479:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_478:
    JMP cepl_editor_if_end_476
cepl_editor_if_else_475:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_if_end_480
    LEA A0,cepl_editor_str_30
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_481
    JMP A1
cepl_editor_abi_after_481:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_29
cepl_editor_if_end_480:
cepl_editor_if_end_476:
    MOV R0,#1
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
cepl_editor_fn_check_metadata_return_29:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_defaults:
    ADD A3,#-32
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    FILE NAME_GET A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_482
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_482:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_483
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_483:
    MOV R0,#161
    LEA A0,cepl_editor_array_namebuf
    FILE NAME_DATA A0 R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_485
    JMP cepl_editor_if_end_484
cepl_editor_eq_true_485:
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_484:
    LEA A0,cepl_editor_array_namebuf
    LEA A1,cepl_editor_data_filename
    MOV [A1],A0
    LEA A1,cepl_editor_data_filename
    MOV A0,[A1]
    RESOURCESAVE NAME A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_486
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_486:
    LEA A0,cepl_editor_array_desc_buf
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
    ADD A3,#-8
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_editor_str_34
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    FILE META_GET A0 A1
    ADD A3,#8
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_487
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_487:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_488
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_488:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_491
    JMP cepl_editor_if_else_489
cepl_editor_eq_zero_true_491:
    MOV R0,#129
    LEA A0,cepl_editor_array_desc_buf
    FILE META_TEXT A0 R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_493
    JMP cepl_editor_if_end_492
cepl_editor_eq_true_493:
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_492:
    JMP cepl_editor_if_end_490
cepl_editor_if_else_489:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_if_end_494
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_494:
cepl_editor_if_end_490:
    LEA A0,cepl_editor_array_rbuf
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
    LEA A0,cepl_editor_array_rbuf
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
cepl_editor_while_begin_495:
    LEA A0,cepl_editor_data_more
    MOV R0,[A0]
    JZ R0,cepl_editor_while_end_496
    ADD A3,#-12
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV R3,#1
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#32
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
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_497
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_497:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_498
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_498:
    FILE SUBJECT_COUNT
    MOV [A3+4],R0
    FILE SUBJECT_MORE
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
    MOV R0,[A3+4]
    JZ R0,cepl_editor_eq_zero_true_501
    JMP cepl_editor_if_else_499
cepl_editor_eq_zero_true_501:
    LEA A0,cepl_editor_data_more
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_502
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_502:
    JMP cepl_editor_if_end_500
cepl_editor_if_else_499:
    MOV R0,#0
    MOV R1,#192
    LEA A0,cepl_editor_array_rbuf
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_504
    JMP cepl_editor_if_end_503
cepl_editor_eq_true_504:
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_503:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_if_end_505
    LEA A0,cepl_editor_array_sub_buf
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R0,#44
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
cepl_editor_if_end_505:
    MOV R0,#0
    MOV [A3+8],R0
cepl_editor_while_begin_506:
    MOV R0,[A3+8]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_editor_while_end_507
    LEA A0,cepl_editor_array_rbuf
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#44
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_509
    JMP cepl_editor_if_end_508
cepl_editor_eq_true_509:
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_508:
    MOV R0,[A3+12]
    MOV R1,#248
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_510
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_30
cepl_editor_if_end_510:
    LEA A0,cepl_editor_array_sub_buf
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
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_506
cepl_editor_while_end_507:
cepl_editor_if_end_500:
    JMP cepl_editor_while_begin_495
cepl_editor_while_end_496:
    LEA A0,cepl_editor_array_sub_buf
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
    LEA A0,cepl_editor_array_desc_buf
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    LEA A0,cepl_editor_array_sub_buf
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    RESOURCESAVE SUGGEST A0 A1
    ADD A3,#8
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
cepl_editor_fn_defaults_return_30:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_editor_fn_save_doc:
    ADD A3,#-28
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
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
    MOV R0,#0
    MOV [A3+24],R0
    FILE INFLIGHT
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_editor_if_end_511
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_511:
    LEA A0,cepl_editor_data_resource_id
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_513
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_514
cepl_editor_u32_eq_zero_513:
    MOV R0,#0
cepl_editor_u32_eq_done_514:
    JZ R0,cepl_editor_if_end_512
    MOV R0,[A3+4]
    JZ R0,cepl_editor_eq_zero_true_516
    JMP cepl_editor_if_end_515
cepl_editor_eq_zero_true_516:
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_518
    JMP cepl_editor_if_end_517
cepl_editor_eq_zero_true_518:
    MOV R0,#0
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_517:
cepl_editor_if_end_515:
cepl_editor_if_end_512:
    LEA A0,cepl_editor_array_mimebuf
    LEA A1,cepl_editor_data_doc_type
    MOV [A1],A0
    ADD A3,#-8
    LEA A1,cepl_editor_data_doc_type
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_editor_str_32
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    RESOURCESAVE CONFIG A0 A1
    ADD A3,#8
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_519
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_519:
    LEA A0,cepl_editor_data_resource_id
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_521
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_522
cepl_editor_u32_eq_zero_521:
    MOV R0,#0
cepl_editor_u32_eq_done_522:
    JZ R0,cepl_editor_if_end_520
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    RESOURCESAVE REVISION A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_523
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_523:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_525
    JMP cepl_editor_if_end_524
cepl_editor_eq_true_525:
    CALL A2,cepl_editor_fn_defaults
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_526
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_526:
cepl_editor_if_end_524:
cepl_editor_if_end_520:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_doclen
    MOV A0,[A1]
    RESOURCESAVE BEGIN_SAVE A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_527
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_527:
cepl_editor_while_begin_528:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_530
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_531
cepl_editor_u32_lt_heq_530:
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_531:
    JZ R0,cepl_editor_while_end_529
    LEA A1,cepl_editor_data_doclen
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#16
    ADD A3,#-4
    MOV R1,[A3+12]
    MOV R2,[A3+14]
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
    MOV R0,#192
    MOV [A3+12],R0
    MOV R0,[A3+16]
    MOV R1,[A3+18]
    MOV R2,#192
    MOV R3,#0
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_533
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_534
cepl_editor_u32_lt_heq_533:
    MOV R2,#192
    MOV R3,#0
    LT R0,R2
cepl_editor_u32_lt_done_534:
    JZ R0,cepl_editor_if_end_532
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    MOV [A3+12],R0
cepl_editor_if_end_532:
    ADD A3,#-16
    MOV R3,#0
    MOV A2,A3
    MOV [A2],R3
    LEA A0,cepl_editor_array_rbuf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV R3,[A3+28]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV A1,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R1,[A2]
    TEXTINPUT READ R0 A0 A1 R1
    ADD A3,#16
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_535
    RESOURCESAVE ABORT_SAVE
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_535:
    MOV R0,[A3+12]
    LEA A0,cepl_editor_array_rbuf
    RESOURCESAVE APPEND A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_536
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_536:
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_537
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_538
cepl_editor_addr_u16_low_537:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_538:
    MOV [A1],A0
    JMP cepl_editor_while_begin_528
cepl_editor_while_end_529:
    RESOURCESAVE FINISH
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,[A3+20]
    MOV R1,[A3+22]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_540
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_541
cepl_editor_u32_eq_zero_540:
    MOV R0,#1
cepl_editor_u32_eq_done_541:
    JZ R0,cepl_editor_if_end_539
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_31
cepl_editor_if_end_539:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    LEA A1,cepl_editor_data_resource_id
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_editor_data_session_saved
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_dirty
    MOV [A1],R0
    MOV R0,#0
cepl_editor_fn_save_doc_return_31:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_editor_fn_do_save:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,[A3+4]
    MOV [A3+12],R0
    LEA A0,cepl_editor_data_resource_id
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_543
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_544
cepl_editor_u32_eq_zero_543:
    MOV R0,#1
cepl_editor_u32_eq_done_544:
    JZ R0,cepl_editor_if_end_542
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_542:
    MOV R0,#0
    LEA A1,cepl_editor_data_exit_armed
    MOV [A1],R0
    MOV R0,[A3+4]
    CALL A2,cepl_editor_fn_save_doc
    MOV [A3+8],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
    MOV R0,[A3+8]
    MOV R1,#512
    SUB R0,R1
    JZ R0,cepl_editor_if_end_545
    MOV R0,#2
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_session_save_error
    MOV [A1],R0
    MOV R0,[A3+8]
    JZ R0,cepl_editor_eq_zero_true_547
    JMP cepl_editor_if_end_546
cepl_editor_eq_zero_true_547:
    MOV R0,#1
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_session_save_error
    MOV [A1],R0
cepl_editor_if_end_546:
cepl_editor_if_end_545:
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_550
    JMP cepl_editor_if_else_548
cepl_editor_eq_true_550:
    CALL A2,cepl_editor_fn_first_draw
    JMP cepl_editor_if_end_549
cepl_editor_if_else_548:
    CALL A2,cepl_editor_fn_update_view
cepl_editor_if_end_549:
cepl_editor_fn_do_save_return_32:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_editor_fn_on_key:
    ADD A3,#-4
    MOV [A3],A2
    INPUT KEY
    LEA A1,cepl_editor_data_key
    MOV [A1],R0
    CALL A2,cepl_editor_fn_snapshot
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#75
    SUB R0,R1
    JZ R0,cepl_editor_if_end_551
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_editor_if_end_552
    MOV R0,#0
    LEA A1,cepl_editor_data_page_goal_valid
    MOV [A1],R0
cepl_editor_if_end_552:
cepl_editor_if_end_551:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#59
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_554
    JMP cepl_editor_if_end_553
cepl_editor_eq_true_554:
    MOV R0,#0
    CALL A2,cepl_editor_fn_do_save
    JMP cepl_editor_fn_on_key_return_33
cepl_editor_if_end_553:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#60
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_556
    JMP cepl_editor_if_end_555
cepl_editor_eq_true_556:
    MOV R0,#1
    CALL A2,cepl_editor_fn_do_save
    JMP cepl_editor_fn_on_key_return_33
cepl_editor_if_end_555:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#22
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_558
    JMP cepl_editor_if_end_557
cepl_editor_eq_true_558:
    MOV R0,#224
    INPUT DOWN R0
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_561
    JMP cepl_editor_if_else_559
cepl_editor_eq_zero_true_561:
    MOV R0,#228
    INPUT DOWN R0
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    JMP cepl_editor_if_pair_end_560
cepl_editor_if_else_559:
    MOV R0,#0
    CALL A2,cepl_editor_fn_do_save
    JMP cepl_editor_fn_on_key_return_33
cepl_editor_if_pair_end_560:
cepl_editor_if_end_557:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#41
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_563
    JMP cepl_editor_if_end_562
cepl_editor_eq_true_563:
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_566
    JMP cepl_editor_if_else_564
cepl_editor_eq_zero_true_566:
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    JMP cepl_editor_if_end_565
cepl_editor_if_else_564:
    LEA A0,cepl_editor_data_exit_armed
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_569
    JMP cepl_editor_if_else_567
cepl_editor_eq_true_569:
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    JMP cepl_editor_if_end_568
cepl_editor_if_else_567:
    MOV R0,#1
    LEA A1,cepl_editor_data_exit_armed
    MOV [A1],R0
    CALL A2,cepl_editor_fn_update_view
cepl_editor_if_end_568:
cepl_editor_if_end_565:
    JMP cepl_editor_fn_on_key_return_33
cepl_editor_if_end_562:
    MOV R0,#0
    LEA A1,cepl_editor_data_exit_armed
    MOV [A1],R0
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_571
    JMP cepl_editor_if_end_570
cepl_editor_eq_true_571:
    MOV R0,#0
    TEXTINPUT LEFT R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_570:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_573
    JMP cepl_editor_if_end_572
cepl_editor_eq_true_573:
    MOV R0,#0
    TEXTINPUT RIGHT R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_572:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_575
    JMP cepl_editor_if_end_574
cepl_editor_eq_true_575:
    MOV R0,#0
    TEXTINPUT UP R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_574:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_577
    JMP cepl_editor_if_end_576
cepl_editor_eq_true_577:
    MOV R0,#0
    TEXTINPUT DOWN R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_576:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#75
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_579
    JMP cepl_editor_if_end_578
cepl_editor_eq_true_579:
    MOV R0,#0
    CALL A2,cepl_editor_fn_page_move
cepl_editor_if_end_578:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_581
    JMP cepl_editor_if_end_580
cepl_editor_eq_true_581:
    MOV R0,#1
    CALL A2,cepl_editor_fn_page_move
cepl_editor_if_end_580:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#74
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_583
    JMP cepl_editor_if_end_582
cepl_editor_eq_true_583:
    MOV R0,#0
    TEXTINPUT LINE_HOME R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_582:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#77
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_585
    JMP cepl_editor_if_end_584
cepl_editor_eq_true_585:
    MOV R0,#0
    TEXTINPUT LINE_END R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_584:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#42
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_587
    JMP cepl_editor_if_end_586
cepl_editor_eq_true_587:
    LEA A0,cepl_editor_data_pos
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_589
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_590
cepl_editor_u32_eq_zero_589:
    MOV R0,#0
cepl_editor_u32_eq_done_590:
    JZ R0,cepl_editor_if_end_588
    LEA A1,cepl_editor_data_pos
    MOV A0,[A1]
    LEA A1,cepl_editor_data_sourceptr
    MOV [A1],A0
    LEA A1,cepl_editor_data_sourceptr
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    LEA A1,cepl_editor_data_sourceptr
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_get
    LEA A1,cepl_editor_data_b
    MOV [A1],R0
    LEA A0,cepl_editor_data_b
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_593
    JMP cepl_editor_if_else_591
cepl_editor_eq_true_593:
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
    LEA A1,cepl_editor_data_paint_start
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    JMP cepl_editor_if_end_592
cepl_editor_if_else_591:
    MOV R0,#3
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_paint_erase
    MOV [A1],R0
    LEA A1,cepl_editor_data_cur_col
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_col
    MOV [A1],A0
    LEA A1,cepl_editor_data_paint_col
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
cepl_editor_if_end_592:
    MOV R0,#5
    CALL A2,cepl_editor_fn_ti_erase
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_594
    MOV R0,#0
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_594:
cepl_editor_if_end_588:
cepl_editor_if_end_586:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#76
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_596
    JMP cepl_editor_if_end_595
cepl_editor_eq_true_596:
    LEA A0,cepl_editor_data_pos
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_598
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_599
cepl_editor_u32_lt_heq_598:
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_599:
    JZ R0,cepl_editor_if_end_597
    LEA A1,cepl_editor_data_pos
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_get
    LEA A1,cepl_editor_data_b
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_paint_erase
    MOV [A1],R0
    LEA A0,cepl_editor_data_b
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_601
    JMP cepl_editor_if_end_600
cepl_editor_eq_true_601:
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_paint_erase
    MOV [A1],R0
cepl_editor_if_end_600:
    MOV R0,#6
    CALL A2,cepl_editor_fn_ti_erase
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_602
    MOV R0,#0
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_602:
cepl_editor_if_end_597:
cepl_editor_if_end_595:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_604
    JMP cepl_editor_if_end_603
cepl_editor_eq_true_604:
    MOV R0,#1
    LEA A0,cepl_editor_array_ti_lf
    CALL A2,cepl_editor_fn_ti_insert
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_606
    JMP cepl_editor_if_end_605
cepl_editor_eq_true_606:
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_605:
cepl_editor_if_end_603:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#43
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_608
    JMP cepl_editor_if_end_607
cepl_editor_eq_true_608:
    MOV R0,#4
    LEA A0,cepl_editor_array_ti_spaces
    CALL A2,cepl_editor_fn_ti_insert
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_610
    JMP cepl_editor_if_end_609
cepl_editor_eq_true_610:
    MOV R0,#3
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_609:
cepl_editor_if_end_607:
    CALL A2,cepl_editor_fn_sync_doc
    CALL A2,cepl_editor_fn_update_view
cepl_editor_fn_on_key_return_33:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_get_profile:
    ADD A3,#-4
    MOV [A3],A2
    TERMINAL FORGET
    TERMINAL QUERY_UI
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_612
    JMP cepl_editor_if_end_611
cepl_editor_eq_zero_true_612:
    TERMINAL COLUMNS
    LEA A1,cepl_editor_data_wcol
    MOV [A1],R0
    TERMINAL ROWS
    LEA A1,cepl_editor_data_wrow
    MOV [A1],R0
cepl_editor_if_end_611:
cepl_editor_fn_get_profile_return_34:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_ui_loop:
    ADD A3,#-4
    MOV [A3],A2
    INPUT RESET
    MOV R0,#0
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_exit_armed
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_dirty
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_editor_data_topline
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_editor_data_leftcol
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_editor_data_page_goal_valid
    MOV [A1],R0
    LEA A0,cepl_editor_data_host_ready
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_614
    JMP cepl_editor_if_end_613
cepl_editor_eq_zero_true_614:
    CALL A2,cepl_editor_fn_get_profile
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_615
    LEA A0,cepl_editor_str_35
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_616
    JMP A1
cepl_editor_abi_after_616:
    MOV R0,#401
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_ui_loop_return_35
cepl_editor_if_end_615:
cepl_editor_if_end_613:
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    MOV R1,#40
    LT R0,R1
    JZ R0,cepl_editor_if_end_617
    LEA A0,cepl_editor_str_36
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_618
    JMP A1
cepl_editor_abi_after_618:
    MOV R0,#402
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_ui_loop_return_35
cepl_editor_if_end_617:
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    MOV R1,#7
    LT R0,R1
    JZ R0,cepl_editor_if_end_619
    LEA A0,cepl_editor_str_37
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_620
    JMP A1
cepl_editor_abi_after_620:
    MOV R0,#403
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_ui_loop_return_35
cepl_editor_if_end_619:
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    LEA A1,cepl_editor_data_width
    MOV [A1],R0
    LEA A0,cepl_editor_data_width
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    LEA A1,cepl_editor_data_body_rows
    MOV [A1],R0
    LEA A0,cepl_editor_data_body_rows
    MOV R0,[A0]
    ADD R0,#-2
    MOV [A0],R0
    MOV R0,#9
    MOV R1,#1
    MOV R2,#2
    MOV R3,#2
    LT R3,R2
    JZ R3,cepl_editor_event_bounded_621
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_editor_event_done_622
cepl_editor_event_bounded_621:
    LEA A0,cepl_editor_array_ti_view
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_editor_abi_after_623
    JMP A1
cepl_editor_abi_after_623:
cepl_editor_event_done_622:
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R2
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_624
    MOV R0,#404
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_ui_loop_return_35
cepl_editor_if_end_624:
    CALL A2,cepl_editor_fn_first_draw
cepl_editor_while_begin_625:
    LEA A0,cepl_editor_data_stop
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_627
    JMP cepl_editor_while_end_626
cepl_editor_eq_zero_true_627:
    MOV R0,#255
    LEA A0,cepl_editor_array_events
    TERMINAL POLL_UI A0 R0
    LEA A1,cepl_editor_data_len
    MOV [A1],R0
    LEA A0,cepl_editor_data_len
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_630
    JMP cepl_editor_if_else_628
cepl_editor_eq_true_630:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_editor_event_bounded_631
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_editor_event_done_632
cepl_editor_event_bounded_631:
    LEA A0,cepl_editor_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_editor_abi_after_633
    JMP A1
cepl_editor_abi_after_633:
cepl_editor_event_done_632:
    LEA A1,cepl_editor_data_ep
    MOV [A1],R0
    LEA A1,cepl_editor_data_op
    MOV [A1],R1
    LEA A1,cepl_editor_data_len
    MOV [A1],R3
    LEA A1,cepl_editor_data_io
    MOV [A1],R2
    JMP cepl_editor_if_end_629
cepl_editor_if_else_628:
    MOV R0,#0
    LEA A1,cepl_editor_data_io
    MOV [A1],R0
    TERMINAL UI_ENDPOINT
    LEA A1,cepl_editor_data_ep
    MOV [A1],R0
    TERMINAL UI_OPCODE
    LEA A1,cepl_editor_data_op
    MOV [A1],R0
cepl_editor_if_end_629:
    LEA A0,cepl_editor_data_io
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_634
    LEA A0,cepl_editor_data_io
    MOV R0,[A0]
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    JMP cepl_editor_if_end_635
cepl_editor_if_else_634:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_638
    JMP cepl_editor_if_else_636
cepl_editor_eq_zero_true_638:
    LEA A0,cepl_editor_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_640
    JMP cepl_editor_if_end_639
cepl_editor_eq_true_640:
    MOV R0,#301
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
cepl_editor_if_end_639:
    JMP cepl_editor_if_end_637
cepl_editor_if_else_636:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_643
    JMP cepl_editor_if_else_641
cepl_editor_eq_true_643:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    LEA A0,cepl_editor_data_op
    MOV R1,[A0]
    LEA A0,cepl_editor_data_len
    MOV R2,[A0]
    LEA A0,cepl_editor_array_events
    INPUT DECODE R0 R1 A0 R2
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_645
    JMP cepl_editor_if_end_644
cepl_editor_eq_zero_true_645:
    INPUT KIND
    LEA A1,cepl_editor_data_kind
    MOV [A1],R0
    LEA A0,cepl_editor_data_kind
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_647
    JMP cepl_editor_if_end_646
cepl_editor_eq_true_647:
    CALL A2,cepl_editor_fn_on_key
cepl_editor_if_end_646:
cepl_editor_if_end_644:
    JMP cepl_editor_if_end_642
cepl_editor_if_else_641:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_650
    JMP cepl_editor_if_else_648
cepl_editor_eq_true_650:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    LEA A0,cepl_editor_data_op
    MOV R1,[A0]
    LEA A0,cepl_editor_data_len
    MOV R2,[A0]
    LEA A0,cepl_editor_array_events
    INPUT DECODE R0 R1 A0 R2
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_652
    JMP cepl_editor_if_end_651
cepl_editor_eq_zero_true_652:
    INPUT KIND
    LEA A1,cepl_editor_data_kind
    MOV [A1],R0
    LEA A0,cepl_editor_data_kind
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_654
    JMP cepl_editor_if_end_653
cepl_editor_eq_true_654:
    CALL A2,cepl_editor_fn_insert_text
cepl_editor_if_end_653:
cepl_editor_if_end_651:
    JMP cepl_editor_if_end_649
cepl_editor_if_else_648:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    LEA A0,cepl_editor_data_op
    MOV R1,[A0]
    LEA A0,cepl_editor_data_len
    MOV R2,[A0]
    LEA A0,cepl_editor_array_events
    FILE ACCEPT A0 R0 R1 R2
    LEA A1,cepl_editor_data_accepted
    MOV [A1],R0
cepl_editor_if_end_649:
cepl_editor_if_end_642:
cepl_editor_if_end_637:
cepl_editor_if_end_635:
    JMP cepl_editor_while_begin_625
cepl_editor_while_end_626:
    MOV R0,#65535
    MOV R1,#65535
    TERMINAL COLORS R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    TERMINAL CLEAR
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV R0,#0
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV R0,#1
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_fn_ui_loop_return_35:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_edit:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_session_saved
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_session_save_error
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    CALL A2,cepl_editor_fn_cleanup
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_655
    LEA A0,cepl_editor_str_38
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_656
    JMP A1
cepl_editor_abi_after_656:
    JMP cepl_editor_fn_edit_return_36
cepl_editor_if_end_655:
    CALL A2,cepl_editor_fn_doc_init
    LEA A0,cepl_editor_data_doc_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_657
    JMP cepl_editor_fn_edit_return_36
cepl_editor_if_end_657:
    CALL A2,cepl_editor_fn_load_doc
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_658
    CALL A2,cepl_editor_fn_cleanup
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_edit_return_36
cepl_editor_if_end_658:
    CALL A2,cepl_editor_fn_cleanup
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_659
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_edit_return_36
cepl_editor_if_end_659:
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_660
    LEA A0,cepl_editor_str_38
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_661
    JMP A1
cepl_editor_abi_after_661:
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_edit_return_36
cepl_editor_if_end_660:
    CALL A2,cepl_editor_fn_ui_loop
    CALL A2,cepl_editor_fn_cleanup
    CALL A2,cepl_editor_fn_doc_release
    LEA A0,cepl_editor_data_failed
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_662
    LEA A0,cepl_editor_str_39
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_664
    JMP A1
cepl_editor_abi_after_664:
    MOV R1,#10
    LEA A0,cepl_editor_data_failed
    MOV R0,[A0]
    MOV A1,#ABI_PRINT16
    LEA A2,cepl_editor_abi_after_665
    JMP A1
cepl_editor_abi_after_665:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_666
    JMP A1
cepl_editor_abi_after_666:
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    JMP cepl_editor_if_end_663
cepl_editor_if_else_662:
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_667
    LEA A0,cepl_editor_str_40
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_669
    JMP A1
cepl_editor_abi_after_669:
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    JMP cepl_editor_if_end_668
cepl_editor_if_else_667:
    LEA A0,cepl_editor_data_session_save_error
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_670
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    JMP cepl_editor_if_end_671
cepl_editor_if_else_670:
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_672
    MOV R0,#3
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    JMP cepl_editor_if_end_673
cepl_editor_if_else_672:
    MOV R0,#2
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    LEA A0,cepl_editor_data_session_saved
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_674
    MOV R0,#1
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
cepl_editor_if_end_674:
cepl_editor_if_end_673:
cepl_editor_if_end_671:
    LEA A0,cepl_editor_str_41
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_675
    JMP A1
cepl_editor_abi_after_675:
    MOV R1,#10
    LEA A0,cepl_editor_data_ti_edit_count
    MOV R0,[A0]
    MOV A1,#ABI_PRINT16
    LEA A2,cepl_editor_abi_after_676
    JMP A1
cepl_editor_abi_after_676:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_677
    JMP A1
cepl_editor_abi_after_677:
    LEA A0,cepl_editor_data_resource_id
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_679
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_680
cepl_editor_u32_eq_zero_679:
    MOV R0,#0
cepl_editor_u32_eq_done_680:
    JZ R0,cepl_editor_if_end_678
    LEA A0,cepl_editor_str_42
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_681
    JMP A1
cepl_editor_abi_after_681:
    MOV R1,#10
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_editor_abi_after_682
    JMP A1
cepl_editor_abi_after_682:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_683
    JMP A1
cepl_editor_abi_after_683:
cepl_editor_if_end_678:
    LEA A0,cepl_editor_str_43
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_684
    JMP A1
cepl_editor_abi_after_684:
cepl_editor_if_end_668:
cepl_editor_if_end_663:
cepl_editor_fn_edit_return_36:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_browse:
    ADD A3,#-8
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    LEA A0,cepl_editor_str_44
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_open_by_id
    MOV [A1],R0
    CALL A2,cepl_editor_fn_get_profile
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_685
    LEA A0,cepl_editor_str_45
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_686
    JMP A1
cepl_editor_abi_after_686:
    JMP cepl_editor_fn_browse_return_37
cepl_editor_if_end_685:
    MOV R0,#1
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    LEA A0,cepl_editor_data_wrow
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    RESOURCESELECT PICK_HOST A0 R0 R1
    LEA A1,cepl_editor_data_picked_id
    MOV [A1],A0
    RESOURCESELECT LAST_STATUS
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
cepl_editor_while_begin_687:
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_689
    JMP cepl_editor_while_end_688
cepl_editor_eq_true_689:
    LEA A0,cepl_editor_data_picked_id
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_691
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_692
cepl_editor_u32_eq_zero_691:
    MOV R0,#1
cepl_editor_u32_eq_done_692:
    JZ R0,cepl_editor_if_end_690
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    JMP cepl_editor_fn_browse_return_37
cepl_editor_if_end_690:
    LEA A1,cepl_editor_data_picked_id
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_open_resource
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_694
    JMP cepl_editor_if_end_693
cepl_editor_eq_true_694:
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    JMP cepl_editor_fn_browse_return_37
cepl_editor_if_end_693:
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    MOV R1,#80
    LT R0,R1
    JZ R0,cepl_editor_if_end_695
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    JMP cepl_editor_fn_browse_return_37
cepl_editor_if_end_695:
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    MOV R1,#30
    LT R0,R1
    JZ R0,cepl_editor_if_end_696
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    JMP cepl_editor_fn_browse_return_37
cepl_editor_if_end_696:
    LEA A0,cepl_editor_data_session_saved
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_699
    JMP cepl_editor_if_else_697
cepl_editor_eq_true_699:
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    RESOURCESELECT REFRESH A0
    LEA A1,cepl_editor_data_picked_id
    MOV [A1],A0
    JMP cepl_editor_if_end_698
cepl_editor_if_else_697:
    RESOURCESELECT RESUME
    LEA A1,cepl_editor_data_picked_id
    MOV [A1],A0
cepl_editor_if_end_698:
    RESOURCESELECT LAST_STATUS
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
    JMP cepl_editor_while_begin_687
cepl_editor_while_end_688:
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_701
    JMP cepl_editor_if_end_700
cepl_editor_eq_true_701:
    LEA A0,cepl_editor_str_46
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_702
    JMP A1
cepl_editor_abi_after_702:
cepl_editor_if_end_700:
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_704
    JMP cepl_editor_if_end_703
cepl_editor_eq_true_704:
    LEA A0,cepl_editor_str_47
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_705
    JMP A1
cepl_editor_abi_after_705:
cepl_editor_if_end_703:
cepl_editor_fn_browse_return_37:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_new_typed:
    ADD A3,#-8
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    LEA A1,cepl_editor_data_open_by_id
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_editor_data_resource_id
    MOV [A1],A0
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    LEA A0,cepl_editor_array_mimebuf
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#129
    JZ R3,cepl_editor_text_copy_trunc_709
cepl_editor_text_copy_706:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_editor_text_copy_last_707
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_editor_text_copy_fit_708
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
    JMP cepl_editor_text_copy_706
cepl_editor_text_copy_last_707:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_editor_text_copy_fit_708
    JMP cepl_editor_text_copy_trunc_709
cepl_editor_text_copy_fit_708:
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
    JMP cepl_editor_text_copy_done_710
cepl_editor_text_copy_trunc_709:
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
cepl_editor_text_copy_done_710:
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_711
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
    JMP cepl_editor_fn_new_typed_return_38
cepl_editor_if_end_711:
    CALL A2,cepl_editor_fn_valid_type
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_712
    LEA A0,cepl_editor_str_29
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_713
    JMP A1
cepl_editor_abi_after_713:
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
    JMP cepl_editor_fn_new_typed_return_38
cepl_editor_if_end_712:
    CALL A2,cepl_editor_fn_edit
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
cepl_editor_fn_new_typed_return_38:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_new_resource:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_str_26
    CALL A2,cepl_editor_fn_new_typed
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
cepl_editor_fn_new_resource_return_39:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_open_id:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    CALL A2,cepl_editor_fn_get_profile
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_714
    LEA A0,cepl_editor_str_45
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_715
    JMP A1
cepl_editor_abi_after_715:
    JMP cepl_editor_fn_open_id_return_40
cepl_editor_if_end_714:
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    MOV R1,#80
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_716
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    MOV R1,#30
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_717
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    LEA A0,cepl_editor_data_wrow
    MOV R1,[A0]
    RESOURCESELECT ID_HOST R0 R1
    LEA A1,cepl_editor_data_picked_id
    MOV [A1],A0
    RESOURCESELECT LAST_STATUS
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_719
    JMP cepl_editor_if_end_718
cepl_editor_eq_true_719:
    MOV R0,#1
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    LEA A1,cepl_editor_data_picked_id
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_open_resource
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
cepl_editor_if_end_718:
    JMP cepl_editor_fn_open_id_return_40
cepl_editor_if_end_717:
cepl_editor_if_end_716:
    LEA A0,cepl_editor_str_48
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_720
    JMP A1
cepl_editor_abi_after_720:
    ADD A3,#-8
    MOV R0,#0
    MOV [A3],R0
    MOV [A3+4],R0
cepl_editor_read_loop_721:
    MOV A1,#ABI_GETC
    LEA A2,cepl_editor_abi_after_727
    JMP A1
cepl_editor_abi_after_727:
    JZ R2,cepl_editor_read_loop_721_iook
    JMP cepl_editor_read_ioerr_722
cepl_editor_read_loop_721_iook:
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,R0
    ADD R1,#-10
    JZ R1,cepl_editor_read_lineend_723
    MOV R1,R0
    ADD R1,#-8
    JZ R1,cepl_editor_read_backspace_724
    MOV R1,R0
    ADD R1,#-127
    JZ R1,cepl_editor_read_backspace_724
    MOV R1,[A3]
    ADD R1,#-11
    JZ R1,cepl_editor_read_full_725
    LEA A0,cepl_editor_array_idbuf
    MOV R1,[A3]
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
    MOV R1,[A3]
    ADD R1,#1
    MOV [A3],R1
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_728
    JMP A1
cepl_editor_abi_after_728:
    JMP cepl_editor_read_loop_721
cepl_editor_read_backspace_724:
    MOV R1,[A3]
    JZ R1,cepl_editor_read_loop_721
    ADD R1,#-1
    MOV [A3],R1
    MOV R0,#0x0008
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_729
    JMP A1
cepl_editor_abi_after_729:
    MOV R0,#0x0020
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_730
    JMP A1
cepl_editor_abi_after_730:
    MOV R0,#0x0008
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_731
    JMP A1
cepl_editor_abi_after_731:
    JMP cepl_editor_read_loop_721
cepl_editor_read_full_725:
    MOV R1,#1
    MOV [A3+4],R1
    JMP cepl_editor_read_loop_721
cepl_editor_read_ioerr_722:
    MOV R1,#2
    MOV [A3+4],R1
    JMP cepl_editor_read_finish_726
cepl_editor_read_lineend_723:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_732
    JMP A1
cepl_editor_abi_after_732:
cepl_editor_read_finish_726:
    LEA A0,cepl_editor_array_idbuf
    MOV R1,[A3]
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
    MOV R0,[A3+4]
    LEA A0,cepl_editor_data_statusv
    MOV [A0],R0
    ADD A3,#8
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_733
    LEA A0,cepl_editor_str_49
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_734
    JMP A1
cepl_editor_abi_after_734:
    JMP cepl_editor_fn_open_id_return_40
cepl_editor_if_end_733:
    MOV A0,#0
    LEA A1,cepl_editor_data_id_acc
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_editor_data_id_index
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
cepl_editor_while_begin_735:
    LEA A0,cepl_editor_data_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_737
    JMP cepl_editor_while_end_736
cepl_editor_eq_true_737:
    LEA A0,cepl_editor_array_idbuf
    LEA A1,cepl_editor_data_id_index
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_editor_data_id_char
    MOV [A1],R0
    LEA A0,cepl_editor_data_id_char
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_740
    JMP cepl_editor_if_else_738
cepl_editor_eq_zero_true_740:
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
    JMP cepl_editor_if_end_739
cepl_editor_if_else_738:
    LEA A0,cepl_editor_data_id_char
    MOV R0,[A0]
    MOV R1,#48
    LT R0,R1
    JZ R0,cepl_editor_if_else_741
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
    JMP cepl_editor_if_end_742
cepl_editor_if_else_741:
    MOV R0,#57
    LEA A1,cepl_editor_data_id_char
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_else_743
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
    JMP cepl_editor_if_end_744
cepl_editor_if_else_743:
    LEA A0,cepl_editor_data_id_char
    MOV R0,[A0]
    LEA A1,cepl_editor_data_id_digit
    MOV [A1],R0
    LEA A0,cepl_editor_data_id_digit
    MOV R0,[A0]
    ADD R0,#-48
    MOV [A0],R0
    MOV R0,#39321
    MOV R1,#6553
    LEA A1,cepl_editor_data_id_acc
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_747
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_748
cepl_editor_u32_lt_heq_747:
    LEA A1,cepl_editor_data_id_acc
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_748:
    JZ R0,cepl_editor_if_else_745
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
    JMP cepl_editor_if_end_746
cepl_editor_if_else_745:
    LEA A0,cepl_editor_data_id_acc
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#39321
    MOV R3,#6553
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_750
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_751
cepl_editor_u32_eq_zero_750:
    MOV R0,#1
cepl_editor_u32_eq_done_751:
    JZ R0,cepl_editor_if_end_749
    MOV R0,#5
    LEA A1,cepl_editor_data_id_digit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_end_752
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
cepl_editor_if_end_752:
cepl_editor_if_end_749:
    LEA A0,cepl_editor_data_id_ready
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_754
    JMP cepl_editor_if_end_753
cepl_editor_eq_true_754:
    LEA A1,cepl_editor_data_id_acc
    MOV A0,[A1]
    LEA A1,cepl_editor_data_id_copy
    MOV [A1],A0
    LEA A0,cepl_editor_data_id_acc
    ADD A3,#-4
    LEA A1,cepl_editor_data_id_acc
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
    LEA A0,cepl_editor_data_id_acc
    ADD A3,#-4
    LEA A1,cepl_editor_data_id_acc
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
    LEA A0,cepl_editor_data_id_acc
    ADD A3,#-4
    LEA A1,cepl_editor_data_id_copy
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
    LEA A0,cepl_editor_data_id_acc
    ADD A3,#-4
    LEA A1,cepl_editor_data_id_acc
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
    LEA A0,cepl_editor_data_id_digit
    MOV R1,[A0]
    LEA A1,cepl_editor_data_id_acc
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_755
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_756
cepl_editor_addr_u16_low_755:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_756:
    MOV [A1],A0
    LEA A0,cepl_editor_data_id_index
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_editor_data_id_index
    MOV R0,[A0]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_758
    JMP cepl_editor_if_end_757
cepl_editor_eq_true_758:
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
cepl_editor_if_end_757:
cepl_editor_if_end_753:
cepl_editor_if_end_746:
cepl_editor_if_end_744:
cepl_editor_if_end_742:
cepl_editor_if_end_739:
    JMP cepl_editor_while_begin_735
cepl_editor_while_end_736:
    LEA A0,cepl_editor_data_id_index
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_760
    JMP cepl_editor_if_end_759
cepl_editor_eq_zero_true_760:
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
cepl_editor_if_end_759:
    LEA A0,cepl_editor_data_id_acc
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_762
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_763
cepl_editor_u32_eq_zero_762:
    MOV R0,#1
cepl_editor_u32_eq_done_763:
    JZ R0,cepl_editor_if_end_761
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
cepl_editor_if_end_761:
    LEA A0,cepl_editor_data_id_ready
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_765
    JMP cepl_editor_if_end_764
cepl_editor_eq_zero_true_765:
    LEA A0,cepl_editor_str_49
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_766
    JMP A1
cepl_editor_abi_after_766:
    JMP cepl_editor_fn_open_id_return_40
cepl_editor_if_end_764:
    LEA A1,cepl_editor_data_id_acc
    MOV A0,[A1]
    LEA A1,cepl_editor_data_resource_id
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_editor_data_open_by_id
    MOV [A1],R0
    CALL A2,cepl_editor_fn_edit
    MOV R0,#0
    LEA A1,cepl_editor_data_open_by_id
    MOV [A1],R0
cepl_editor_fn_open_id_return_40:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_open_resource:
    ADD A3,#-8
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_768
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_769
cepl_editor_u32_eq_zero_768:
    MOV R0,#1
cepl_editor_u32_eq_done_769:
    JZ R0,cepl_editor_if_end_767
    MOV A0,#0
    LEA A1,cepl_editor_data_resource_id
    MOV [A1],A0
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    LEA A0,cepl_editor_str_49
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_770
    JMP A1
cepl_editor_abi_after_770:
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
    JMP cepl_editor_fn_open_resource_return_41
cepl_editor_if_end_767:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_editor_data_resource_id
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_editor_data_open_by_id
    MOV [A1],R0
    CALL A2,cepl_editor_fn_edit
    MOV R0,#0
    LEA A1,cepl_editor_data_open_by_id
    MOV [A1],R0
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
cepl_editor_fn_open_resource_return_41:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_last_status:
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
cepl_editor_fn_last_status_return_42:
    RET A2
cepl_editor_fn_last_id:
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
cepl_editor_fn_last_id_return_43:
    RET A2
; ---- language string literals ----
cepl_editor_str_0: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x54,0x45,0x58,0x54,0x49,0x4E,0x50,0x55,0x54,0x20,0x43,0x4C,0x4F,0x53,0x45,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x3B,0x20,0x72,0x65,0x62,0x6F,0x6F,0x74,0x20,0x62,0x65,0x66,0x6F,0x72,0x65,0x20,0x72,0x65,0x75,0x73,0x65,0x0A,0x00
cepl_editor_str_1: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x54,0x45,0x58,0x54,0x49,0x4E,0x50,0x55,0x54,0x20,0x75,0x6E,0x62,0x69,0x6E,0x64,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x0A,0x00
cepl_editor_str_2: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x70,0x6F,0x6F,0x6C,0x20,0x64,0x65,0x73,0x74,0x72,0x6F,0x79,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x3B,0x20,0x72,0x65,0x62,0x6F,0x6F,0x74,0x20,0x62,0x65,0x66,0x6F,0x72,0x65,0x20,0x72,0x65,0x75,0x73,0x65,0x0A,0x00
cepl_editor_str_3: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x75,0x6E,0x72,0x65,0x73,0x6F,0x6C,0x76,0x65,0x64,0x20,0x64,0x6F,0x63,0x75,0x6D,0x65,0x6E,0x74,0x20,0x70,0x6F,0x6F,0x6C,0x73,0x0A,0x00
cepl_editor_str_4: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x44,0x4D,0x41,0x31,0x20,0x4D,0x45,0x4D,0x4F,0x52,0x59,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x0A,0x00
cepl_editor_str_5: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x64,0x6F,0x63,0x75,0x6D,0x65,0x6E,0x74,0x20,0x70,0x6F,0x6F,0x6C,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x0A,0x00
cepl_editor_str_6: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x74,0x65,0x78,0x74,0x20,0x69,0x6E,0x73,0x65,0x72,0x74,0x69,0x6F,0x6E,0x20,0x72,0x65,0x6A,0x65,0x63,0x74,0x65,0x64,0x0A,0x00
cepl_editor_str_7: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x69,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x55,0x54,0x46,0x2D,0x38,0x20,0x6F,0x72,0x20,0x64,0x6F,0x63,0x75,0x6D,0x65,0x6E,0x74,0x20,0x6D,0x65,0x6D,0x6F,0x72,0x79,0x20,0x65,0x78,0x68,0x61,0x75,0x73,0x74,0x65,0x64,0x0A,0x00
cepl_editor_str_8: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x4C,0x49,0x4E,0x4B,0x20,0x45,0x52,0x52,0x4F,0x52,0x0A,0x00
cepl_editor_str_9: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x46,0x49,0x4C,0x45,0x20,0x52,0x45,0x53,0x50,0x4F,0x4E,0x53,0x45,0x20,0x4D,0x41,0x4C,0x46,0x4F,0x52,0x4D,0x45,0x44,0x0A,0x00
cepl_editor_str_10: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x53,0x59,0x53,0x54,0x45,0x4D,0x20,0x45,0x52,0x52,0x4F,0x52,0x0A,0x00
cepl_editor_str_11: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x46,0x49,0x4C,0x45,0x20,0x53,0x54,0x41,0x54,0x55,0x53,0x20,0x00
cepl_editor_str_12: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x53,0x54,0x41,0x54,0x20,0x53,0x45,0x4E,0x44,0x20,0x45,0x52,0x52,0x4F,0x52,0x0A,0x00
cepl_editor_str_13: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x0A,0x00
cepl_editor_str_14: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x4E,0x65,0x77,0x20,0x64,0x6F,0x63,0x75,0x6D,0x65,0x6E,0x74,0x0A,0x00
cepl_editor_str_15: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x53,0x6F,0x75,0x72,0x63,0x65,0x20,0x74,0x6F,0x6F,0x20,0x6C,0x61,0x72,0x67,0x65,0x0A,0x00
cepl_editor_str_16: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x69,0x6E,0x63,0x6F,0x6D,0x70,0x6C,0x65,0x74,0x65,0x20,0x55,0x54,0x46,0x2D,0x38,0x20,0x61,0x74,0x20,0x45,0x4F,0x46,0x0A,0x00
cepl_editor_str_17: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x46,0x49,0x4C,0x45,0x20,0x48,0x41,0x4E,0x44,0x4C,0x45,0x20,0x50,0x45,0x4E,0x44,0x49,0x4E,0x47,0x20,0x28,0x72,0x65,0x63,0x6F,0x6E,0x6E,0x65,0x63,0x74,0x20,0x69,0x66,0x20,0x4C,0x49,0x4E,0x4B,0x20,0x6C,0x6F,0x73,0x74,0x29,0x0A,0x00
cepl_editor_str_18: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x63,0x6C,0x6F,0x73,0x65,0x20,0x73,0x65,0x6E,0x64,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x0A,0x00
cepl_editor_str_19: .byte 0x43,0x65,0x50,0x72,0x55,0x67,0x6E,0x61,0x20,0x45,0x44,0x49,0x54,0x4F,0x52,0x20,0x30,0x2E,0x39,0x2E,0x30,0x20,0x52,0x43,0x31,0x00
cepl_editor_str_20: .byte 0x20,0x20,0x2A,0x4D,0x4F,0x44,0x49,0x46,0x49,0x45,0x44,0x2A,0x00
cepl_editor_str_21: .byte 0x55,0x4E,0x53,0x41,0x56,0x45,0x44,0x20,0x2D,0x20,0x50,0x72,0x65,0x73,0x73,0x20,0x45,0x53,0x43,0x20,0x61,0x67,0x61,0x69,0x6E,0x20,0x74,0x6F,0x20,0x65,0x78,0x69,0x74,0x00
cepl_editor_str_22: .byte 0x53,0x41,0x56,0x45,0x44,0x20,0x7C,0x20,0x46,0x32,0x20,0x53,0x61,0x76,0x65,0x20,0x7C,0x20,0x46,0x33,0x20,0x53,0x61,0x76,0x65,0x20,0x41,0x73,0x20,0x7C,0x20,0x45,0x53,0x43,0x20,0x45,0x78,0x69,0x74,0x00
cepl_editor_str_23: .byte 0x53,0x41,0x56,0x45,0x20,0x46,0x41,0x49,0x4C,0x45,0x44,0x20,0x7C,0x20,0x46,0x32,0x20,0x53,0x61,0x76,0x65,0x20,0x7C,0x20,0x46,0x33,0x20,0x53,0x61,0x76,0x65,0x20,0x41,0x73,0x00
cepl_editor_str_24: .byte 0x46,0x32,0x20,0x53,0x61,0x76,0x65,0x20,0x7C,0x20,0x46,0x33,0x20,0x53,0x61,0x76,0x65,0x20,0x41,0x73,0x20,0x7C,0x20,0x45,0x53,0x43,0x20,0x45,0x78,0x69,0x74,0x00
cepl_editor_str_25: .byte 0x20,0x00
cepl_editor_str_26: .byte 0x74,0x65,0x78,0x74,0x2F,0x70,0x6C,0x61,0x69,0x6E,0x00
cepl_editor_str_27: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x00
cepl_editor_str_28: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x72,0x65,0x71,0x75,0x65,0x73,0x74,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x20,0x28,0x75,0x70,0x64,0x61,0x74,0x65,0x20,0x42,0x72,0x6F,0x77,0x73,0x65,0x72,0x20,0x46,0x49,0x4C,0x45,0x29,0x0A,0x00
cepl_editor_str_29: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x55,0x6E,0x73,0x75,0x70,0x70,0x6F,0x72,0x74,0x65,0x64,0x20,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x74,0x79,0x70,0x65,0x0A,0x00
cepl_editor_str_30: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x3B,0x20,0x75,0x70,0x64,0x61,0x74,0x65,0x20,0x42,0x72,0x6F,0x77,0x73,0x65,0x72,0x20,0x46,0x49,0x4C,0x45,0x0A,0x00
cepl_editor_str_31: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x63,0x68,0x61,0x72,0x73,0x65,0x74,0x00
cepl_editor_str_32: .byte 0x75,0x74,0x66,0x2D,0x38,0x00
cepl_editor_str_33: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x55,0x6E,0x73,0x75,0x70,0x70,0x6F,0x72,0x74,0x65,0x64,0x20,0x63,0x68,0x61,0x72,0x73,0x65,0x74,0x3B,0x20,0x55,0x54,0x46,0x2D,0x38,0x20,0x72,0x65,0x71,0x75,0x69,0x72,0x65,0x64,0x0A,0x00
cepl_editor_str_34: .byte 0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x2E,0x64,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x00
cepl_editor_str_35: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x54,0x45,0x52,0x4D,0x49,0x4E,0x41,0x4C,0x20,0x51,0x55,0x45,0x52,0x59,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x0A,0x00
cepl_editor_str_36: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x72,0x65,0x71,0x75,0x69,0x72,0x65,0x73,0x20,0x34,0x30,0x20,0x63,0x6F,0x6C,0x75,0x6D,0x6E,0x73,0x0A,0x00
cepl_editor_str_37: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x72,0x65,0x71,0x75,0x69,0x72,0x65,0x73,0x20,0x37,0x20,0x72,0x6F,0x77,0x73,0x0A,0x00
cepl_editor_str_38: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x75,0x6E,0x72,0x65,0x73,0x6F,0x6C,0x76,0x65,0x64,0x20,0x46,0x49,0x4C,0x45,0x20,0x68,0x61,0x6E,0x64,0x6C,0x65,0x0A,0x00
cepl_editor_str_39: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x20,0x45,0x52,0x52,0x4F,0x52,0x20,0x00
cepl_editor_str_40: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x75,0x6E,0x72,0x65,0x73,0x6F,0x6C,0x76,0x65,0x64,0x20,0x46,0x49,0x4C,0x45,0x20,0x68,0x61,0x6E,0x64,0x6C,0x65,0x20,0x61,0x66,0x74,0x65,0x72,0x20,0x65,0x64,0x69,0x74,0x0A,0x00
cepl_editor_str_41: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x20,0x54,0x45,0x58,0x54,0x49,0x4E,0x50,0x55,0x54,0x20,0x65,0x64,0x69,0x74,0x73,0x3D,0x00
cepl_editor_str_42: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x20,0x00
cepl_editor_str_43: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x43,0x6C,0x6F,0x73,0x65,0x64,0x0A,0x00
cepl_editor_str_44: .byte 0x6D,0x65,0x74,0x61,0x3A,0x22,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x22,0x3D,0x22,0x74,0x65,0x78,0x74,0x2F,0x70,0x6C,0x61,0x69,0x6E,0x22,0x20,0x4F,0x52,0x20,0x6D,0x65,0x74,0x61,0x3A,0x22,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x22,0x3D,0x22,0x74,0x65,0x78,0x74,0x2F,0x78,0x2D,0x63,0x65,0x70,0x72,0x22,0x00
cepl_editor_str_45: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x74,0x65,0x72,0x6D,0x69,0x6E,0x61,0x6C,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x0A,0x00
cepl_editor_str_46: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x69,0x6E,0x67,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x73,0x2E,0x20,0x55,0x73,0x65,0x20,0x45,0x44,0x49,0x54,0x4F,0x52,0x20,0x4E,0x45,0x57,0x0A,0x00
cepl_editor_str_47: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x73,0x65,0x6C,0x65,0x63,0x74,0x69,0x6F,0x6E,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x0A,0x00
cepl_editor_str_48: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x20,0x28,0x64,0x65,0x63,0x69,0x6D,0x61,0x6C,0x20,0x31,0x2E,0x2E,0x34,0x32,0x39,0x34,0x39,0x36,0x37,0x32,0x39,0x35,0x29,0x3A,0x0A,0x00
cepl_editor_str_49: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x0A,0x00
; ---- language scalar data ----
cepl_editor_data_filename: .word 0,0
cepl_editor_data_ep: .word 0
cepl_editor_data_op: .word 0
cepl_editor_data_len: .word 0
cepl_editor_data_io: .word 0
cepl_editor_data_accepted: .word 0
cepl_editor_data_ok: .word 0
cepl_editor_data_statusv: .word 0
cepl_editor_data_resp: .word 0
cepl_editor_data_handlev: .word 0
cepl_editor_data_resource_id: .word 0,0
cepl_editor_data_filesize: .word 0,0
cepl_editor_data_offset32: .word 0,0
cepl_editor_data_doclen: .word 0,0
cepl_editor_data_pos: .word 0,0
cepl_editor_data_topline: .word 0,0
cepl_editor_data_leftcol: .word 0,0
cepl_editor_data_cur_line: .word 0,0
cepl_editor_data_cur_col: .word 0,0
cepl_editor_data_wcol: .word 0
cepl_editor_data_wrow: .word 0
cepl_editor_data_body_rows: .word 0
cepl_editor_data_key: .word 0
cepl_editor_data_kind: .word 0
cepl_editor_data_changed: .word 0
cepl_editor_data_dirty: .word 0
cepl_editor_data_save_notice: .word 0
cepl_editor_data_exit_armed: .word 0
cepl_editor_data_stop: .word 0
cepl_editor_data_failed: .word 0
cepl_editor_data_more: .word 0
cepl_editor_data_eofv: .word 0
cepl_editor_data_active: .word 0
cepl_editor_data_lp: .word 0,0
cepl_editor_data_row: .word 0
cepl_editor_data_text_len: .word 0
cepl_editor_data_out_len: .word 0
cepl_editor_data_show: .word 0
cepl_editor_data_vc: .word 0,0
cepl_editor_data_width: .word 0
cepl_editor_data_b: .word 0
cepl_editor_data_next_byte: .word 0
cepl_editor_data_current: .word 0
cepl_editor_data_temp: .word 0
cepl_editor_data_temp2: .word 0
cepl_editor_data_ptr: .word 0,0
cepl_editor_data_sourceptr: .word 0,0
cepl_editor_data_required: .word 0
cepl_editor_data_old_line: .word 0,0
cepl_editor_data_old_top: .word 0,0
cepl_editor_data_old_left: .word 0,0
cepl_editor_data_old_dirty: .word 0
cepl_editor_data_old_notice: .word 0
cepl_editor_data_old_exit: .word 0
cepl_editor_data_paint_mode: .word 0
cepl_editor_data_paint_start: .word 0,0
cepl_editor_data_paint_col: .word 0,0
cepl_editor_data_paint_erase: .word 0
cepl_editor_data_draw_skip: .word 0,0
cepl_editor_data_page_goal_col: .word 0,0
cepl_editor_data_page_goal_valid: .word 0
cepl_editor_data_open_by_id: .word 0
cepl_editor_data_picked_id: .word 0,0
cepl_editor_data_pick_status: .word 0
cepl_editor_data_doc_type: .word 0,0
cepl_editor_data_id_index: .word 0
cepl_editor_data_id_digit: .word 0
cepl_editor_data_id_char: .word 0
cepl_editor_data_id_ready: .word 0
cepl_editor_data_id_acc: .word 0,0
cepl_editor_data_id_copy: .word 0,0
cepl_editor_data_pool_n: .word 0
cepl_editor_data_pool_id: .word 0
cepl_editor_data_pool_blocks: .word 0
cepl_editor_data_pool_total: .word 0
cepl_editor_data_ti_bound: .word 0
cepl_editor_data_ti_active: .word 0
cepl_editor_data_ti_status: .word 0
cepl_editor_data_doc_ok: .word 0
cepl_editor_data_ti_edit_count: .word 0
cepl_editor_data_ti_attempt: .word 0
cepl_editor_data_ti_nlen: .word 0
cepl_editor_data_import_n: .word 0
cepl_editor_data_import_tail: .word 0
cepl_editor_data_import_cr: .word 0
cepl_editor_data_view_base: .word 0,0
cepl_editor_data_view_end: .word 0,0
cepl_editor_data_anchor_line: .word 0,0
cepl_editor_data_anchor_pos: .word 0,0
cepl_editor_data_tmp32: .word 0,0
cepl_editor_data_tmp32b: .word 0,0
cepl_editor_data_session_result: .word 4
cepl_editor_data_session_saved: .word 0
cepl_editor_data_session_save_error: .word 0
cepl_editor_data_host_ready: .word 0
; ---- language arrays ----
cepl_editor_array_events: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_namebuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_doc_low: .word 0,0
cepl_editor_array_rbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_textbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_outbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_idbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_mimebuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_desc_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_sub_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_pool_ids: .word 0,0,0,0
cepl_editor_array_ti_normal: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_ti_lf: .byte 10
cepl_editor_array_ti_spaces: .byte 32,32,32,32
cepl_editor_array_ti_view: .byte 0,0
cepl_editor_array_import_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_editor_array_view_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
