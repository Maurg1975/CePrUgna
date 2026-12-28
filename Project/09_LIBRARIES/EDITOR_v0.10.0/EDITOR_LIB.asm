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
    JZ R0,cepl_editor_eq_true_47
    JMP cepl_editor_if_end_46
cepl_editor_eq_true_47:
    MOV R0,#0
    TEXTINPUT CLOSE R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_48
    LEA A0,cepl_editor_str_0
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_49
    JMP A1
cepl_editor_abi_after_49:
    MOV R0,#501
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_doc_release_return_1
cepl_editor_if_end_48:
    MOV R0,#0
    LEA A1,cepl_editor_data_ti_active
    MOV [A1],R0
cepl_editor_if_end_46:
    LEA A0,cepl_editor_data_ti_bound
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_51
    JMP cepl_editor_if_end_50
cepl_editor_eq_true_51:
    MOV R0,#0
    LEA A0,cepl_editor_array_pool_ids
    TEXTINPUT CONFIGURE A0 R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_52
    LEA A0,cepl_editor_str_1
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_53
    JMP A1
cepl_editor_abi_after_53:
    MOV R0,#502
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_doc_release_return_1
cepl_editor_if_end_52:
    MOV R0,#0
    LEA A1,cepl_editor_data_ti_bound
    MOV [A1],R0
cepl_editor_if_end_50:
cepl_editor_while_begin_54:
    MOV R0,#0
    LEA A1,cepl_editor_data_pool_n
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_55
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
    JZ R0,cepl_editor_if_end_56
    LEA A0,cepl_editor_str_2
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_57
    JMP A1
cepl_editor_abi_after_57:
    MOV R0,#503
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_doc_release_return_1
cepl_editor_if_end_56:
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_editor_while_begin_54
cepl_editor_while_end_55:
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
    JZ R0,cepl_editor_if_end_58
    LEA A0,cepl_editor_str_3
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_59
    JMP A1
cepl_editor_abi_after_59:
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_58:
    LEA A0,cepl_editor_data_ti_active
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_60
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_60:
    LEA A0,cepl_editor_data_ti_bound
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_61
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_61:
    MEMORY INFO
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_62
    LEA A0,cepl_editor_str_4
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_63
    JMP A1
cepl_editor_abi_after_63:
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_62:
    MOV R0,#0
    LEA A1,cepl_editor_data_pool_total
    MOV [A1],R0
    MOV R0,#64
    MOV [A3+4],R0
cepl_editor_while_begin_64:
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_66
    JMP cepl_editor_while_end_65
cepl_editor_eq_true_66:
    MOV R0,#16384
    MOV R1,[A3+4]
    MEMORY POOL_CREATE R0 R1
    LEA A1,cepl_editor_data_pool_id
    MOV [A1],R0
    LEA A0,cepl_editor_data_pool_id
    MOV R0,[A0]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_69
    JMP cepl_editor_if_else_67
cepl_editor_eq_true_69:
    MOV R0,[A3+4]
    MOV R1,#64
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_72
    JMP cepl_editor_if_else_70
cepl_editor_eq_true_72:
    MOV R0,#32
    MOV [A3+4],R0
    JMP cepl_editor_if_end_71
cepl_editor_if_else_70:
    MOV R0,[A3+4]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_75
    JMP cepl_editor_if_else_73
cepl_editor_eq_true_75:
    MOV R0,#16
    MOV [A3+4],R0
    JMP cepl_editor_if_end_74
cepl_editor_if_else_73:
    MOV R0,[A3+4]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_78
    JMP cepl_editor_if_else_76
cepl_editor_eq_true_78:
    MOV R0,#8
    MOV [A3+4],R0
    JMP cepl_editor_if_end_77
cepl_editor_if_else_76:
    MOV R0,[A3+4]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_81
    JMP cepl_editor_if_else_79
cepl_editor_eq_true_81:
    MOV R0,#4
    MOV [A3+4],R0
    JMP cepl_editor_if_end_80
cepl_editor_if_else_79:
    MOV R0,[A3+4]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_84
    JMP cepl_editor_if_else_82
cepl_editor_eq_true_84:
    MOV R0,#2
    MOV [A3+4],R0
    JMP cepl_editor_if_end_83
cepl_editor_if_else_82:
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_87
    JMP cepl_editor_if_else_85
cepl_editor_eq_true_87:
    MOV R0,#1
    MOV [A3+4],R0
    JMP cepl_editor_if_end_86
cepl_editor_if_else_85:
    MOV R0,#0
    MOV [A3+4],R0
cepl_editor_if_end_86:
cepl_editor_if_end_83:
cepl_editor_if_end_80:
cepl_editor_if_end_77:
cepl_editor_if_end_74:
cepl_editor_if_end_71:
    JMP cepl_editor_if_end_68
cepl_editor_if_else_67:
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
cepl_editor_if_end_68:
    MOV R0,[A3+4]
    JZ R0,cepl_editor_eq_zero_true_89
    JMP cepl_editor_if_end_88
cepl_editor_eq_zero_true_89:
    MOV R0,#0
    MOV [A3+8],R0
cepl_editor_if_end_88:
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_91
    JMP cepl_editor_if_end_90
cepl_editor_eq_true_91:
    MOV R0,#0
    MOV [A3+8],R0
cepl_editor_if_end_90:
    JMP cepl_editor_while_begin_64
cepl_editor_while_end_65:
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_93
    JMP cepl_editor_if_end_92
cepl_editor_eq_zero_true_93:
    LEA A0,cepl_editor_str_5
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_94
    JMP A1
cepl_editor_abi_after_94:
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_92:
    LEA A0,cepl_editor_data_pool_n
    MOV R0,[A0]
    LEA A0,cepl_editor_array_pool_ids
    TEXTINPUT CONFIGURE A0 R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_95
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_95:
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
    JZ R0,cepl_editor_if_end_96
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_doc_init_return_2
cepl_editor_if_end_96:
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
    JZ R2,cepl_editor_u32_lt_heq_98
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_99
cepl_editor_u32_lt_heq_98:
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_99:
    JZ R0,cepl_editor_if_end_97
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    LEA A1,cepl_editor_data_view_base
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_101
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_102
cepl_editor_u32_lt_heq_101:
    LEA A1,cepl_editor_data_view_base
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_102:
    JZ R0,cepl_editor_if_end_100
    MOV A0,#0
    LEA A1,cepl_editor_data_view_end
    MOV [A1],A0
cepl_editor_if_end_100:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    LEA A1,cepl_editor_data_view_end
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_105
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_106
cepl_editor_u32_lt_heq_105:
    LEA A1,cepl_editor_data_view_end
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_106:
    JZ R0,cepl_editor_if_else_103
    JMP cepl_editor_if_end_104
cepl_editor_if_else_103:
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
    JZ R2,cepl_editor_u32_lt_heq_108
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_109
cepl_editor_u32_lt_heq_108:
    MOV R2,#512
    MOV R3,#0
    LT R0,R2
cepl_editor_u32_lt_done_109:
    JZ R0,cepl_editor_if_end_107
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    MOV [A3+8],R0
cepl_editor_if_end_107:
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
    JZ R0,cepl_editor_if_end_110
    MOV R0,#504
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_editor_fn_doc_get_return_3
cepl_editor_if_end_110:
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
    JZ R2,cepl_editor_addr_u16_low_111
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_112
cepl_editor_addr_u16_low_111:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_112:
    MOV [A1],A0
cepl_editor_if_end_104:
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
cepl_editor_if_end_97:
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
    JZ R2,cepl_editor_u32_lt_heq_114
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_115
cepl_editor_u32_lt_heq_114:
    LEA A1,cepl_editor_data_anchor_pos
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_115:
    JZ R0,cepl_editor_if_end_113
    MOV A0,#0
    LEA A1,cepl_editor_data_anchor_line
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_editor_data_anchor_pos
    MOV [A1],A0
cepl_editor_if_end_113:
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
    JZ R0,cepl_editor_if_end_116
    LEA A0,cepl_editor_str_6
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_117
    JMP A1
cepl_editor_abi_after_117:
    MOV R0,#0
    JMP cepl_editor_fn_ti_insert_return_6
cepl_editor_if_end_116:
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
    JZ R0,cepl_editor_eq_true_120
    JMP cepl_editor_if_else_118
cepl_editor_eq_true_120:
    MOV R0,#0
    TEXTINPUT BACKSPACE R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    JMP cepl_editor_if_end_119
cepl_editor_if_else_118:
    MOV R0,#0
    TEXTINPUT DELETE R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_119:
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_121
    MOV R0,#0
    JMP cepl_editor_fn_ti_erase_return_7
cepl_editor_if_end_121:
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
    JZ R0,cepl_editor_eq_zero_true_123
    JMP cepl_editor_if_end_122
cepl_editor_eq_zero_true_123:
    JMP cepl_editor_fn_import_flush_return_8
cepl_editor_if_end_122:
    MOV R0,#0
    LEA A0,cepl_editor_data_import_n
    MOV R1,[A0]
    LEA A0,cepl_editor_array_import_buf
    TEXTINPUT INSERT R0 A0 R1
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_status
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_124
    LEA A0,cepl_editor_str_7
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_125
    JMP A1
cepl_editor_abi_after_125:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_import_flush_return_8
cepl_editor_if_end_124:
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
    JZ R0,cepl_editor_eq_true_127
    JMP cepl_editor_if_end_126
cepl_editor_eq_true_127:
    MOV R0,#0
    LEA A1,cepl_editor_data_import_cr
    MOV [A1],R0
    MOV R0,[A3+4]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_129
    JMP cepl_editor_if_end_128
cepl_editor_eq_true_129:
    JMP cepl_editor_fn_import_byte_return_9
cepl_editor_if_end_128:
cepl_editor_if_end_126:
    MOV R0,[A3+4]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_131
    JMP cepl_editor_if_end_130
cepl_editor_eq_true_131:
    MOV R0,#10
    MOV [A3+4],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_import_cr
    MOV [A1],R0
cepl_editor_if_end_130:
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
    JZ R0,cepl_editor_if_else_132
    LEA A0,cepl_editor_data_import_tail
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_editor_if_end_133
cepl_editor_if_else_132:
    MOV R0,#193
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_editor_if_end_134
    MOV R0,[A3+4]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_editor_if_else_135
    MOV R0,#1
    LEA A1,cepl_editor_data_import_tail
    MOV [A1],R0
    JMP cepl_editor_if_end_136
cepl_editor_if_else_135:
    MOV R0,[A3+4]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_editor_if_else_137
    MOV R0,#2
    LEA A1,cepl_editor_data_import_tail
    MOV [A1],R0
    JMP cepl_editor_if_end_138
cepl_editor_if_else_137:
    MOV R0,[A3+4]
    MOV R1,#245
    LT R0,R1
    JZ R0,cepl_editor_if_end_139
    MOV R0,#3
    LEA A1,cepl_editor_data_import_tail
    MOV [A1],R0
cepl_editor_if_end_139:
cepl_editor_if_end_138:
cepl_editor_if_end_136:
cepl_editor_if_end_134:
cepl_editor_if_end_133:
    LEA A0,cepl_editor_data_import_tail
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_141
    JMP cepl_editor_if_end_140
cepl_editor_eq_zero_true_141:
    MOV R0,#16379
    LEA A1,cepl_editor_data_import_n
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_end_142
    CALL A2,cepl_editor_fn_import_flush
cepl_editor_if_end_142:
cepl_editor_if_end_140:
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
cepl_editor_while_begin_143:
    LEA A0,cepl_editor_data_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_145
    JMP cepl_editor_while_end_144
cepl_editor_eq_true_145:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_editor_event_bounded_146
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_editor_event_done_147
cepl_editor_event_bounded_146:
    LEA A0,cepl_editor_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_editor_abi_after_148
    JMP A1
cepl_editor_abi_after_148:
cepl_editor_event_done_147:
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
    JZ R0,cepl_editor_if_end_149
    LEA A0,cepl_editor_str_8
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_150
    JMP A1
cepl_editor_abi_after_150:
    JMP cepl_editor_fn_waitfile_return_10
cepl_editor_if_end_149:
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
    JZ R0,cepl_editor_eq_true_152
    JMP cepl_editor_if_end_151
cepl_editor_eq_true_152:
    LEA A0,cepl_editor_str_9
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_153
    JMP A1
cepl_editor_abi_after_153:
    JMP cepl_editor_fn_waitfile_return_10
cepl_editor_if_end_151:
    LEA A0,cepl_editor_data_accepted
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_155
    JMP cepl_editor_if_end_154
cepl_editor_eq_true_155:
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
cepl_editor_if_end_154:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_157
    JMP cepl_editor_if_end_156
cepl_editor_eq_zero_true_157:
    LEA A0,cepl_editor_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_159
    JMP cepl_editor_if_end_158
cepl_editor_eq_true_159:
    LEA A0,cepl_editor_str_10
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_160
    JMP A1
cepl_editor_abi_after_160:
    JMP cepl_editor_fn_waitfile_return_10
cepl_editor_if_end_158:
cepl_editor_if_end_156:
    JMP cepl_editor_while_begin_143
cepl_editor_while_end_144:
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
    JZ R0,cepl_editor_if_end_161
    JMP cepl_editor_fn_request_ok_return_11
cepl_editor_if_end_161:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_162
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    LEA A0,cepl_editor_str_11
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_163
    JMP A1
cepl_editor_abi_after_163:
    MOV R1,#10
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    MOV A1,#ABI_PRINT16
    LEA A2,cepl_editor_abi_after_164
    JMP A1
cepl_editor_abi_after_164:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_165
    JMP A1
cepl_editor_abi_after_165:
cepl_editor_if_end_162:
cepl_editor_fn_request_ok_return_11:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_load_doc:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_open_by_id
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_167
    JMP cepl_editor_if_end_166
cepl_editor_eq_zero_true_167:
    MOV A0,#0
    LEA A1,cepl_editor_data_resource_id
    MOV [A1],A0
cepl_editor_if_end_166:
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
    JZ R0,cepl_editor_eq_true_170
    JMP cepl_editor_if_else_168
cepl_editor_eq_true_170:
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    FILE STAT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_171
    LEA A0,cepl_editor_str_12
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_172
    JMP A1
cepl_editor_abi_after_172:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_171:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_173
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_173:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_174
    LEA A0,cepl_editor_str_13
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_175
    JMP A1
cepl_editor_abi_after_175:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_174:
    FILE SIZE
    LEA A1,cepl_editor_data_filesize
    MOV [A1],A0
    JMP cepl_editor_if_end_169
cepl_editor_if_else_168:
    MOV A0,#0
    LEA A1,cepl_editor_data_filesize
    MOV [A1],A0
    LEA A0,cepl_editor_str_14
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_176
    JMP A1
cepl_editor_abi_after_176:
    MOV R0,#1
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_169:
    CALL A2,cepl_editor_fn_check_metadata
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_177
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_177:
    MOV R0,#0
    MOV R1,#64
    LEA A1,cepl_editor_data_filesize
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_179
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_180
cepl_editor_u32_lt_heq_179:
    LEA A1,cepl_editor_data_filesize
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_180:
    JZ R0,cepl_editor_if_end_178
    LEA A0,cepl_editor_str_15
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_181
    JMP A1
cepl_editor_abi_after_181:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_178:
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
    JZ R0,cepl_editor_if_end_182
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_182:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_183
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_183:
    FILE HANDLE
    LEA A1,cepl_editor_data_handlev
    MOV [A1],R0
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_185
    JMP cepl_editor_if_end_184
cepl_editor_eq_zero_true_185:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_184:
    MOV A0,#0
    LEA A1,cepl_editor_data_offset32
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
cepl_editor_while_begin_186:
    LEA A0,cepl_editor_data_more
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_188
    JMP cepl_editor_while_end_187
cepl_editor_eq_true_188:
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
    JZ R0,cepl_editor_if_end_189
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_189:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_190
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_190:
    MOV R0,#192
    LEA A0,cepl_editor_array_rbuf
    FILE DATA A0 R0
    LEA A1,cepl_editor_data_text_len
    MOV [A1],R0
    LEA A0,cepl_editor_data_text_len
    MOV R0,[A0]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_192
    JMP cepl_editor_if_end_191
cepl_editor_eq_true_192:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_191:
    FILE EOF
    LEA A1,cepl_editor_data_eofv
    MOV [A1],R0
    LEA A0,cepl_editor_data_text_len
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_194
    JMP cepl_editor_if_end_193
cepl_editor_eq_zero_true_194:
    LEA A0,cepl_editor_data_eofv
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_195
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_195:
    MOV R0,#0
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
cepl_editor_if_end_193:
    LEA A0,cepl_editor_data_eofv
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_197
    JMP cepl_editor_if_end_196
cepl_editor_eq_true_197:
    MOV R0,#0
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
cepl_editor_if_end_196:
    MOV R0,#0
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
cepl_editor_while_begin_198:
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_199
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
    JZ R0,cepl_editor_if_end_200
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_200:
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_198
cepl_editor_while_end_199:
    LEA A0,cepl_editor_data_text_len
    MOV R1,[A0]
    LEA A1,cepl_editor_data_offset32
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_201
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_202
cepl_editor_addr_u16_low_201:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_202:
    MOV [A1],A0
    JMP cepl_editor_while_begin_186
cepl_editor_while_end_187:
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
    JZ R0,cepl_editor_u32_eq_zero_204
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_205
cepl_editor_u32_eq_zero_204:
    MOV R0,#0
cepl_editor_u32_eq_done_205:
    JZ R0,cepl_editor_if_end_203
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_203:
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    FILE CLOSE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_206
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_206:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_208
    JMP cepl_editor_if_end_207
cepl_editor_eq_true_208:
    MOV R0,#0
    LEA A1,cepl_editor_data_handlev
    MOV [A1],R0
cepl_editor_if_end_207:
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_209
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_209:
    LEA A0,cepl_editor_data_import_tail
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_210
    LEA A0,cepl_editor_str_16
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_211
    JMP A1
cepl_editor_abi_after_211:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_210:
    CALL A2,cepl_editor_fn_import_flush
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_212
    JMP cepl_editor_fn_load_doc_return_12
cepl_editor_if_end_212:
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
    JZ R0,cepl_editor_eq_zero_true_214
    JMP cepl_editor_if_end_213
cepl_editor_eq_zero_true_214:
    JMP cepl_editor_fn_cleanup_return_13
cepl_editor_if_end_213:
    FILE INFLIGHT
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_editor_if_end_215
    LEA A0,cepl_editor_str_17
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_216
    JMP A1
cepl_editor_abi_after_216:
    JMP cepl_editor_fn_cleanup_return_13
cepl_editor_if_end_215:
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    FILE CLOSE R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_editor_if_end_217
    LEA A0,cepl_editor_str_18
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_218
    JMP A1
cepl_editor_abi_after_218:
    JMP cepl_editor_fn_cleanup_return_13
cepl_editor_if_end_217:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_220
    JMP cepl_editor_if_end_219
cepl_editor_eq_true_220:
    MOV R0,#0
    LEA A1,cepl_editor_data_handlev
    MOV [A1],R0
cepl_editor_if_end_219:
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
    JZ R0,cepl_editor_if_end_221
    MOV R0,#0
    JMP cepl_editor_fn_is_cont_return_14
cepl_editor_if_end_221:
    MOV R0,[A3]
    MOV R1,#192
    LT R0,R1
    JZ R0,cepl_editor_if_end_222
    MOV R0,#1
    JMP cepl_editor_fn_is_cont_return_14
cepl_editor_if_end_222:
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
cepl_editor_while_begin_223:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_editor_while_end_224
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_227
    JMP cepl_editor_if_else_225
cepl_editor_eq_true_227:
    MOV R0,#0
    TEXTINPUT DOWN R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
    JMP cepl_editor_if_end_226
cepl_editor_if_else_225:
    MOV R0,#0
    TEXTINPUT UP R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_226:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_223
cepl_editor_while_end_224:
    CALL A2,cepl_editor_fn_sync_doc
    MOV R0,#0
    TEXTINPUT GET_LINE R0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_230
    JMP cepl_editor_if_else_228
cepl_editor_eq_true_230:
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
    JMP cepl_editor_if_end_229
cepl_editor_if_else_228:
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
    JZ R2,cepl_editor_u32_lt_heq_233
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_234
cepl_editor_u32_lt_heq_233:
    MOV R2,[A3+24]
    MOV R3,[A3+26]
    LT R0,R2
cepl_editor_u32_lt_done_234:
    JZ R0,cepl_editor_if_else_231
    MOV A0,#0
    LEA A1,cepl_editor_data_topline
    MOV [A1],A0
    JMP cepl_editor_if_end_232
cepl_editor_if_else_231:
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
cepl_editor_if_end_232:
cepl_editor_if_end_229:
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
    JZ R2,cepl_editor_u32_lt_heq_236
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_237
cepl_editor_u32_lt_heq_236:
    LEA A1,cepl_editor_data_topline
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_237:
    JZ R0,cepl_editor_if_end_235
    LEA A1,cepl_editor_data_cur_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_topline
    MOV [A1],A0
cepl_editor_if_end_235:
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
    JZ R2,cepl_editor_addr_u16_low_238
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_239
cepl_editor_addr_u16_low_238:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_239:
    MOV [A1],A0
    LEA A0,cepl_editor_data_cur_line
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_242
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_243
cepl_editor_u32_lt_heq_242:
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_243:
    JZ R0,cepl_editor_if_else_240
    JMP cepl_editor_if_end_241
cepl_editor_if_else_240:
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
cepl_editor_if_end_241:
    LEA A0,cepl_editor_data_cur_col
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_245
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_246
cepl_editor_u32_lt_heq_245:
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_246:
    JZ R0,cepl_editor_if_end_244
    LEA A1,cepl_editor_data_cur_col
    MOV A0,[A1]
    LEA A1,cepl_editor_data_leftcol
    MOV [A1],A0
cepl_editor_if_end_244:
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
    JZ R2,cepl_editor_addr_u16_low_247
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_248
cepl_editor_addr_u16_low_247:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_248:
    MOV [A1],A0
    LEA A0,cepl_editor_data_cur_col
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_251
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_252
cepl_editor_u32_lt_heq_251:
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_252:
    JZ R0,cepl_editor_if_else_249
    JMP cepl_editor_if_end_250
cepl_editor_if_else_249:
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
cepl_editor_if_end_250:
cepl_editor_fn_recompute_return_16:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_editor_fn_flush_out:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_data_out_len
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_254
    JMP cepl_editor_if_end_253
cepl_editor_eq_zero_true_254:
    JMP cepl_editor_fn_flush_out_return_17
cepl_editor_if_end_253:
    LEA A0,cepl_editor_data_out_len
    MOV R0,[A0]
    LEA A0,cepl_editor_array_outbuf
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_255
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
cepl_editor_if_end_255:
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
cepl_editor_while_begin_256:
    MOV R0,[A3+4]
    JZ R0,cepl_editor_eq_zero_true_258
    JMP cepl_editor_while_end_257
cepl_editor_eq_zero_true_258:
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
    JZ R0,cepl_editor_u32_eq_zero_261
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_262
cepl_editor_u32_eq_zero_261:
    MOV R0,#1
cepl_editor_u32_eq_done_262:
    JZ R0,cepl_editor_if_else_259
    MOV R0,#1
    MOV [A3+4],R0
    JMP cepl_editor_if_end_260
cepl_editor_if_else_259:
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
    JZ R0,cepl_editor_eq_true_265
    JMP cepl_editor_if_else_263
cepl_editor_eq_true_265:
    MOV R0,#1
    MOV [A3+4],R0
    JMP cepl_editor_if_end_264
cepl_editor_if_else_263:
    MOV R0,[A3+8]
    CALL A2,cepl_editor_fn_is_cont
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_267
    JMP cepl_editor_if_end_266
cepl_editor_eq_zero_true_267:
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
    JZ R2,cepl_editor_u32_lt_heq_270
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_271
cepl_editor_u32_lt_heq_270:
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_271:
    JZ R0,cepl_editor_if_else_268
    JMP cepl_editor_if_end_269
cepl_editor_if_else_268:
    LEA A0,cepl_editor_data_vc
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_draw_skip
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_274
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_275
cepl_editor_u32_lt_heq_274:
    LEA A1,cepl_editor_data_draw_skip
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_275:
    JZ R0,cepl_editor_if_else_272
    JMP cepl_editor_if_end_273
cepl_editor_if_else_272:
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
    JZ R2,cepl_editor_addr_u16_low_276
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_277
cepl_editor_addr_u16_low_276:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_277:
    MOV [A1],A0
    LEA A0,cepl_editor_data_vc
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_279
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_280
cepl_editor_u32_lt_heq_279:
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_280:
    JZ R0,cepl_editor_if_end_278
    MOV R0,#1
    MOV [A3+16],R0
cepl_editor_if_end_278:
cepl_editor_if_end_273:
cepl_editor_if_end_269:
    LEA A1,cepl_editor_data_vc
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,[A3+8]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_282
    JMP cepl_editor_if_end_281
cepl_editor_eq_true_282:
    MOV R0,#32
    MOV [A3+8],R0
cepl_editor_if_end_281:
cepl_editor_if_end_266:
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_284
    JMP cepl_editor_if_end_283
cepl_editor_eq_true_284:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_286
    JMP cepl_editor_if_end_285
cepl_editor_eq_zero_true_286:
    MOV R0,#248
    LEA A1,cepl_editor_data_out_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_end_287
    CALL A2,cepl_editor_fn_flush_out
cepl_editor_if_end_287:
cepl_editor_if_end_285:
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
cepl_editor_if_end_283:
cepl_editor_if_end_264:
cepl_editor_if_end_260:
    JMP cepl_editor_while_begin_256
cepl_editor_while_end_257:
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
cepl_editor_fn_paint_name:
    ADD A3,#-28
    MOV [A3],A2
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
    LEA A0,cepl_editor_array_namebuf
    MOV R0,#0
    MOV R3,#80
cepl_editor_text_len_pair_290:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_editor_text_len_done_289
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_editor_text_len_done_289
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_editor_text_len_288
    JMP cepl_editor_text_len_pair_290
cepl_editor_text_len_288:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_editor_text_len_done_289
    ADD R0,#1
    ADD A0,#1
    JMP cepl_editor_text_len_288
cepl_editor_text_len_done_289:
    MOV [A3+12],R0
cepl_editor_while_begin_291:
    MOV R0,[A3+8]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_editor_while_end_292
    LEA A0,cepl_editor_array_namebuf
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    CALL A2,cepl_editor_fn_is_cont
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_editor_eq_zero_true_294
    JMP cepl_editor_if_end_293
cepl_editor_eq_zero_true_294:
    MOV R0,[A3+4]
    JZ R0,cepl_editor_eq_zero_true_296
    JMP cepl_editor_if_end_295
cepl_editor_eq_zero_true_296:
    MOV R0,[A3+16]
    LEA A0,cepl_editor_array_outbuf
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_str_19
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_fn_paint_name_return_20
cepl_editor_if_end_295:
    MOV R0,[A3+4]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_298
    JMP cepl_editor_if_end_297
cepl_editor_eq_true_298:
    MOV R0,[A3+8]
    MOV [A3+16],R0
cepl_editor_if_end_297:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV R0,[A3+20]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_editor_if_end_299
    MOV R0,#63
    MOV [A3+20],R0
cepl_editor_if_end_299:
    MOV R0,[A3+20]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_301
    JMP cepl_editor_if_end_300
cepl_editor_eq_true_301:
    MOV R0,#63
    MOV [A3+20],R0
cepl_editor_if_end_300:
cepl_editor_if_end_293:
    LEA A0,cepl_editor_array_outbuf
    MOV R1,[A3+8]
    ADD A0,R1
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
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_291
cepl_editor_while_end_292:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_if_end_302
    MOV R0,[A3+12]
    LEA A0,cepl_editor_array_outbuf
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_302:
cepl_editor_fn_paint_name_return_20:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_editor_fn_paint_header:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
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
    LEA A0,cepl_editor_str_20
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_width
    MOV R0,[A0]
    MOV [A3+4],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_304
    JMP cepl_editor_if_end_303
cepl_editor_eq_true_304:
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    MOV R1,#56
    LT R0,R1
    JZ R0,cepl_editor_if_else_305
    LEA A0,cepl_editor_str_21
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-2
    MOV [A0],R0
    JMP cepl_editor_if_end_306
cepl_editor_if_else_305:
    LEA A0,cepl_editor_str_22
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-12
    MOV [A0],R0
cepl_editor_if_end_306:
cepl_editor_if_end_303:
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
    JZ R0,cepl_editor_u32_eq_zero_309
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_310
cepl_editor_u32_eq_zero_309:
    MOV R0,#1
cepl_editor_u32_eq_done_310:
    JZ R0,cepl_editor_if_else_307
    LEA A0,cepl_editor_str_23
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_308
cepl_editor_if_else_307:
    LEA A0,cepl_editor_str_24
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV R1,#10
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_editor_abi_after_311
    JMP A1
cepl_editor_abi_after_311:
    LEA A0,cepl_editor_str_25
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV R0,[A3+4]
    CALL A2,cepl_editor_fn_paint_name
cepl_editor_if_end_308:
cepl_editor_fn_paint_header_return_21:
    MOV A2,[A3]
    ADD A3,#8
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
    JZ R0,cepl_editor_eq_true_314
    JMP cepl_editor_if_else_312
cepl_editor_eq_true_314:
    LEA A0,cepl_editor_str_26
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_313
cepl_editor_if_else_312:
    LEA A0,cepl_editor_data_save_notice
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_317
    JMP cepl_editor_if_else_315
cepl_editor_eq_true_317:
    LEA A0,cepl_editor_str_27
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_316
cepl_editor_if_else_315:
    LEA A0,cepl_editor_data_save_notice
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_320
    JMP cepl_editor_if_else_318
cepl_editor_eq_true_320:
    LEA A0,cepl_editor_str_28
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_319
cepl_editor_if_else_318:
    LEA A0,cepl_editor_data_save_notice
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_323
    JMP cepl_editor_if_else_321
cepl_editor_eq_true_323:
    LEA A0,cepl_editor_str_29
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_322
cepl_editor_if_else_321:
    LEA A0,cepl_editor_str_30
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_322:
cepl_editor_if_end_319:
cepl_editor_if_end_316:
cepl_editor_if_end_313:
cepl_editor_fn_paint_footer_return_22:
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
cepl_editor_while_begin_324:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_326
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_327
cepl_editor_u32_lt_heq_326:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_editor_u32_lt_done_327:
    JZ R0,cepl_editor_while_end_325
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
    JZ R0,cepl_editor_u32_eq_zero_329
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_330
cepl_editor_u32_eq_zero_329:
    MOV R0,#1
cepl_editor_u32_eq_done_330:
    JZ R0,cepl_editor_if_end_328
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    JMP cepl_editor_fn_line_start_return_23
cepl_editor_if_end_328:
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
    JZ R0,cepl_editor_eq_true_332
    JMP cepl_editor_if_end_331
cepl_editor_eq_true_332:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
cepl_editor_if_end_331:
    JMP cepl_editor_while_begin_324
cepl_editor_while_end_325:
cepl_editor_while_begin_333:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_335
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_336
cepl_editor_u32_lt_heq_335:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_editor_u32_lt_done_336:
    JZ R0,cepl_editor_while_end_334
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_338
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_339
cepl_editor_u32_eq_zero_338:
    MOV R0,#1
cepl_editor_u32_eq_done_339:
    JZ R0,cepl_editor_if_end_337
    MOV A0,#0
    JMP cepl_editor_fn_line_start_return_23
cepl_editor_if_end_337:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    MOV R0,#1
    MOV [A3+20],R0
cepl_editor_while_begin_340:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_342
    JMP cepl_editor_while_end_341
cepl_editor_eq_true_342:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_editor_u32_eq_zero_345
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_346
cepl_editor_u32_eq_zero_345:
    MOV R0,#1
cepl_editor_u32_eq_done_346:
    JZ R0,cepl_editor_if_else_343
    MOV R0,#0
    MOV [A3+20],R0
    JMP cepl_editor_if_end_344
cepl_editor_if_else_343:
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
    JZ R0,cepl_editor_eq_true_348
    JMP cepl_editor_if_end_347
cepl_editor_eq_true_348:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
cepl_editor_if_end_347:
cepl_editor_if_end_344:
    JMP cepl_editor_while_begin_340
cepl_editor_while_end_341:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#-1
    MOV [A1],A0
    JMP cepl_editor_while_begin_333
cepl_editor_while_end_334:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_editor_fn_line_start_return_23:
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
    JZ R2,cepl_editor_u32_lt_heq_350
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_351
cepl_editor_u32_lt_heq_350:
    LEA A1,cepl_editor_data_topline
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_351:
    JZ R0,cepl_editor_if_end_349
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
cepl_editor_if_end_349:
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
cepl_editor_while_begin_352:
    LEA A0,cepl_editor_data_row
    MOV R0,[A0]
    LEA A1,cepl_editor_data_temp
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_353
    MOV A0,#0
    LEA A1,cepl_editor_data_draw_skip
    MOV [A1],A0
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_355
    JMP cepl_editor_if_end_354
cepl_editor_eq_true_355:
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
    JZ R2,cepl_editor_u32_lt_heq_357
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_358
cepl_editor_u32_lt_heq_357:
    LEA A1,cepl_editor_data_leftcol
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_358:
    JZ R0,cepl_editor_if_end_356
    LEA A1,cepl_editor_data_leftcol
    MOV A0,[A1]
    LEA A1,cepl_editor_data_draw_skip
    MOV [A1],A0
cepl_editor_if_end_356:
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
    JZ R0,cepl_editor_eq_true_360
    JMP cepl_editor_if_end_359
cepl_editor_eq_true_360:
    JMP cepl_editor_fn_paint_rows_return_24
cepl_editor_if_end_359:
    LEA A0,cepl_editor_data_paint_erase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_362
    JMP cepl_editor_if_end_361
cepl_editor_eq_true_362:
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
    JZ R2,cepl_editor_addr_u16_low_363
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_364
cepl_editor_addr_u16_low_363:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_364:
    MOV [A1],A0
    LEA A0,cepl_editor_data_vc
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_366
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_367
cepl_editor_u32_lt_heq_366:
    LEA A1,cepl_editor_data_tmp32
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_367:
    JZ R0,cepl_editor_if_end_365
    LEA A0,cepl_editor_str_31
    TERMINAL TEXT A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_365:
cepl_editor_if_end_361:
    JMP cepl_editor_fn_paint_rows_return_24
cepl_editor_if_end_354:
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
    JZ R0,cepl_editor_eq_true_369
    JMP cepl_editor_if_end_368
cepl_editor_eq_true_369:
    JMP cepl_editor_fn_paint_rows_return_24
cepl_editor_if_end_368:
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_371
    JMP cepl_editor_if_end_370
cepl_editor_eq_true_371:
    JMP cepl_editor_fn_paint_rows_return_24
cepl_editor_if_end_370:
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
    JMP cepl_editor_while_begin_352
cepl_editor_while_end_353:
cepl_editor_fn_paint_rows_return_24:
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
cepl_editor_fn_place_cursor_return_25:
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
    JZ R0,cepl_editor_eq_true_373
    JMP cepl_editor_if_end_372
cepl_editor_eq_true_373:
    JMP cepl_editor_fn_update_view_return_26
cepl_editor_if_end_372:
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
    JZ R0,cepl_editor_u32_eq_zero_375
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_376
cepl_editor_u32_eq_zero_375:
    MOV R0,#0
cepl_editor_u32_eq_done_376:
    JZ R0,cepl_editor_if_end_374
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
cepl_editor_if_end_374:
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
    JZ R0,cepl_editor_u32_eq_zero_378
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_379
cepl_editor_u32_eq_zero_378:
    MOV R0,#0
cepl_editor_u32_eq_done_379:
    JZ R0,cepl_editor_if_end_377
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    LEA A1,cepl_editor_data_topline
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
cepl_editor_if_end_377:
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_381
    JMP cepl_editor_if_end_380
cepl_editor_eq_true_381:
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
    JZ R0,cepl_editor_u32_eq_zero_383
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_384
cepl_editor_u32_eq_zero_383:
    MOV R0,#0
cepl_editor_u32_eq_done_384:
    JZ R0,cepl_editor_if_end_382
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
    JZ R2,cepl_editor_u32_lt_heq_386
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_387
cepl_editor_u32_lt_heq_386:
    LEA A1,cepl_editor_data_cur_line
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_387:
    JZ R0,cepl_editor_if_end_385
    LEA A1,cepl_editor_data_old_line
    MOV A0,[A1]
    LEA A1,cepl_editor_data_paint_start
    MOV [A1],A0
cepl_editor_if_end_385:
cepl_editor_if_end_382:
cepl_editor_if_end_380:
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_388
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_389
cepl_editor_if_else_388:
    LEA A0,cepl_editor_data_old_dirty
    MOV R0,[A0]
    LEA A1,cepl_editor_data_dirty
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_else_390
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_391
cepl_editor_if_else_390:
    LEA A0,cepl_editor_data_old_notice
    MOV R0,[A0]
    LEA A1,cepl_editor_data_save_notice
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_else_392
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    JMP cepl_editor_if_end_393
cepl_editor_if_else_392:
    LEA A0,cepl_editor_data_old_exit
    MOV R0,[A0]
    LEA A1,cepl_editor_data_exit_armed
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_end_394
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_394:
cepl_editor_if_end_393:
cepl_editor_if_end_391:
cepl_editor_if_end_389:
    LEA A0,cepl_editor_data_old_dirty
    MOV R0,[A0]
    LEA A1,cepl_editor_data_dirty
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_end_395
    CALL A2,cepl_editor_fn_paint_header
cepl_editor_if_end_395:
    LEA A0,cepl_editor_data_paint_mode
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_396
    CALL A2,cepl_editor_fn_paint_rows
    LEA A0,cepl_editor_data_stop
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_398
    JMP cepl_editor_if_end_397
cepl_editor_eq_true_398:
    JMP cepl_editor_fn_update_view_return_26
cepl_editor_if_end_397:
cepl_editor_if_end_396:
    LEA A0,cepl_editor_data_old_notice
    MOV R0,[A0]
    LEA A1,cepl_editor_data_save_notice
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_else_399
    CALL A2,cepl_editor_fn_paint_footer
    JMP cepl_editor_if_end_400
cepl_editor_if_else_399:
    LEA A0,cepl_editor_data_old_exit
    MOV R0,[A0]
    LEA A1,cepl_editor_data_exit_armed
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_editor_if_end_401
    CALL A2,cepl_editor_fn_paint_footer
cepl_editor_if_end_401:
cepl_editor_if_end_400:
    CALL A2,cepl_editor_fn_place_cursor
    MOV R0,#1
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_fn_update_view_return_26:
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
    JZ R0,cepl_editor_if_end_402
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    JMP cepl_editor_fn_first_draw_return_27
cepl_editor_if_end_402:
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
    JZ R0,cepl_editor_eq_true_404
    JMP cepl_editor_if_end_403
cepl_editor_eq_true_404:
    JMP cepl_editor_fn_first_draw_return_27
cepl_editor_if_end_403:
    CALL A2,cepl_editor_fn_paint_footer
    CALL A2,cepl_editor_fn_place_cursor
    MOV R0,#1
    TERMINAL VISIBLE R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_fn_first_draw_return_27:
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
    JZ R0,cepl_editor_eq_zero_true_407
    JMP cepl_editor_if_else_405
cepl_editor_eq_zero_true_407:
    MOV R0,#228
    INPUT DOWN R0
    MOV [A3+16],R0
    JMP cepl_editor_if_pair_end_406
cepl_editor_if_else_405:
    JMP cepl_editor_fn_insert_text_return_28
cepl_editor_if_pair_end_406:
    INPUT TEXTLEN
    LEA A1,cepl_editor_data_text_len
    MOV [A1],R0
    LEA A0,cepl_editor_data_text_len
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_409
    JMP cepl_editor_if_end_408
cepl_editor_eq_zero_true_409:
    JMP cepl_editor_fn_insert_text_return_28
cepl_editor_if_end_408:
    MOV R0,#255
    LEA A0,cepl_editor_array_textbuf
    INPUT TEXTCOPY A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_410
    JMP cepl_editor_fn_insert_text_return_28
cepl_editor_if_end_410:
    MOV R0,#0
    MOV [A3+4],R0
cepl_editor_while_begin_411:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_412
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
    JZ R0,cepl_editor_eq_true_414
    JMP cepl_editor_if_end_413
cepl_editor_eq_true_414:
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
    JZ R0,cepl_editor_if_end_415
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
    JZ R0,cepl_editor_if_end_416
    LEA A0,cepl_editor_data_b
    MOV R0,[A0]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_editor_if_else_417
    JMP cepl_editor_if_end_418
cepl_editor_if_else_417:
    JMP cepl_editor_fn_insert_text_return_28
cepl_editor_if_end_418:
cepl_editor_if_end_416:
cepl_editor_if_end_415:
cepl_editor_if_end_413:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_411
cepl_editor_while_end_412:
    MOV R0,#0
    LEA A1,cepl_editor_data_required
    MOV [A1],R0
    MOV R0,#0
    MOV [A3+4],R0
cepl_editor_while_begin_419:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_420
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
    JZ R0,cepl_editor_eq_true_423
    JMP cepl_editor_if_else_421
cepl_editor_eq_true_423:
    LEA A0,cepl_editor_data_required
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_if_end_422
cepl_editor_if_else_421:
    MOV R0,[A3+8]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_426
    JMP cepl_editor_if_else_424
cepl_editor_eq_true_426:
    LEA A0,cepl_editor_data_required
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    JMP cepl_editor_if_end_425
cepl_editor_if_else_424:
    MOV R0,[A3+8]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_editor_if_else_427
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_430
    JMP cepl_editor_if_end_429
cepl_editor_eq_true_430:
    LEA A0,cepl_editor_data_required
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_editor_if_end_429:
    JMP cepl_editor_if_end_428
cepl_editor_if_else_427:
    MOV R0,[A3+8]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_editor_if_end_431
    LEA A0,cepl_editor_data_required
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_editor_if_end_431:
cepl_editor_if_end_428:
cepl_editor_if_end_425:
cepl_editor_if_end_422:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_419
cepl_editor_while_end_420:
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
cepl_editor_while_begin_432:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_text_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_while_end_433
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
    JZ R0,cepl_editor_eq_true_436
    JMP cepl_editor_if_else_434
cepl_editor_eq_true_436:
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
    JMP cepl_editor_if_end_435
cepl_editor_if_else_434:
    MOV R0,[A3+8]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_439
    JMP cepl_editor_if_else_437
cepl_editor_eq_true_439:
    MOV R2,#0
cepl_editor_count_begin_440:
    MOV R0,R2
    MOV R1,#4
    LT R0,R1
    JZ R0,cepl_editor_count_end_441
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
    JMP cepl_editor_count_begin_440
cepl_editor_count_end_441:
    MOV [A3+12],R2
    JMP cepl_editor_if_end_438
cepl_editor_if_else_437:
    MOV R0,[A3+8]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_editor_if_else_442
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_445
    JMP cepl_editor_if_end_444
cepl_editor_eq_true_445:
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
cepl_editor_if_end_444:
    JMP cepl_editor_if_end_443
cepl_editor_if_else_442:
    MOV R0,[A3+8]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_editor_if_end_446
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
cepl_editor_if_end_446:
cepl_editor_if_end_443:
cepl_editor_if_end_438:
cepl_editor_if_end_435:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_432
cepl_editor_while_end_433:
    LEA A0,cepl_editor_data_ti_nlen
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_448
    JMP cepl_editor_if_end_447
cepl_editor_eq_zero_true_448:
    JMP cepl_editor_fn_insert_text_return_28
cepl_editor_if_end_447:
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
    JZ R0,cepl_editor_eq_true_450
    JMP cepl_editor_if_end_449
cepl_editor_eq_true_450:
    CALL A2,cepl_editor_fn_update_view
cepl_editor_if_end_449:
cepl_editor_fn_insert_text_return_28:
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
cepl_editor_text_len_pair_453:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_editor_text_len_done_452
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_editor_text_len_done_452
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_editor_text_len_451
    JMP cepl_editor_text_len_pair_453
cepl_editor_text_len_451:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_editor_text_len_done_452
    ADD R0,#1
    ADD A0,#1
    JMP cepl_editor_text_len_451
cepl_editor_text_len_done_452:
    MOV [A3],R0
    MOV R0,[A3]
    MOV R1,#6
    LT R0,R1
    JZ R0,cepl_editor_if_end_454
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_29
cepl_editor_if_end_454:
    LEA A0,cepl_editor_array_mimebuf
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#116
    SUB R0,R1
    JZ R0,cepl_editor_if_end_455
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_29
cepl_editor_if_end_455:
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
    JZ R0,cepl_editor_if_end_456
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_29
cepl_editor_if_end_456:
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
    JZ R0,cepl_editor_if_end_457
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_29
cepl_editor_if_end_457:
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
    JZ R0,cepl_editor_if_end_458
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_29
cepl_editor_if_end_458:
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
    JZ R0,cepl_editor_if_end_459
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_29
cepl_editor_if_end_459:
cepl_editor_while_begin_460:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_editor_while_end_461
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
    JZ R0,cepl_editor_if_end_462
    MOV R0,#122
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_463
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_463:
cepl_editor_if_end_462:
    MOV R0,[A3+8]
    MOV R1,#48
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_464
    MOV R0,#57
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_465
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_465:
cepl_editor_if_end_464:
    MOV R0,[A3+4]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_467
    JMP cepl_editor_if_end_466
cepl_editor_eq_true_467:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_469
    JMP cepl_editor_if_end_468
cepl_editor_eq_zero_true_469:
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_29
cepl_editor_if_end_468:
cepl_editor_if_end_466:
    MOV R0,[A3+8]
    MOV R1,#46
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_471
    JMP cepl_editor_if_end_470
cepl_editor_eq_true_471:
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_470:
    MOV R0,[A3+8]
    MOV R1,#45
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_473
    JMP cepl_editor_if_end_472
cepl_editor_eq_true_473:
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_472:
    MOV R0,[A3+8]
    MOV R1,#43
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_475
    JMP cepl_editor_if_end_474
cepl_editor_eq_true_475:
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_474:
    MOV R0,[A3+8]
    MOV R1,#95
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_477
    JMP cepl_editor_if_end_476
cepl_editor_eq_true_477:
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_476:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_479
    JMP cepl_editor_if_end_478
cepl_editor_eq_zero_true_479:
    MOV R0,#0
    JMP cepl_editor_fn_valid_type_return_29
cepl_editor_if_end_478:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_editor_while_begin_460
cepl_editor_while_end_461:
    MOV R0,#1
cepl_editor_fn_valid_type_return_29:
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
    JZ R0,cepl_editor_u32_eq_zero_481
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_482
cepl_editor_u32_eq_zero_481:
    MOV R0,#1
cepl_editor_u32_eq_done_482:
    JZ R0,cepl_editor_if_end_480
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_480:
    LEA A0,cepl_editor_array_mimebuf
    LEA A1,cepl_editor_str_32
    MOV R3,#129
    JZ R3,cepl_editor_text_copy_trunc_486
cepl_editor_text_copy_483:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_editor_text_copy_last_484
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_editor_text_copy_fit_485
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
    JMP cepl_editor_text_copy_483
cepl_editor_text_copy_last_484:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_editor_text_copy_fit_485
    JMP cepl_editor_text_copy_trunc_486
cepl_editor_text_copy_fit_485:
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
    JMP cepl_editor_text_copy_done_487
cepl_editor_text_copy_trunc_486:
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
cepl_editor_text_copy_done_487:
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    ADD A3,#-8
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_editor_str_33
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
    JZ R0,cepl_editor_if_end_488
    LEA A0,cepl_editor_str_34
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_489
    JMP A1
cepl_editor_abi_after_489:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_488:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_490
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_490:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_493
    JMP cepl_editor_if_else_491
cepl_editor_eq_zero_true_493:
    MOV R0,#129
    LEA A0,cepl_editor_array_mimebuf
    FILE META_TEXT A0 R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_495
    JMP cepl_editor_if_end_494
cepl_editor_eq_true_495:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_494:
    CALL A2,cepl_editor_fn_valid_type
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_496
    LEA A0,cepl_editor_str_35
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_497
    JMP A1
cepl_editor_abi_after_497:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_496:
    JMP cepl_editor_if_end_492
cepl_editor_if_else_491:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_if_end_498
    LEA A0,cepl_editor_str_36
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_499
    JMP A1
cepl_editor_abi_after_499:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_498:
cepl_editor_if_end_492:
    ADD A3,#-8
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_editor_str_37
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
    JZ R0,cepl_editor_if_end_500
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_500:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_501
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_501:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_504
    JMP cepl_editor_if_else_502
cepl_editor_eq_zero_true_504:
    LEA A0,cepl_editor_str_38
    FILE META_EQUALS A0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_505
    LEA A0,cepl_editor_str_39
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_506
    JMP A1
cepl_editor_abi_after_506:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_505:
    JMP cepl_editor_if_end_503
cepl_editor_if_else_502:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_if_end_507
    LEA A0,cepl_editor_str_36
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_508
    JMP A1
cepl_editor_abi_after_508:
    MOV R0,#0
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    JMP cepl_editor_fn_check_metadata_return_30
cepl_editor_if_end_507:
cepl_editor_if_end_503:
    MOV R0,#1
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
cepl_editor_fn_check_metadata_return_30:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_read_name:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    FILE NAME_GET A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_509
    MOV R0,#1
    JMP cepl_editor_fn_read_name_return_31
cepl_editor_if_end_509:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_510
    MOV R0,#1
    JMP cepl_editor_fn_read_name_return_31
cepl_editor_if_end_510:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_511
    MOV R0,#1
    JMP cepl_editor_fn_read_name_return_31
cepl_editor_if_end_511:
    MOV R0,#161
    LEA A0,cepl_editor_array_namebuf
    FILE NAME_DATA A0 R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_513
    JMP cepl_editor_if_end_512
cepl_editor_eq_true_513:
    MOV R0,#1
    JMP cepl_editor_fn_read_name_return_31
cepl_editor_if_end_512:
    MOV R0,#0
cepl_editor_fn_read_name_return_31:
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
    CALL A2,cepl_editor_fn_read_name
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_514
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_514:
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
    JZ R0,cepl_editor_if_end_515
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_515:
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
    LEA A0,cepl_editor_str_40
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
    JZ R0,cepl_editor_if_end_516
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_516:
    CALL A2,cepl_editor_fn_waitfile
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_517
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_517:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_520
    JMP cepl_editor_if_else_518
cepl_editor_eq_zero_true_520:
    MOV R0,#129
    LEA A0,cepl_editor_array_desc_buf
    FILE META_TEXT A0 R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_522
    JMP cepl_editor_if_end_521
cepl_editor_eq_true_522:
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_521:
    JMP cepl_editor_if_end_519
cepl_editor_if_else_518:
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_if_end_523
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_523:
cepl_editor_if_end_519:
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
cepl_editor_while_begin_524:
    LEA A0,cepl_editor_data_more
    MOV R0,[A0]
    JZ R0,cepl_editor_while_end_525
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
    JZ R0,cepl_editor_if_end_526
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_526:
    CALL A2,cepl_editor_fn_request_ok
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_527
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_527:
    FILE SUBJECT_COUNT
    MOV [A3+4],R0
    FILE SUBJECT_MORE
    LEA A1,cepl_editor_data_more
    MOV [A1],R0
    MOV R0,[A3+4]
    JZ R0,cepl_editor_eq_zero_true_530
    JMP cepl_editor_if_else_528
cepl_editor_eq_zero_true_530:
    LEA A0,cepl_editor_data_more
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_531
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_531:
    JMP cepl_editor_if_end_529
cepl_editor_if_else_528:
    MOV R0,#0
    MOV R1,#192
    LEA A0,cepl_editor_array_rbuf
    FILE SUBJECT_DATA R0 A0 R1
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_533
    JMP cepl_editor_if_end_532
cepl_editor_eq_true_533:
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_532:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_if_end_534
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
cepl_editor_if_end_534:
    MOV R0,#0
    MOV [A3+8],R0
cepl_editor_while_begin_535:
    MOV R0,[A3+8]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_editor_while_end_536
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
    JZ R0,cepl_editor_eq_true_538
    JMP cepl_editor_if_end_537
cepl_editor_eq_true_538:
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_537:
    MOV R0,[A3+12]
    MOV R1,#248
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_539
    MOV R0,#1
    JMP cepl_editor_fn_defaults_return_32
cepl_editor_if_end_539:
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
    JMP cepl_editor_while_begin_535
cepl_editor_while_end_536:
cepl_editor_if_end_529:
    JMP cepl_editor_while_begin_524
cepl_editor_while_end_525:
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
cepl_editor_fn_defaults_return_32:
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
    JZ R0,cepl_editor_if_end_540
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_33
cepl_editor_if_end_540:
    LEA A0,cepl_editor_array_mimebuf
    LEA A1,cepl_editor_data_doc_type
    MOV [A1],A0
    ADD A3,#-8
    LEA A1,cepl_editor_data_doc_type
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_editor_str_38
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
    JZ R0,cepl_editor_if_end_541
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_33
cepl_editor_if_end_541:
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
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_544
cepl_editor_u32_eq_zero_543:
    MOV R0,#0
cepl_editor_u32_eq_done_544:
    JZ R0,cepl_editor_if_end_542
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    RESOURCESAVE REVISION A0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_545
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_33
cepl_editor_if_end_545:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_547
    JMP cepl_editor_if_end_546
cepl_editor_eq_true_547:
    CALL A2,cepl_editor_fn_defaults
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_548
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_33
cepl_editor_if_end_548:
cepl_editor_if_end_546:
cepl_editor_if_end_542:
    MOV R0,[A3+4]
    LEA A1,cepl_editor_data_doclen
    MOV A0,[A1]
    RESOURCESAVE BEGIN_SAVE A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_549
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JMP cepl_editor_fn_save_doc_return_33
cepl_editor_if_end_549:
cepl_editor_while_begin_550:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_552
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_553
cepl_editor_u32_lt_heq_552:
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_553:
    JZ R0,cepl_editor_while_end_551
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
    JZ R2,cepl_editor_u32_lt_heq_555
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_556
cepl_editor_u32_lt_heq_555:
    MOV R2,#192
    MOV R3,#0
    LT R0,R2
cepl_editor_u32_lt_done_556:
    JZ R0,cepl_editor_if_end_554
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_doc_low16
    MOV [A3+12],R0
cepl_editor_if_end_554:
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
    JZ R0,cepl_editor_if_end_557
    RESOURCESAVE ABORT_SAVE
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_33
cepl_editor_if_end_557:
    MOV R0,[A3+12]
    LEA A0,cepl_editor_array_rbuf
    RESOURCESAVE APPEND A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_558
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_33
cepl_editor_if_end_558:
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_editor_addr_u16_low_559
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_560
cepl_editor_addr_u16_low_559:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_560:
    MOV [A1],A0
    JMP cepl_editor_while_begin_550
cepl_editor_while_end_551:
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
    JZ R0,cepl_editor_u32_eq_zero_562
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_563
cepl_editor_u32_eq_zero_562:
    MOV R0,#1
cepl_editor_u32_eq_done_563:
    JZ R0,cepl_editor_if_end_561
    MOV R0,#1
    JMP cepl_editor_fn_save_doc_return_33
cepl_editor_if_end_561:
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
cepl_editor_fn_save_doc_return_33:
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
    MOV R0,#0
    LEA A1,cepl_editor_data_exit_armed
    MOV [A1],R0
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
    JZ R0,cepl_editor_u32_eq_zero_565
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_566
cepl_editor_u32_eq_zero_565:
    MOV R0,#1
cepl_editor_u32_eq_done_566:
    JZ R0,cepl_editor_if_end_564
    MOV R0,#1
    MOV [A3+12],R0
cepl_editor_if_end_564:
    MOV R0,[A3+12]
    JZ R0,cepl_editor_eq_zero_true_568
    JMP cepl_editor_if_end_567
cepl_editor_eq_zero_true_568:
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_570
    JMP cepl_editor_if_end_569
cepl_editor_eq_zero_true_570:
    MOV R0,#3
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
    CALL A2,cepl_editor_fn_update_view
    JMP cepl_editor_fn_do_save_return_34
cepl_editor_if_end_569:
cepl_editor_if_end_567:
    MOV R0,[A3+4]
    CALL A2,cepl_editor_fn_save_doc
    MOV [A3+8],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
    MOV R0,[A3+8]
    MOV R1,#512
    SUB R0,R1
    JZ R0,cepl_editor_if_end_571
    MOV R0,#2
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_session_save_error
    MOV [A1],R0
    MOV R0,[A3+8]
    JZ R0,cepl_editor_eq_zero_true_573
    JMP cepl_editor_if_end_572
cepl_editor_eq_zero_true_573:
    MOV R0,#1
    LEA A1,cepl_editor_data_save_notice
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_session_save_error
    MOV [A1],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_575
    JMP cepl_editor_if_end_574
cepl_editor_eq_true_575:
    MOV R0,#161
    LEA A0,cepl_editor_array_namebuf
    RESOURCESAVE GET_NAME A0 R0
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_576
    LEA A0,cepl_editor_array_namebuf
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
cepl_editor_if_end_576:
cepl_editor_if_end_574:
cepl_editor_if_end_572:
cepl_editor_if_end_571:
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_579
    JMP cepl_editor_if_else_577
cepl_editor_eq_true_579:
    CALL A2,cepl_editor_fn_first_draw
    JMP cepl_editor_if_end_578
cepl_editor_if_else_577:
    CALL A2,cepl_editor_fn_update_view
cepl_editor_if_end_578:
cepl_editor_fn_do_save_return_34:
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
    JZ R0,cepl_editor_if_end_580
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_editor_if_end_581
    MOV R0,#0
    LEA A1,cepl_editor_data_page_goal_valid
    MOV [A1],R0
cepl_editor_if_end_581:
cepl_editor_if_end_580:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#59
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_583
    JMP cepl_editor_if_end_582
cepl_editor_eq_true_583:
    MOV R0,#0
    CALL A2,cepl_editor_fn_do_save
    JMP cepl_editor_fn_on_key_return_35
cepl_editor_if_end_582:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#60
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_585
    JMP cepl_editor_if_end_584
cepl_editor_eq_true_585:
    MOV R0,#1
    CALL A2,cepl_editor_fn_do_save
    JMP cepl_editor_fn_on_key_return_35
cepl_editor_if_end_584:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#22
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_587
    JMP cepl_editor_if_end_586
cepl_editor_eq_true_587:
    MOV R0,#224
    INPUT DOWN R0
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    LEA A0,cepl_editor_data_temp
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_590
    JMP cepl_editor_if_else_588
cepl_editor_eq_zero_true_590:
    MOV R0,#228
    INPUT DOWN R0
    LEA A1,cepl_editor_data_temp
    MOV [A1],R0
    JMP cepl_editor_if_pair_end_589
cepl_editor_if_else_588:
    MOV R0,#0
    CALL A2,cepl_editor_fn_do_save
    JMP cepl_editor_fn_on_key_return_35
cepl_editor_if_pair_end_589:
cepl_editor_if_end_586:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#41
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_592
    JMP cepl_editor_if_end_591
cepl_editor_eq_true_592:
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_595
    JMP cepl_editor_if_else_593
cepl_editor_eq_zero_true_595:
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    JMP cepl_editor_if_end_594
cepl_editor_if_else_593:
    LEA A0,cepl_editor_data_exit_armed
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_598
    JMP cepl_editor_if_else_596
cepl_editor_eq_true_598:
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    JMP cepl_editor_if_end_597
cepl_editor_if_else_596:
    MOV R0,#1
    LEA A1,cepl_editor_data_exit_armed
    MOV [A1],R0
    CALL A2,cepl_editor_fn_update_view
cepl_editor_if_end_597:
cepl_editor_if_end_594:
    JMP cepl_editor_fn_on_key_return_35
cepl_editor_if_end_591:
    MOV R0,#0
    LEA A1,cepl_editor_data_exit_armed
    MOV [A1],R0
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_600
    JMP cepl_editor_if_end_599
cepl_editor_eq_true_600:
    MOV R0,#0
    TEXTINPUT LEFT R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_599:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_602
    JMP cepl_editor_if_end_601
cepl_editor_eq_true_602:
    MOV R0,#0
    TEXTINPUT RIGHT R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_601:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_604
    JMP cepl_editor_if_end_603
cepl_editor_eq_true_604:
    MOV R0,#0
    TEXTINPUT UP R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_603:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_606
    JMP cepl_editor_if_end_605
cepl_editor_eq_true_606:
    MOV R0,#0
    TEXTINPUT DOWN R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_605:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#75
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_608
    JMP cepl_editor_if_end_607
cepl_editor_eq_true_608:
    MOV R0,#0
    CALL A2,cepl_editor_fn_page_move
cepl_editor_if_end_607:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#78
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_610
    JMP cepl_editor_if_end_609
cepl_editor_eq_true_610:
    MOV R0,#1
    CALL A2,cepl_editor_fn_page_move
cepl_editor_if_end_609:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#74
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_612
    JMP cepl_editor_if_end_611
cepl_editor_eq_true_612:
    MOV R0,#0
    TEXTINPUT LINE_HOME R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_611:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#77
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_614
    JMP cepl_editor_if_end_613
cepl_editor_eq_true_614:
    MOV R0,#0
    TEXTINPUT LINE_END R0
    LEA A1,cepl_editor_data_ti_status
    MOV [A1],R0
cepl_editor_if_end_613:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#42
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_616
    JMP cepl_editor_if_end_615
cepl_editor_eq_true_616:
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
    JZ R0,cepl_editor_u32_eq_zero_618
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_619
cepl_editor_u32_eq_zero_618:
    MOV R0,#0
cepl_editor_u32_eq_done_619:
    JZ R0,cepl_editor_if_end_617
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
    JZ R0,cepl_editor_eq_true_622
    JMP cepl_editor_if_else_620
cepl_editor_eq_true_622:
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
    JMP cepl_editor_if_end_621
cepl_editor_if_else_620:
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
cepl_editor_if_end_621:
    MOV R0,#5
    CALL A2,cepl_editor_fn_ti_erase
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_623
    MOV R0,#0
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_623:
cepl_editor_if_end_617:
cepl_editor_if_end_615:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#76
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_625
    JMP cepl_editor_if_end_624
cepl_editor_eq_true_625:
    LEA A0,cepl_editor_data_pos
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_editor_u32_lt_heq_627
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_628
cepl_editor_u32_lt_heq_627:
    LEA A1,cepl_editor_data_doclen
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_628:
    JZ R0,cepl_editor_if_end_626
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
    JZ R0,cepl_editor_eq_true_630
    JMP cepl_editor_if_end_629
cepl_editor_eq_true_630:
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_paint_erase
    MOV [A1],R0
cepl_editor_if_end_629:
    MOV R0,#6
    CALL A2,cepl_editor_fn_ti_erase
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_631
    MOV R0,#0
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_631:
cepl_editor_if_end_626:
cepl_editor_if_end_624:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_633
    JMP cepl_editor_if_end_632
cepl_editor_eq_true_633:
    MOV R0,#1
    LEA A0,cepl_editor_array_ti_lf
    CALL A2,cepl_editor_fn_ti_insert
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_635
    JMP cepl_editor_if_end_634
cepl_editor_eq_true_635:
    MOV R0,#2
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_634:
cepl_editor_if_end_632:
    LEA A0,cepl_editor_data_key
    MOV R0,[A0]
    MOV R1,#43
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_637
    JMP cepl_editor_if_end_636
cepl_editor_eq_true_637:
    MOV R0,#4
    LEA A0,cepl_editor_array_ti_spaces
    CALL A2,cepl_editor_fn_ti_insert
    LEA A1,cepl_editor_data_ti_attempt
    MOV [A1],R0
    LEA A0,cepl_editor_data_ti_attempt
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_639
    JMP cepl_editor_if_end_638
cepl_editor_eq_true_639:
    MOV R0,#3
    LEA A1,cepl_editor_data_paint_mode
    MOV [A1],R0
cepl_editor_if_end_638:
cepl_editor_if_end_636:
    CALL A2,cepl_editor_fn_sync_doc
    CALL A2,cepl_editor_fn_update_view
cepl_editor_fn_on_key_return_35:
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
    JZ R0,cepl_editor_eq_zero_true_641
    JMP cepl_editor_if_end_640
cepl_editor_eq_zero_true_641:
    TERMINAL COLUMNS
    LEA A1,cepl_editor_data_wcol
    MOV [A1],R0
    TERMINAL ROWS
    LEA A1,cepl_editor_data_wrow
    MOV [A1],R0
cepl_editor_if_end_640:
cepl_editor_fn_get_profile_return_36:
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
    JZ R0,cepl_editor_eq_zero_true_643
    JMP cepl_editor_if_end_642
cepl_editor_eq_zero_true_643:
    CALL A2,cepl_editor_fn_get_profile
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_644
    LEA A0,cepl_editor_str_41
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_645
    JMP A1
cepl_editor_abi_after_645:
    MOV R0,#401
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_ui_loop_return_37
cepl_editor_if_end_644:
cepl_editor_if_end_642:
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    MOV R1,#40
    LT R0,R1
    JZ R0,cepl_editor_if_end_646
    LEA A0,cepl_editor_str_42
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_647
    JMP A1
cepl_editor_abi_after_647:
    MOV R0,#402
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_ui_loop_return_37
cepl_editor_if_end_646:
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    MOV R1,#7
    LT R0,R1
    JZ R0,cepl_editor_if_end_648
    LEA A0,cepl_editor_str_43
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_649
    JMP A1
cepl_editor_abi_after_649:
    MOV R0,#403
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_ui_loop_return_37
cepl_editor_if_end_648:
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
    JZ R3,cepl_editor_event_bounded_650
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_editor_event_done_651
cepl_editor_event_bounded_650:
    LEA A0,cepl_editor_array_ti_view
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_editor_abi_after_652
    JMP A1
cepl_editor_abi_after_652:
cepl_editor_event_done_651:
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R2
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_653
    MOV R0,#404
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    JMP cepl_editor_fn_ui_loop_return_37
cepl_editor_if_end_653:
    CALL A2,cepl_editor_fn_first_draw
cepl_editor_while_begin_654:
    LEA A0,cepl_editor_data_stop
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_656
    JMP cepl_editor_while_end_655
cepl_editor_eq_zero_true_656:
    MOV R0,#255
    LEA A0,cepl_editor_array_events
    TERMINAL POLL_UI A0 R0
    LEA A1,cepl_editor_data_len
    MOV [A1],R0
    LEA A0,cepl_editor_data_len
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_659
    JMP cepl_editor_if_else_657
cepl_editor_eq_true_659:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_editor_event_bounded_660
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_editor_event_done_661
cepl_editor_event_bounded_660:
    LEA A0,cepl_editor_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_editor_abi_after_662
    JMP A1
cepl_editor_abi_after_662:
cepl_editor_event_done_661:
    LEA A1,cepl_editor_data_ep
    MOV [A1],R0
    LEA A1,cepl_editor_data_op
    MOV [A1],R1
    LEA A1,cepl_editor_data_len
    MOV [A1],R3
    LEA A1,cepl_editor_data_io
    MOV [A1],R2
    JMP cepl_editor_if_end_658
cepl_editor_if_else_657:
    MOV R0,#0
    LEA A1,cepl_editor_data_io
    MOV [A1],R0
    TERMINAL UI_ENDPOINT
    LEA A1,cepl_editor_data_ep
    MOV [A1],R0
    TERMINAL UI_OPCODE
    LEA A1,cepl_editor_data_op
    MOV [A1],R0
cepl_editor_if_end_658:
    LEA A0,cepl_editor_data_io
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_663
    LEA A0,cepl_editor_data_io
    MOV R0,[A0]
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
    JMP cepl_editor_if_end_664
cepl_editor_if_else_663:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_667
    JMP cepl_editor_if_else_665
cepl_editor_eq_zero_true_667:
    LEA A0,cepl_editor_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_669
    JMP cepl_editor_if_end_668
cepl_editor_eq_true_669:
    MOV R0,#301
    LEA A1,cepl_editor_data_failed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_editor_data_stop
    MOV [A1],R0
cepl_editor_if_end_668:
    JMP cepl_editor_if_end_666
cepl_editor_if_else_665:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_672
    JMP cepl_editor_if_else_670
cepl_editor_eq_true_672:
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
    JZ R0,cepl_editor_eq_zero_true_674
    JMP cepl_editor_if_end_673
cepl_editor_eq_zero_true_674:
    INPUT KIND
    LEA A1,cepl_editor_data_kind
    MOV [A1],R0
    LEA A0,cepl_editor_data_kind
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_676
    JMP cepl_editor_if_end_675
cepl_editor_eq_true_676:
    CALL A2,cepl_editor_fn_on_key
cepl_editor_if_end_675:
cepl_editor_if_end_673:
    JMP cepl_editor_if_end_671
cepl_editor_if_else_670:
    LEA A0,cepl_editor_data_ep
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_679
    JMP cepl_editor_if_else_677
cepl_editor_eq_true_679:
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
    JZ R0,cepl_editor_eq_zero_true_681
    JMP cepl_editor_if_end_680
cepl_editor_eq_zero_true_681:
    INPUT KIND
    LEA A1,cepl_editor_data_kind
    MOV [A1],R0
    LEA A0,cepl_editor_data_kind
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_683
    JMP cepl_editor_if_end_682
cepl_editor_eq_true_683:
    CALL A2,cepl_editor_fn_insert_text
cepl_editor_if_end_682:
cepl_editor_if_end_680:
    JMP cepl_editor_if_end_678
cepl_editor_if_else_677:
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
cepl_editor_if_end_678:
cepl_editor_if_end_671:
cepl_editor_if_end_666:
cepl_editor_if_end_664:
    JMP cepl_editor_while_begin_654
cepl_editor_while_end_655:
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
cepl_editor_fn_ui_loop_return_37:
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
    JZ R0,cepl_editor_if_end_684
    LEA A0,cepl_editor_str_44
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_685
    JMP A1
cepl_editor_abi_after_685:
    JMP cepl_editor_fn_edit_return_38
cepl_editor_if_end_684:
    CALL A2,cepl_editor_fn_doc_init
    LEA A0,cepl_editor_data_doc_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_686
    JMP cepl_editor_fn_edit_return_38
cepl_editor_if_end_686:
    CALL A2,cepl_editor_fn_load_doc
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_687
    CALL A2,cepl_editor_fn_cleanup
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_edit_return_38
cepl_editor_if_end_687:
    CALL A2,cepl_editor_fn_cleanup
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_688
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_edit_return_38
cepl_editor_if_end_688:
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_689
    LEA A0,cepl_editor_str_44
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_690
    JMP A1
cepl_editor_abi_after_690:
    CALL A2,cepl_editor_fn_doc_release
    JMP cepl_editor_fn_edit_return_38
cepl_editor_if_end_689:
    LEA A0,cepl_editor_array_namebuf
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
    JZ R0,cepl_editor_u32_eq_zero_692
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_693
cepl_editor_u32_eq_zero_692:
    MOV R0,#0
cepl_editor_u32_eq_done_693:
    JZ R0,cepl_editor_if_end_691
    CALL A2,cepl_editor_fn_read_name
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
cepl_editor_if_end_691:
    CALL A2,cepl_editor_fn_ui_loop
    CALL A2,cepl_editor_fn_cleanup
    CALL A2,cepl_editor_fn_doc_release
    LEA A0,cepl_editor_data_failed
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_694
    LEA A0,cepl_editor_str_45
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_696
    JMP A1
cepl_editor_abi_after_696:
    MOV R1,#10
    LEA A0,cepl_editor_data_failed
    MOV R0,[A0]
    MOV A1,#ABI_PRINT16
    LEA A2,cepl_editor_abi_after_697
    JMP A1
cepl_editor_abi_after_697:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_698
    JMP A1
cepl_editor_abi_after_698:
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    JMP cepl_editor_if_end_695
cepl_editor_if_else_694:
    LEA A0,cepl_editor_data_handlev
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_699
    LEA A0,cepl_editor_str_46
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_701
    JMP A1
cepl_editor_abi_after_701:
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    JMP cepl_editor_if_end_700
cepl_editor_if_else_699:
    LEA A0,cepl_editor_data_session_save_error
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_702
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    JMP cepl_editor_if_end_703
cepl_editor_if_else_702:
    LEA A0,cepl_editor_data_dirty
    MOV R0,[A0]
    JZ R0,cepl_editor_if_else_704
    MOV R0,#3
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    JMP cepl_editor_if_end_705
cepl_editor_if_else_704:
    MOV R0,#2
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    LEA A0,cepl_editor_data_session_saved
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_706
    MOV R0,#1
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
cepl_editor_if_end_706:
cepl_editor_if_end_705:
cepl_editor_if_end_703:
    LEA A0,cepl_editor_str_47
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_707
    JMP A1
cepl_editor_abi_after_707:
    MOV R1,#10
    LEA A0,cepl_editor_data_ti_edit_count
    MOV R0,[A0]
    MOV A1,#ABI_PRINT16
    LEA A2,cepl_editor_abi_after_708
    JMP A1
cepl_editor_abi_after_708:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_709
    JMP A1
cepl_editor_abi_after_709:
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
    JZ R0,cepl_editor_u32_eq_zero_711
    MOV R0,#1
    JMP cepl_editor_u32_eq_done_712
cepl_editor_u32_eq_zero_711:
    MOV R0,#0
cepl_editor_u32_eq_done_712:
    JZ R0,cepl_editor_if_end_710
    LEA A0,cepl_editor_str_48
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_713
    JMP A1
cepl_editor_abi_after_713:
    MOV R1,#10
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    MOV A1,#ABI_PRINT32
    LEA A2,cepl_editor_abi_after_714
    JMP A1
cepl_editor_abi_after_714:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_715
    JMP A1
cepl_editor_abi_after_715:
cepl_editor_if_end_710:
    LEA A0,cepl_editor_str_49
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_716
    JMP A1
cepl_editor_abi_after_716:
cepl_editor_if_end_700:
cepl_editor_if_end_695:
cepl_editor_fn_edit_return_38:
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
    LEA A0,cepl_editor_str_50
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
    JZ R0,cepl_editor_if_end_717
    LEA A0,cepl_editor_str_51
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_718
    JMP A1
cepl_editor_abi_after_718:
    JMP cepl_editor_fn_browse_return_39
cepl_editor_if_end_717:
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
cepl_editor_while_begin_719:
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_721
    JMP cepl_editor_while_end_720
cepl_editor_eq_true_721:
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
    JZ R0,cepl_editor_u32_eq_zero_723
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_724
cepl_editor_u32_eq_zero_723:
    MOV R0,#1
cepl_editor_u32_eq_done_724:
    JZ R0,cepl_editor_if_end_722
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    JMP cepl_editor_fn_browse_return_39
cepl_editor_if_end_722:
    LEA A1,cepl_editor_data_picked_id
    MOV A0,[A1]
    CALL A2,cepl_editor_fn_open_resource
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_726
    JMP cepl_editor_if_end_725
cepl_editor_eq_true_726:
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    JMP cepl_editor_fn_browse_return_39
cepl_editor_if_end_725:
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    MOV R1,#80
    LT R0,R1
    JZ R0,cepl_editor_if_end_727
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    JMP cepl_editor_fn_browse_return_39
cepl_editor_if_end_727:
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    MOV R1,#30
    LT R0,R1
    JZ R0,cepl_editor_if_end_728
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    JMP cepl_editor_fn_browse_return_39
cepl_editor_if_end_728:
    LEA A0,cepl_editor_data_session_saved
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_731
    JMP cepl_editor_if_else_729
cepl_editor_eq_true_731:
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
    RESOURCESELECT REFRESH A0
    LEA A1,cepl_editor_data_picked_id
    MOV [A1],A0
    JMP cepl_editor_if_end_730
cepl_editor_if_else_729:
    RESOURCESELECT RESUME
    LEA A1,cepl_editor_data_picked_id
    MOV [A1],A0
cepl_editor_if_end_730:
    RESOURCESELECT LAST_STATUS
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
    JMP cepl_editor_while_begin_719
cepl_editor_while_end_720:
    MOV R0,#0
    LEA A1,cepl_editor_data_host_ready
    MOV [A1],R0
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_733
    JMP cepl_editor_if_end_732
cepl_editor_eq_true_733:
    LEA A0,cepl_editor_str_52
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_734
    JMP A1
cepl_editor_abi_after_734:
cepl_editor_if_end_732:
    LEA A0,cepl_editor_data_pick_status
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_736
    JMP cepl_editor_if_end_735
cepl_editor_eq_true_736:
    LEA A0,cepl_editor_str_53
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_737
    JMP A1
cepl_editor_abi_after_737:
cepl_editor_if_end_735:
cepl_editor_fn_browse_return_39:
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
    JZ R3,cepl_editor_text_copy_trunc_741
cepl_editor_text_copy_738:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_editor_text_copy_last_739
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_editor_text_copy_fit_740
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
    JMP cepl_editor_text_copy_738
cepl_editor_text_copy_last_739:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_editor_text_copy_fit_740
    JMP cepl_editor_text_copy_trunc_741
cepl_editor_text_copy_fit_740:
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
    JMP cepl_editor_text_copy_done_742
cepl_editor_text_copy_trunc_741:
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
cepl_editor_text_copy_done_742:
    LEA A1,cepl_editor_data_statusv
    MOV [A1],R0
    LEA A0,cepl_editor_data_statusv
    MOV R0,[A0]
    JZ R0,cepl_editor_if_end_743
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
    JMP cepl_editor_fn_new_typed_return_40
cepl_editor_if_end_743:
    CALL A2,cepl_editor_fn_valid_type
    LEA A1,cepl_editor_data_ok
    MOV [A1],R0
    LEA A0,cepl_editor_data_ok
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_if_end_744
    LEA A0,cepl_editor_str_35
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_745
    JMP A1
cepl_editor_abi_after_745:
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
    JMP cepl_editor_fn_new_typed_return_40
cepl_editor_if_end_744:
    CALL A2,cepl_editor_fn_edit
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
cepl_editor_fn_new_typed_return_40:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_new_resource:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_editor_str_32
    CALL A2,cepl_editor_fn_new_typed
    LEA A1,cepl_editor_data_pick_status
    MOV [A1],R0
cepl_editor_fn_new_resource_return_41:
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
    JZ R0,cepl_editor_if_end_746
    LEA A0,cepl_editor_str_51
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_747
    JMP A1
cepl_editor_abi_after_747:
    JMP cepl_editor_fn_open_id_return_42
cepl_editor_if_end_746:
    LEA A0,cepl_editor_data_wcol
    MOV R0,[A0]
    MOV R1,#80
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_748
    LEA A0,cepl_editor_data_wrow
    MOV R0,[A0]
    MOV R1,#30
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_editor_if_end_749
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
    JZ R0,cepl_editor_eq_true_751
    JMP cepl_editor_if_end_750
cepl_editor_eq_true_751:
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
cepl_editor_if_end_750:
    JMP cepl_editor_fn_open_id_return_42
cepl_editor_if_end_749:
cepl_editor_if_end_748:
    LEA A0,cepl_editor_str_54
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_752
    JMP A1
cepl_editor_abi_after_752:
    ADD A3,#-8
    MOV R0,#0
    MOV [A3],R0
    MOV [A3+4],R0
cepl_editor_read_loop_753:
    MOV A1,#ABI_GETC
    LEA A2,cepl_editor_abi_after_759
    JMP A1
cepl_editor_abi_after_759:
    JZ R2,cepl_editor_read_loop_753_iook
    JMP cepl_editor_read_ioerr_754
cepl_editor_read_loop_753_iook:
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,R0
    ADD R1,#-10
    JZ R1,cepl_editor_read_lineend_755
    MOV R1,R0
    ADD R1,#-8
    JZ R1,cepl_editor_read_backspace_756
    MOV R1,R0
    ADD R1,#-127
    JZ R1,cepl_editor_read_backspace_756
    MOV R1,[A3]
    ADD R1,#-11
    JZ R1,cepl_editor_read_full_757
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
    LEA A2,cepl_editor_abi_after_760
    JMP A1
cepl_editor_abi_after_760:
    JMP cepl_editor_read_loop_753
cepl_editor_read_backspace_756:
    MOV R1,[A3]
    JZ R1,cepl_editor_read_loop_753
    ADD R1,#-1
    MOV [A3],R1
    MOV R0,#0x0008
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_761
    JMP A1
cepl_editor_abi_after_761:
    MOV R0,#0x0020
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_762
    JMP A1
cepl_editor_abi_after_762:
    MOV R0,#0x0008
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_763
    JMP A1
cepl_editor_abi_after_763:
    JMP cepl_editor_read_loop_753
cepl_editor_read_full_757:
    MOV R1,#1
    MOV [A3+4],R1
    JMP cepl_editor_read_loop_753
cepl_editor_read_ioerr_754:
    MOV R1,#2
    MOV [A3+4],R1
    JMP cepl_editor_read_finish_758
cepl_editor_read_lineend_755:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_editor_abi_after_764
    JMP A1
cepl_editor_abi_after_764:
cepl_editor_read_finish_758:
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
    JZ R0,cepl_editor_if_end_765
    LEA A0,cepl_editor_str_55
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_766
    JMP A1
cepl_editor_abi_after_766:
    JMP cepl_editor_fn_open_id_return_42
cepl_editor_if_end_765:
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
cepl_editor_while_begin_767:
    LEA A0,cepl_editor_data_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_769
    JMP cepl_editor_while_end_768
cepl_editor_eq_true_769:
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
    JZ R0,cepl_editor_eq_zero_true_772
    JMP cepl_editor_if_else_770
cepl_editor_eq_zero_true_772:
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
    JMP cepl_editor_if_end_771
cepl_editor_if_else_770:
    LEA A0,cepl_editor_data_id_char
    MOV R0,[A0]
    MOV R1,#48
    LT R0,R1
    JZ R0,cepl_editor_if_else_773
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
    JMP cepl_editor_if_end_774
cepl_editor_if_else_773:
    MOV R0,#57
    LEA A1,cepl_editor_data_id_char
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_else_775
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
    JMP cepl_editor_if_end_776
cepl_editor_if_else_775:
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
    JZ R2,cepl_editor_u32_lt_heq_779
    LT R1,R3
    MOV R0,R1
    JMP cepl_editor_u32_lt_done_780
cepl_editor_u32_lt_heq_779:
    LEA A1,cepl_editor_data_id_acc
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_editor_u32_lt_done_780:
    JZ R0,cepl_editor_if_else_777
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
    JMP cepl_editor_if_end_778
cepl_editor_if_else_777:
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
    JZ R0,cepl_editor_u32_eq_zero_782
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_783
cepl_editor_u32_eq_zero_782:
    MOV R0,#1
cepl_editor_u32_eq_done_783:
    JZ R0,cepl_editor_if_end_781
    MOV R0,#5
    LEA A1,cepl_editor_data_id_digit
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_editor_if_end_784
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
cepl_editor_if_end_784:
cepl_editor_if_end_781:
    LEA A0,cepl_editor_data_id_ready
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_786
    JMP cepl_editor_if_end_785
cepl_editor_eq_true_786:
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
    JZ R2,cepl_editor_addr_u16_low_787
    ADD A0,R1
    JMP cepl_editor_addr_u16_done_788
cepl_editor_addr_u16_low_787:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_editor_addr_u16_done_788:
    MOV [A1],A0
    LEA A0,cepl_editor_data_id_index
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_editor_data_id_index
    MOV R0,[A0]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_editor_eq_true_790
    JMP cepl_editor_if_end_789
cepl_editor_eq_true_790:
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_editor_data_active
    MOV [A1],R0
cepl_editor_if_end_789:
cepl_editor_if_end_785:
cepl_editor_if_end_778:
cepl_editor_if_end_776:
cepl_editor_if_end_774:
cepl_editor_if_end_771:
    JMP cepl_editor_while_begin_767
cepl_editor_while_end_768:
    LEA A0,cepl_editor_data_id_index
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_792
    JMP cepl_editor_if_end_791
cepl_editor_eq_zero_true_792:
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
cepl_editor_if_end_791:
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
    JZ R0,cepl_editor_u32_eq_zero_794
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_795
cepl_editor_u32_eq_zero_794:
    MOV R0,#1
cepl_editor_u32_eq_done_795:
    JZ R0,cepl_editor_if_end_793
    MOV R0,#0
    LEA A1,cepl_editor_data_id_ready
    MOV [A1],R0
cepl_editor_if_end_793:
    LEA A0,cepl_editor_data_id_ready
    MOV R0,[A0]
    JZ R0,cepl_editor_eq_zero_true_797
    JMP cepl_editor_if_end_796
cepl_editor_eq_zero_true_797:
    LEA A0,cepl_editor_str_55
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_798
    JMP A1
cepl_editor_abi_after_798:
    JMP cepl_editor_fn_open_id_return_42
cepl_editor_if_end_796:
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
cepl_editor_fn_open_id_return_42:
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
    JZ R0,cepl_editor_u32_eq_zero_800
    MOV R0,#0
    JMP cepl_editor_u32_eq_done_801
cepl_editor_u32_eq_zero_800:
    MOV R0,#1
cepl_editor_u32_eq_done_801:
    JZ R0,cepl_editor_if_end_799
    MOV A0,#0
    LEA A1,cepl_editor_data_resource_id
    MOV [A1],A0
    MOV R0,#4
    LEA A1,cepl_editor_data_session_result
    MOV [A1],R0
    LEA A0,cepl_editor_str_55
    MOV A1,#ABI_WRITE
    LEA A2,cepl_editor_abi_after_802
    JMP A1
cepl_editor_abi_after_802:
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
    JMP cepl_editor_fn_open_resource_return_43
cepl_editor_if_end_799:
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
cepl_editor_fn_open_resource_return_43:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_editor_fn_last_status:
    LEA A0,cepl_editor_data_session_result
    MOV R0,[A0]
cepl_editor_fn_last_status_return_44:
    RET A2
cepl_editor_fn_last_id:
    LEA A1,cepl_editor_data_resource_id
    MOV A0,[A1]
cepl_editor_fn_last_id_return_45:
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
cepl_editor_str_19: .byte 0x2E,0x2E,0x2E,0x00
cepl_editor_str_20: .byte 0x43,0x65,0x50,0x72,0x55,0x67,0x6E,0x61,0x20,0x45,0x44,0x49,0x54,0x4F,0x52,0x00
cepl_editor_str_21: .byte 0x20,0x2A,0x00
cepl_editor_str_22: .byte 0x20,0x20,0x2A,0x4D,0x4F,0x44,0x49,0x46,0x49,0x45,0x44,0x2A,0x00
cepl_editor_str_23: .byte 0x20,0x20,0x4E,0x65,0x77,0x20,0x64,0x6F,0x63,0x75,0x6D,0x65,0x6E,0x74,0x00
cepl_editor_str_24: .byte 0x20,0x20,0x49,0x44,0x20,0x00
cepl_editor_str_25: .byte 0x20,0x20,0x00
cepl_editor_str_26: .byte 0x55,0x4E,0x53,0x41,0x56,0x45,0x44,0x20,0x2D,0x20,0x50,0x72,0x65,0x73,0x73,0x20,0x45,0x53,0x43,0x20,0x61,0x67,0x61,0x69,0x6E,0x20,0x74,0x6F,0x20,0x65,0x78,0x69,0x74,0x00
cepl_editor_str_27: .byte 0x53,0x41,0x56,0x45,0x44,0x20,0x7C,0x20,0x46,0x32,0x20,0x53,0x61,0x76,0x65,0x20,0x7C,0x20,0x46,0x33,0x20,0x53,0x61,0x76,0x65,0x20,0x41,0x73,0x20,0x7C,0x20,0x45,0x53,0x43,0x20,0x45,0x78,0x69,0x74,0x00
cepl_editor_str_28: .byte 0x53,0x41,0x56,0x45,0x20,0x46,0x41,0x49,0x4C,0x45,0x44,0x20,0x7C,0x20,0x46,0x32,0x20,0x53,0x61,0x76,0x65,0x20,0x7C,0x20,0x46,0x33,0x20,0x53,0x61,0x76,0x65,0x20,0x41,0x73,0x00
cepl_editor_str_29: .byte 0x55,0x4E,0x43,0x48,0x41,0x4E,0x47,0x45,0x44,0x20,0x7C,0x20,0x46,0x32,0x20,0x53,0x61,0x76,0x65,0x20,0x7C,0x20,0x46,0x33,0x20,0x53,0x61,0x76,0x65,0x20,0x41,0x73,0x20,0x7C,0x20,0x45,0x53,0x43,0x00
cepl_editor_str_30: .byte 0x46,0x32,0x20,0x53,0x61,0x76,0x65,0x20,0x7C,0x20,0x46,0x33,0x20,0x53,0x61,0x76,0x65,0x20,0x41,0x73,0x20,0x7C,0x20,0x45,0x53,0x43,0x20,0x45,0x78,0x69,0x74,0x00
cepl_editor_str_31: .byte 0x20,0x00
cepl_editor_str_32: .byte 0x74,0x65,0x78,0x74,0x2F,0x70,0x6C,0x61,0x69,0x6E,0x00
cepl_editor_str_33: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x00
cepl_editor_str_34: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x72,0x65,0x71,0x75,0x65,0x73,0x74,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x20,0x28,0x75,0x70,0x64,0x61,0x74,0x65,0x20,0x42,0x72,0x6F,0x77,0x73,0x65,0x72,0x20,0x46,0x49,0x4C,0x45,0x29,0x0A,0x00
cepl_editor_str_35: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x55,0x6E,0x73,0x75,0x70,0x70,0x6F,0x72,0x74,0x65,0x64,0x20,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x20,0x74,0x79,0x70,0x65,0x0A,0x00
cepl_editor_str_36: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x4D,0x65,0x74,0x61,0x64,0x61,0x74,0x61,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x3B,0x20,0x75,0x70,0x64,0x61,0x74,0x65,0x20,0x42,0x72,0x6F,0x77,0x73,0x65,0x72,0x20,0x46,0x49,0x4C,0x45,0x0A,0x00
cepl_editor_str_37: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x63,0x68,0x61,0x72,0x73,0x65,0x74,0x00
cepl_editor_str_38: .byte 0x75,0x74,0x66,0x2D,0x38,0x00
cepl_editor_str_39: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x55,0x6E,0x73,0x75,0x70,0x70,0x6F,0x72,0x74,0x65,0x64,0x20,0x63,0x68,0x61,0x72,0x73,0x65,0x74,0x3B,0x20,0x55,0x54,0x46,0x2D,0x38,0x20,0x72,0x65,0x71,0x75,0x69,0x72,0x65,0x64,0x0A,0x00
cepl_editor_str_40: .byte 0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x2E,0x64,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x00
cepl_editor_str_41: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x54,0x45,0x52,0x4D,0x49,0x4E,0x41,0x4C,0x20,0x51,0x55,0x45,0x52,0x59,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x0A,0x00
cepl_editor_str_42: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x72,0x65,0x71,0x75,0x69,0x72,0x65,0x73,0x20,0x34,0x30,0x20,0x63,0x6F,0x6C,0x75,0x6D,0x6E,0x73,0x0A,0x00
cepl_editor_str_43: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x72,0x65,0x71,0x75,0x69,0x72,0x65,0x73,0x20,0x37,0x20,0x72,0x6F,0x77,0x73,0x0A,0x00
cepl_editor_str_44: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x75,0x6E,0x72,0x65,0x73,0x6F,0x6C,0x76,0x65,0x64,0x20,0x46,0x49,0x4C,0x45,0x20,0x68,0x61,0x6E,0x64,0x6C,0x65,0x0A,0x00
cepl_editor_str_45: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x20,0x45,0x52,0x52,0x4F,0x52,0x20,0x00
cepl_editor_str_46: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x75,0x6E,0x72,0x65,0x73,0x6F,0x6C,0x76,0x65,0x64,0x20,0x46,0x49,0x4C,0x45,0x20,0x68,0x61,0x6E,0x64,0x6C,0x65,0x20,0x61,0x66,0x74,0x65,0x72,0x20,0x65,0x64,0x69,0x74,0x0A,0x00
cepl_editor_str_47: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x20,0x54,0x45,0x58,0x54,0x49,0x4E,0x50,0x55,0x54,0x20,0x65,0x64,0x69,0x74,0x73,0x3D,0x00
cepl_editor_str_48: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x20,0x00
cepl_editor_str_49: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x43,0x6C,0x6F,0x73,0x65,0x64,0x0A,0x00
cepl_editor_str_50: .byte 0x6D,0x65,0x74,0x61,0x3A,0x22,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x22,0x3D,0x22,0x74,0x65,0x78,0x74,0x2F,0x70,0x6C,0x61,0x69,0x6E,0x22,0x20,0x4F,0x52,0x20,0x6D,0x65,0x74,0x61,0x3A,0x22,0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x22,0x3D,0x22,0x74,0x65,0x78,0x74,0x2F,0x78,0x2D,0x63,0x65,0x70,0x72,0x22,0x00
cepl_editor_str_51: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x74,0x65,0x72,0x6D,0x69,0x6E,0x61,0x6C,0x20,0x75,0x6E,0x61,0x76,0x61,0x69,0x6C,0x61,0x62,0x6C,0x65,0x0A,0x00
cepl_editor_str_52: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x4E,0x6F,0x20,0x6D,0x61,0x74,0x63,0x68,0x69,0x6E,0x67,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x73,0x2E,0x20,0x55,0x73,0x65,0x20,0x45,0x44,0x49,0x54,0x4F,0x52,0x20,0x4E,0x45,0x57,0x0A,0x00
cepl_editor_str_53: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x73,0x65,0x6C,0x65,0x63,0x74,0x69,0x6F,0x6E,0x20,0x66,0x61,0x69,0x6C,0x65,0x64,0x0A,0x00
cepl_editor_str_54: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x52,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x20,0x28,0x64,0x65,0x63,0x69,0x6D,0x61,0x6C,0x20,0x31,0x2E,0x2E,0x34,0x32,0x39,0x34,0x39,0x36,0x37,0x32,0x39,0x35,0x29,0x3A,0x0A,0x00
cepl_editor_str_55: .byte 0x45,0x44,0x49,0x54,0x4F,0x52,0x3A,0x20,0x49,0x6E,0x76,0x61,0x6C,0x69,0x64,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x49,0x44,0x0A,0x00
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
