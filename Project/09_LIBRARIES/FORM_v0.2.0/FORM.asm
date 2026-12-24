cepl_form_fn_look:
    ADD A3,#-12
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
cepl_form_while_begin_36:
    MOV R0,[A3+4]
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_while_end_37
    LEA A0,cepl_form_array_ids
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+8],R0
    MOV R0,[A3]
    MOV R1,[A3+8]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_39
    JMP cepl_form_if_end_38
cepl_form_eq_true_39:
    MOV R0,[A3+4]
    JMP cepl_form_fn_look_return_0
cepl_form_if_end_38:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_36
cepl_form_while_end_37:
    MOV R0,#16
cepl_form_fn_look_return_0:
    ADD A3,#12
    RET A2
cepl_form_fn_begin_ui:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_40
    MOV R0,#2
    JMP cepl_form_fn_begin_ui_return_1
cepl_form_if_end_40:
    MOV R0,[A3+4]
    MOV R1,#2
    LT R0,R1
    JZ R0,cepl_form_if_end_41
    MOV R0,#5
    JMP cepl_form_fn_begin_ui_return_1
cepl_form_if_end_41:
    MOV R0,[A3+8]
    JZ R0,cepl_form_eq_zero_true_43
    JMP cepl_form_if_end_42
cepl_form_eq_zero_true_43:
    MOV R0,#5
    JMP cepl_form_fn_begin_ui_return_1
cepl_form_if_end_42:
    LISTVIEW RESET
    MOV R0,#16
    LEA A1,cepl_form_data_list_index
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_list_height
    MOV [A1],R0
    MOV R0,[A3+4]
    LEA A1,cepl_form_data_columnsv
    MOV [A1],R0
    MOV R0,[A3+8]
    LEA A1,cepl_form_data_rowsv
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_form_data_phase
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_one
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_nc
    MOV [A1],R0
    MOV R0,#16
    LEA A1,cepl_form_data_current
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_origin
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_color_ok
    MOV [A1],R0
    MOV R0,#0
cepl_form_fn_begin_ui_return_1:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_form_fn_register:
    ADD A3,#-48
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV [A3+16],R3
    MOV A0,A3
    ADD A0,#48
    ADD A0,#16
    MOV R3,[A0]
    MOV A0,A3
    ADD A0,#20
    MOV [A0],R3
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
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_if_end_44
    MOV R0,#1
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_44:
    LEA A0,cepl_form_data_nc
    MOV R0,[A0]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_eq_true_46
    JMP cepl_form_if_end_45
cepl_form_eq_true_46:
    MOV R0,#4
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_45:
    MOV R0,[A3+4]
    JZ R0,cepl_form_eq_zero_true_48
    JMP cepl_form_if_end_47
cepl_form_eq_zero_true_48:
    MOV R0,#3
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_47:
    MOV R0,#16
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_form_if_end_49
    MOV R0,#3
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_49:
    MOV R0,[A3+4]
    CALL A2,cepl_form_fn_look
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_if_end_50
    MOV R0,#3
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_50:
    MOV R0,[A3+8]
    LEA A1,cepl_form_data_rowsv
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_51
    MOV R0,#5
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_51:
    MOV R0,[A3+12]
    LEA A1,cepl_form_data_columnsv
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_52
    MOV R0,#5
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_52:
    LEA A0,cepl_form_data_columnsv
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    MOV R1,[A3+12]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,[A3+28]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_53
    MOV R0,#5
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_53:
    MOV R0,[A3+16]
    JZ R0,cepl_form_eq_zero_true_55
    JMP cepl_form_if_end_54
cepl_form_eq_zero_true_55:
    MOV R0,#5
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_54:
    MOV R0,[A3+20]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_57
    JMP cepl_form_if_end_56
cepl_form_eq_true_57:
    MOV R0,[A3+16]
    MOV R1,#4
    LT R0,R1
    JZ R0,cepl_form_if_end_58
    MOV R0,#5
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_58:
cepl_form_if_end_56:
    MOV R0,[A3+20]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_60
    JMP cepl_form_if_end_59
cepl_form_eq_true_60:
    MOV R0,[A3+16]
    MOV R1,#5
    LT R0,R1
    JZ R0,cepl_form_if_end_61
    MOV R0,#5
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_61:
cepl_form_if_end_59:
    MOV R0,[A3+8]
    MOV [A3+32],R0
    MOV R0,[A3+20]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_form_eq_true_64
    JMP cepl_form_if_else_62
cepl_form_eq_true_64:
    LEA A0,cepl_form_data_rowsv
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+28]
    LEA A1,cepl_form_data_list_height
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_if_end_65
    MOV R0,#5
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_65:
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    LEA A1,cepl_form_data_list_height
    MOV R1,[A1]
    ADD R0,R1
    MOV [A0],R0
    JMP cepl_form_if_end_63
cepl_form_if_else_62:
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_form_if_end_63:
    MOV R0,[A3+12]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    MOV R1,[A3+16]
    ADD R0,R1
    MOV [A0],R0
cepl_form_while_begin_66:
    MOV R0,[A3+24]
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_while_end_67
    LEA A0,cepl_form_array_ys
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV [A3+36],R0
    MOV R0,[A3+24]
    LEA A1,cepl_form_data_list_index
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_70
    JMP cepl_form_if_else_68
cepl_form_eq_true_70:
    MOV A0,A3
    ADD A0,#36
    MOV R0,[A0]
    LEA A1,cepl_form_data_list_height
    MOV R1,[A1]
    ADD R0,R1
    MOV [A0],R0
    JMP cepl_form_if_end_69
cepl_form_if_else_68:
    MOV A0,A3
    ADD A0,#36
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_form_if_end_69:
    MOV R0,[A3+28]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_form_if_end_71
    MOV R0,[A3+8]
    MOV R1,[A3+36]
    LT R0,R1
    JZ R0,cepl_form_if_end_72
    LEA A0,cepl_form_array_xs
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,[A3+40]
    LT R0,R1
    JZ R0,cepl_form_if_end_73
    LEA A0,cepl_form_array_widths
    MOV R1,[A3+24]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+44],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    MOV R1,[A3+28]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,[A3+12]
    MOV R1,[A3+44]
    LT R0,R1
    JZ R0,cepl_form_if_end_74
    MOV R0,#5
    JMP cepl_form_fn_register_return_2
cepl_form_if_end_74:
cepl_form_if_end_73:
cepl_form_if_end_72:
cepl_form_if_end_71:
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_66
cepl_form_while_end_67:
    LEA A0,cepl_form_array_ids
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+4]
    MOV [A0],R0
    LEA A0,cepl_form_array_kinds
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+20]
    MOV [A0],R0
    LEA A0,cepl_form_array_ys
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+8]
    MOV [A0],R0
    LEA A0,cepl_form_array_xs
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+12]
    MOV [A0],R0
    LEA A0,cepl_form_array_widths
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+16]
    MOV [A0],R0
    LEA A0,cepl_form_array_ptrs
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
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
    LEA A0,cepl_form_array_lens
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#0
    MOV [A0],R0
    LEA A0,cepl_form_array_caps
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#0
    MOV [A0],R0
    LEA A0,cepl_form_array_points
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#0
    MOV [A0],R0
    LEA A0,cepl_form_array_lefts
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#0
    MOV [A0],R0
    LEA A0,cepl_form_array_dirty
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#1
    MOV [A0],R0
    MOV R0,#1
    MOV [A3+28],R0
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_76
    JMP cepl_form_if_end_75
cepl_form_eq_true_76:
    MOV R0,#0
    MOV [A3+28],R0
cepl_form_if_end_75:
    LEA A0,cepl_form_array_enabled
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+28]
    MOV [A0],R0
    LEA A0,cepl_form_data_nc
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#0
cepl_form_fn_register_return_2:
    MOV A2,[A3]
    ADD A3,#48
    RET A2
cepl_form_fn_add_list:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_if_end_77
    MOV R0,#1
    JMP cepl_form_fn_add_list_return_3
cepl_form_if_end_77:
    LEA A0,cepl_form_data_list_index
    MOV R0,[A0]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_if_end_78
    MOV R0,#2
    JMP cepl_form_fn_add_list_return_3
cepl_form_if_end_78:
    LISTVIEW HEIGHT
    LEA A1,cepl_form_data_list_height
    MOV [A1],R0
    LISTVIEW WIDTH
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_form_eq_zero_true_80
    JMP cepl_form_if_end_79
cepl_form_eq_zero_true_80:
    MOV R0,#1
    JMP cepl_form_fn_add_list_return_3
cepl_form_if_end_79:
    ADD A3,#-20
    MOV R3,[A3+24]
    MOV A2,A3
    MOV [A2],R3
    MOV R3,[A3+28]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,[A3+32]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV R3,[A3+40]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV R3,#4
    MOV A2,A3
    ADD A2,#16
    MOV [A2],R3
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R2,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R3,[A2]
    CALL A2,cepl_form_fn_register
    ADD A3,#20
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_form_if_end_81
    MOV R0,[A3+16]
    JMP cepl_form_fn_add_list_return_3
cepl_form_if_end_81:
    LISTVIEW ATTACH
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_form_if_end_82
    LEA A0,cepl_form_data_nc
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV R0,[A3+16]
    JMP cepl_form_fn_add_list_return_3
cepl_form_if_end_82:
    LEA A0,cepl_form_data_nc
    MOV R0,[A0]
    LEA A1,cepl_form_data_list_index
    MOV [A1],R0
    LEA A0,cepl_form_data_list_index
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV R0,#0
cepl_form_fn_add_list_return_3:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_form_fn_label:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV [A3+16],R3
    MOV R0,#0
    MOV [A3+20],R0
    ADD A3,#-20
    MOV R3,[A3+24]
    MOV A2,A3
    MOV [A2],R3
    MOV R3,[A3+28]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,[A3+32]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV R3,[A3+36]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV R3,#1
    MOV A2,A3
    ADD A2,#16
    MOV [A2],R3
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R2,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R3,[A2]
    CALL A2,cepl_form_fn_register
    ADD A3,#20
    MOV [A3+20],R0
    MOV R0,[A3+20]
cepl_form_fn_label_return_4:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_form_fn_field:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV [A3+16],R3
    MOV R0,#0
    MOV [A3+20],R0
    ADD A3,#-20
    MOV R3,[A3+24]
    MOV A2,A3
    MOV [A2],R3
    MOV R3,[A3+28]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,[A3+32]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV R3,[A3+36]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV R3,#2
    MOV A2,A3
    ADD A2,#16
    MOV [A2],R3
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R2,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R3,[A2]
    CALL A2,cepl_form_fn_register
    ADD A3,#20
    MOV [A3+20],R0
    MOV R0,[A3+20]
cepl_form_fn_field_return_5:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_form_fn_button:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV [A3+16],R3
    MOV R0,#0
    MOV [A3+20],R0
    ADD A3,#-20
    MOV R3,[A3+24]
    MOV A2,A3
    MOV [A2],R3
    MOV R3,[A3+28]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,[A3+32]
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV R3,[A3+36]
    MOV A2,A3
    ADD A2,#12
    MOV [A2],R3
    MOV R3,#3
    MOV A2,A3
    ADD A2,#16
    MOV [A2],R3
    MOV A2,A3
    MOV R0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV R1,[A2]
    MOV A2,A3
    ADD A2,#8
    MOV R2,[A2]
    MOV A2,A3
    ADD A2,#12
    MOV R3,[A2]
    CALL A2,cepl_form_fn_register
    ADD A3,#20
    MOV [A3+20],R0
    MOV R0,[A3+20]
cepl_form_fn_button_return_6:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_form_fn_utfok:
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
cepl_form_while_begin_83:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_form_while_end_84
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
    JZ R0,cepl_form_if_end_85
    MOV R0,#0
    JMP cepl_form_fn_utfok_return_7
cepl_form_if_end_85:
    MOV R0,[A3+16]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_form_eq_true_87
    JMP cepl_form_if_end_86
cepl_form_eq_true_87:
    MOV R0,#0
    JMP cepl_form_fn_utfok_return_7
cepl_form_if_end_86:
    MOV R0,[A3+16]
    MOV R1,#128
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_88
    MOV R0,[A3+16]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_form_if_end_89
    MOV R0,#0
    JMP cepl_form_fn_utfok_return_7
cepl_form_if_end_89:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,[A3+16]
    MOV R1,#224
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_90
    MOV R0,#2
    MOV [A3+24],R0
cepl_form_if_end_90:
    MOV R0,[A3+16]
    MOV R1,#240
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_91
    MOV R0,#3
    MOV [A3+24],R0
cepl_form_if_end_91:
    MOV R0,[A3+16]
    MOV R1,#245
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_92
    MOV R0,#0
    JMP cepl_form_fn_utfok_return_7
cepl_form_if_end_92:
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
    MOV R0,[A3+16]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_form_eq_true_94
    JMP cepl_form_if_end_93
cepl_form_eq_true_94:
    MOV R0,#160
    MOV [A3+28],R0
cepl_form_if_end_93:
    MOV R0,[A3+16]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_form_eq_true_96
    JMP cepl_form_if_end_95
cepl_form_eq_true_96:
    MOV R0,#160
    MOV [A3+28],R0
cepl_form_if_end_95:
    MOV R0,[A3+16]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_form_eq_true_98
    JMP cepl_form_if_end_97
cepl_form_eq_true_98:
    MOV R0,#159
    MOV [A3+32],R0
cepl_form_if_end_97:
    MOV R0,[A3+16]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_form_eq_true_100
    JMP cepl_form_if_end_99
cepl_form_eq_true_100:
    MOV R0,#144
    MOV [A3+28],R0
cepl_form_if_end_99:
    MOV R0,[A3+16]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_form_eq_true_102
    JMP cepl_form_if_end_101
cepl_form_eq_true_102:
    MOV R0,#143
    MOV [A3+32],R0
cepl_form_if_end_101:
cepl_form_while_begin_103:
    MOV R0,[A3+24]
    JZ R0,cepl_form_while_end_104
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_105
    MOV R0,#0
    JMP cepl_form_fn_utfok_return_7
cepl_form_if_end_105:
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
    JZ R0,cepl_form_eq_true_107
    JMP cepl_form_if_end_106
cepl_form_eq_true_107:
    MOV R0,[A3+24]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_110
    JMP cepl_form_if_else_108
cepl_form_eq_true_110:
    MOV R0,[A3+20]
    MOV [A3+36],R0
    JMP cepl_form_if_end_109
cepl_form_if_else_108:
    MOV R0,[A3+36]
    MOV R1,#187
    SUB R0,R1
    JZ R0,cepl_form_eq_true_112
    JMP cepl_form_if_end_111
cepl_form_eq_true_112:
    MOV R0,[A3+20]
    MOV R1,#191
    SUB R0,R1
    JZ R0,cepl_form_eq_true_114
    JMP cepl_form_if_end_113
cepl_form_eq_true_114:
    MOV R0,#0
    JMP cepl_form_fn_utfok_return_7
cepl_form_if_end_113:
cepl_form_if_end_111:
cepl_form_if_end_109:
cepl_form_if_end_106:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,[A3+20]
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_form_if_end_115
    MOV R0,#0
    JMP cepl_form_fn_utfok_return_7
cepl_form_if_end_115:
    MOV R0,[A3+32]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_form_if_end_116
    MOV R0,#0
    JMP cepl_form_fn_utfok_return_7
cepl_form_if_end_116:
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
    JMP cepl_form_while_begin_103
cepl_form_while_end_104:
cepl_form_if_end_88:
    JMP cepl_form_while_begin_83
cepl_form_while_end_84:
    MOV R0,#1
cepl_form_fn_utfok_return_7:
    MOV A2,[A3]
    ADD A3,#40
    RET A2
cepl_form_fn_measure:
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
    JZ R0,cepl_form_u32_eq_zero_118
    MOV R0,#0
    JMP cepl_form_u32_eq_done_119
cepl_form_u32_eq_zero_118:
    MOV R0,#1
cepl_form_u32_eq_done_119:
    JZ R0,cepl_form_if_end_117
    MOV R0,#256
    JMP cepl_form_fn_measure_return_8
cepl_form_if_end_117:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
cepl_form_while_begin_120:
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_form_while_end_121
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_form_eq_zero_true_123
    JMP cepl_form_if_end_122
cepl_form_eq_zero_true_123:
    MOV R0,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_form_fn_utfok
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_125
    JMP cepl_form_if_end_124
cepl_form_eq_true_125:
    MOV R0,[A3+16]
    JMP cepl_form_fn_measure_return_8
cepl_form_if_end_124:
    MOV R0,#256
    JMP cepl_form_fn_measure_return_8
cepl_form_if_end_122:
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
    JMP cepl_form_while_begin_120
cepl_form_while_end_121:
    MOV R0,#256
cepl_form_fn_measure_return_8:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_form_fn_cells:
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
cepl_form_while_begin_126:
    MOV R0,[A3+8]
    JZ R0,cepl_form_while_end_127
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
    JZ R0,cepl_form_if_else_128
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_if_end_129
cepl_form_if_else_128:
    MOV R0,#191
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_form_if_end_130
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_form_if_end_130:
cepl_form_if_end_129:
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
    JMP cepl_form_while_begin_126
cepl_form_while_end_127:
    MOV R0,[A3+12]
cepl_form_fn_cells_return_9:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_form_fn_keep_title:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV R0,[A3+4]
    JZ R0,cepl_form_eq_zero_true_132
    JMP cepl_form_if_end_131
cepl_form_eq_zero_true_132:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title0
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_131:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_134
    JMP cepl_form_if_end_133
cepl_form_eq_true_134:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title1
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_133:
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_136
    JMP cepl_form_if_end_135
cepl_form_eq_true_136:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title2
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_135:
    MOV R0,[A3+4]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_138
    JMP cepl_form_if_end_137
cepl_form_eq_true_138:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title3
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_137:
    MOV R0,[A3+4]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_form_eq_true_140
    JMP cepl_form_if_end_139
cepl_form_eq_true_140:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title4
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_139:
    MOV R0,[A3+4]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_form_eq_true_142
    JMP cepl_form_if_end_141
cepl_form_eq_true_142:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title5
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_141:
    MOV R0,[A3+4]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_form_eq_true_144
    JMP cepl_form_if_end_143
cepl_form_eq_true_144:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title6
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_143:
    MOV R0,[A3+4]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_form_eq_true_146
    JMP cepl_form_if_end_145
cepl_form_eq_true_146:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title7
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_145:
    MOV R0,[A3+4]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_form_eq_true_148
    JMP cepl_form_if_end_147
cepl_form_eq_true_148:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title8
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_147:
    MOV R0,[A3+4]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_form_eq_true_150
    JMP cepl_form_if_end_149
cepl_form_eq_true_150:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title9
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_149:
    MOV R0,[A3+4]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_form_eq_true_152
    JMP cepl_form_if_end_151
cepl_form_eq_true_152:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title10
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_151:
    MOV R0,[A3+4]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_form_eq_true_154
    JMP cepl_form_if_end_153
cepl_form_eq_true_154:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title11
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_153:
    MOV R0,[A3+4]
    MOV R1,#12
    SUB R0,R1
    JZ R0,cepl_form_eq_true_156
    JMP cepl_form_if_end_155
cepl_form_eq_true_156:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title12
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_155:
    MOV R0,[A3+4]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_form_eq_true_158
    JMP cepl_form_if_end_157
cepl_form_eq_true_158:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title13
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_157:
    MOV R0,[A3+4]
    MOV R1,#14
    SUB R0,R1
    JZ R0,cepl_form_eq_true_160
    JMP cepl_form_if_end_159
cepl_form_eq_true_160:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title14
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_159:
    MOV R0,[A3+4]
    MOV R1,#15
    SUB R0,R1
    JZ R0,cepl_form_eq_true_162
    JMP cepl_form_if_end_161
cepl_form_eq_true_162:
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_form_data_title15
    MOV [A1],A0
    JMP cepl_form_fn_keep_title_return_10
cepl_form_if_end_161:
cepl_form_fn_keep_title_return_10:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_form_fn_get_title:
    ADD A3,#-4
    MOV [A3],R0
    MOV R0,[A3]
    JZ R0,cepl_form_eq_zero_true_164
    JMP cepl_form_if_end_163
cepl_form_eq_zero_true_164:
    LEA A1,cepl_form_data_title0
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_163:
    MOV R0,[A3]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_166
    JMP cepl_form_if_end_165
cepl_form_eq_true_166:
    LEA A1,cepl_form_data_title1
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_165:
    MOV R0,[A3]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_168
    JMP cepl_form_if_end_167
cepl_form_eq_true_168:
    LEA A1,cepl_form_data_title2
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_167:
    MOV R0,[A3]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_170
    JMP cepl_form_if_end_169
cepl_form_eq_true_170:
    LEA A1,cepl_form_data_title3
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_169:
    MOV R0,[A3]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_form_eq_true_172
    JMP cepl_form_if_end_171
cepl_form_eq_true_172:
    LEA A1,cepl_form_data_title4
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_171:
    MOV R0,[A3]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_form_eq_true_174
    JMP cepl_form_if_end_173
cepl_form_eq_true_174:
    LEA A1,cepl_form_data_title5
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_173:
    MOV R0,[A3]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_form_eq_true_176
    JMP cepl_form_if_end_175
cepl_form_eq_true_176:
    LEA A1,cepl_form_data_title6
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_175:
    MOV R0,[A3]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_form_eq_true_178
    JMP cepl_form_if_end_177
cepl_form_eq_true_178:
    LEA A1,cepl_form_data_title7
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_177:
    MOV R0,[A3]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_form_eq_true_180
    JMP cepl_form_if_end_179
cepl_form_eq_true_180:
    LEA A1,cepl_form_data_title8
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_179:
    MOV R0,[A3]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_form_eq_true_182
    JMP cepl_form_if_end_181
cepl_form_eq_true_182:
    LEA A1,cepl_form_data_title9
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_181:
    MOV R0,[A3]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_form_eq_true_184
    JMP cepl_form_if_end_183
cepl_form_eq_true_184:
    LEA A1,cepl_form_data_title10
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_183:
    MOV R0,[A3]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_form_eq_true_186
    JMP cepl_form_if_end_185
cepl_form_eq_true_186:
    LEA A1,cepl_form_data_title11
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_185:
    MOV R0,[A3]
    MOV R1,#12
    SUB R0,R1
    JZ R0,cepl_form_eq_true_188
    JMP cepl_form_if_end_187
cepl_form_eq_true_188:
    LEA A1,cepl_form_data_title12
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_187:
    MOV R0,[A3]
    MOV R1,#13
    SUB R0,R1
    JZ R0,cepl_form_eq_true_190
    JMP cepl_form_if_end_189
cepl_form_eq_true_190:
    LEA A1,cepl_form_data_title13
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_189:
    MOV R0,[A3]
    MOV R1,#14
    SUB R0,R1
    JZ R0,cepl_form_eq_true_192
    JMP cepl_form_if_end_191
cepl_form_eq_true_192:
    LEA A1,cepl_form_data_title14
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_191:
    MOV R0,[A3]
    MOV R1,#15
    SUB R0,R1
    JZ R0,cepl_form_eq_true_194
    JMP cepl_form_if_end_193
cepl_form_eq_true_194:
    LEA A1,cepl_form_data_title15
    MOV A0,[A1]
    JMP cepl_form_fn_get_title_return_11
cepl_form_if_end_193:
    LEA A0,cepl_form_str_0
cepl_form_fn_get_title_return_11:
    ADD A3,#4
    RET A2
cepl_form_fn_caption:
    ADD A3,#-36
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_196
    JMP cepl_form_if_end_195
cepl_form_eq_zero_true_196:
    MOV R0,#1
    JMP cepl_form_fn_caption_return_12
cepl_form_if_end_195:
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_198
    JMP cepl_form_if_end_197
cepl_form_eq_true_198:
    MOV R0,#1
    JMP cepl_form_fn_caption_return_12
cepl_form_if_end_197:
    MOV R0,[A3+4]
    CALL A2,cepl_form_fn_look
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_eq_true_200
    JMP cepl_form_if_end_199
cepl_form_eq_true_200:
    MOV R0,#3
    JMP cepl_form_fn_caption_return_12
cepl_form_if_end_199:
    LEA A0,cepl_form_array_kinds
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_201
    MOV R0,[A3+16]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_if_end_202
    MOV R0,#3
    JMP cepl_form_fn_caption_return_12
cepl_form_if_end_202:
cepl_form_if_end_201:
    LEA A0,cepl_form_array_keybuf
    MOV A1,A3
    ADD A1,#8
    MOV A1,[A1]
    MOV R3,#256
    JZ R3,cepl_form_text_copy_trunc_206
cepl_form_text_copy_203:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_form_text_copy_last_204
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_form_text_copy_fit_205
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
    JMP cepl_form_text_copy_203
cepl_form_text_copy_last_204:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_form_text_copy_fit_205
    JMP cepl_form_text_copy_trunc_206
cepl_form_text_copy_fit_205:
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
    JMP cepl_form_text_copy_done_207
cepl_form_text_copy_trunc_206:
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
cepl_form_text_copy_done_207:
    MOV [A3+28],R0
    MOV R0,[A3+28]
    JZ R0,cepl_form_if_end_208
    MOV R0,#6
    JMP cepl_form_fn_caption_return_12
cepl_form_if_end_208:
    LEA A0,cepl_form_array_keybuf
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R0,#256
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    CALL A2,cepl_form_fn_measure
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_form_eq_true_210
    JMP cepl_form_if_end_209
cepl_form_eq_true_210:
    MOV R0,#6
    JMP cepl_form_fn_caption_return_12
cepl_form_if_end_209:
    MOV R0,[A3+16]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_212
    JMP cepl_form_if_end_211
cepl_form_eq_true_212:
    MOV R0,[A3+20]
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    CALL A2,cepl_form_fn_cells
    MOV [A3+28],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    LEA A0,cepl_form_array_widths
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_form_if_end_213
    MOV R0,#5
    JMP cepl_form_fn_caption_return_12
cepl_form_if_end_213:
cepl_form_if_end_211:
    MOV R0,[A3+12]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_form_fn_keep_title
    LEA A0,cepl_form_array_ptrs
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#36
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_form_array_lens
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+20]
    MOV [A0],R0
    LEA A0,cepl_form_array_dirty
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#1
    MOV [A0],R0
    MOV R0,#0
cepl_form_fn_caption_return_12:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_form_fn_bind:
    ADD A3,#-28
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
    MOV R0,#0
    MOV [A3+24],R0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_if_end_214
    MOV R0,#1
    JMP cepl_form_fn_bind_return_13
cepl_form_if_end_214:
    MOV R0,[A3+4]
    CALL A2,cepl_form_fn_look
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_eq_true_216
    JMP cepl_form_if_end_215
cepl_form_eq_true_216:
    MOV R0,#3
    JMP cepl_form_fn_bind_return_13
cepl_form_if_end_215:
    LEA A0,cepl_form_array_kinds
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_if_end_217
    MOV R0,#3
    JMP cepl_form_fn_bind_return_13
cepl_form_if_end_217:
    MOV R0,[A3+12]
    MOV R1,#2
    LT R0,R1
    JZ R0,cepl_form_if_end_218
    MOV R0,#6
    JMP cepl_form_fn_bind_return_13
cepl_form_if_end_218:
    MOV R0,#256
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_form_if_end_219
    MOV R0,#6
    JMP cepl_form_fn_bind_return_13
cepl_form_if_end_219:
    MOV R0,[A3+12]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_form_fn_measure
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_form_eq_true_221
    JMP cepl_form_if_end_220
cepl_form_eq_true_221:
    MOV R0,#6
    JMP cepl_form_fn_bind_return_13
cepl_form_if_end_220:
    LEA A0,cepl_form_array_ptrs
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#12
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_form_array_caps
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+12]
    MOV [A0],R0
    LEA A0,cepl_form_array_lens
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+24]
    MOV [A0],R0
    LEA A0,cepl_form_array_points
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV R0,#0
cepl_form_fn_bind_return_13:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_form_fn_policy:
    ADD A3,#-4
    MOV [A3],R0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_if_end_222
    MOV R0,#1
    JMP cepl_form_fn_policy_return_14
cepl_form_if_end_222:
    MOV R0,#1
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_form_if_end_223
    MOV R0,#3
    JMP cepl_form_fn_policy_return_14
cepl_form_if_end_223:
    MOV R0,[A3]
    LEA A1,cepl_form_data_one
    MOV [A1],R0
    MOV R0,#0
cepl_form_fn_policy_return_14:
    ADD A3,#4
    RET A2
cepl_form_fn_next_slot:
    ADD A3,#-16
    MOV [A3],R0
    MOV [A3+4],R1
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
cepl_form_while_begin_224:
    MOV R0,[A3+8]
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_while_end_225
    MOV R0,[A3+4]
    JZ R0,cepl_form_eq_zero_true_228
    JMP cepl_form_if_else_226
cepl_form_eq_zero_true_228:
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3]
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_229
    MOV R0,#0
    MOV [A3],R0
cepl_form_if_end_229:
    JMP cepl_form_if_end_227
cepl_form_if_else_226:
    MOV R0,[A3]
    JZ R0,cepl_form_eq_zero_true_231
    JMP cepl_form_if_end_230
cepl_form_eq_zero_true_231:
    LEA A0,cepl_form_data_nc
    MOV R0,[A0]
    MOV [A3],R0
cepl_form_if_end_230:
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_form_if_end_227:
    LEA A0,cepl_form_array_enabled
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_form_if_end_232
    MOV R0,[A3]
    JMP cepl_form_fn_next_slot_return_15
cepl_form_if_end_232:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_224
cepl_form_while_end_225:
    MOV R0,#16
cepl_form_fn_next_slot_return_15:
    ADD A3,#16
    RET A2
cepl_form_fn_select_index:
    ADD A3,#-4
    MOV [A3],R0
    MOV R0,[A3]
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_if_end_233
    LEA A0,cepl_form_data_current
    MOV R0,[A0]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_if_end_234
    LEA A0,cepl_form_array_dirty
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#1
    MOV [A0],R0
cepl_form_if_end_234:
    MOV R0,[A3]
    LEA A1,cepl_form_data_current
    MOV [A1],R0
    LEA A0,cepl_form_array_dirty
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#1
    MOV [A0],R0
cepl_form_if_end_233:
cepl_form_fn_select_index_return_16:
    ADD A3,#4
    RET A2
cepl_form_fn_focus:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_if_end_235
    MOV R0,#1
    JMP cepl_form_fn_focus_return_17
cepl_form_if_end_235:
    MOV R0,[A3+4]
    CALL A2,cepl_form_fn_look
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_eq_true_237
    JMP cepl_form_if_end_236
cepl_form_eq_true_237:
    MOV R0,#3
    JMP cepl_form_fn_focus_return_17
cepl_form_if_end_236:
    LEA A0,cepl_form_array_enabled
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_form_eq_zero_true_239
    JMP cepl_form_if_end_238
cepl_form_eq_zero_true_239:
    MOV R0,#7
    JMP cepl_form_fn_focus_return_17
cepl_form_if_end_238:
    MOV R0,[A3+8]
    CALL A2,cepl_form_fn_select_index
    MOV R0,#0
cepl_form_fn_focus_return_17:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_form_fn_enable:
    ADD A3,#-28
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_241
    JMP cepl_form_if_end_240
cepl_form_eq_zero_true_241:
    MOV R0,#1
    JMP cepl_form_fn_enable_return_18
cepl_form_if_end_240:
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_243
    JMP cepl_form_if_end_242
cepl_form_eq_true_243:
    MOV R0,#1
    JMP cepl_form_fn_enable_return_18
cepl_form_if_end_242:
    MOV R0,[A3+4]
    CALL A2,cepl_form_fn_look
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_eq_true_245
    JMP cepl_form_if_end_244
cepl_form_eq_true_245:
    MOV R0,#3
    JMP cepl_form_fn_enable_return_18
cepl_form_if_end_244:
    LEA A0,cepl_form_array_kinds
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_247
    JMP cepl_form_if_end_246
cepl_form_eq_true_247:
    MOV R0,#3
    JMP cepl_form_fn_enable_return_18
cepl_form_if_end_246:
    MOV R0,#1
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_form_if_end_248
    MOV R0,#3
    JMP cepl_form_fn_enable_return_18
cepl_form_if_end_248:
    LEA A0,cepl_form_array_enabled
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,[A3+8]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_250
    JMP cepl_form_if_end_249
cepl_form_eq_true_250:
    MOV R0,#0
    JMP cepl_form_fn_enable_return_18
cepl_form_if_end_249:
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_252
    JMP cepl_form_if_end_251
cepl_form_eq_true_252:
    LEA A0,cepl_form_data_one
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_254
    JMP cepl_form_if_end_253
cepl_form_eq_true_254:
    MOV R0,[A3+16]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_256
    JMP cepl_form_if_end_255
cepl_form_eq_true_256:
    MOV R0,#7
    JMP cepl_form_fn_enable_return_18
cepl_form_if_end_255:
cepl_form_if_end_253:
    MOV R0,[A3+12]
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_258
    JMP cepl_form_if_end_257
cepl_form_eq_true_258:
    MOV R0,[A3+12]
    MOV R1,#0
    CALL A2,cepl_form_fn_next_slot
    MOV [A3+24],R0
    MOV R0,[A3+12]
    MOV R1,[A3+24]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_260
    JMP cepl_form_if_end_259
cepl_form_eq_true_260:
    MOV R0,#7
    JMP cepl_form_fn_enable_return_18
cepl_form_if_end_259:
    MOV R0,[A3+24]
    CALL A2,cepl_form_fn_select_index
cepl_form_if_end_257:
cepl_form_if_end_251:
    LEA A0,cepl_form_array_enabled
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+8]
    MOV [A0],R0
    LEA A0,cepl_form_array_dirty
    MOV R1,[A3+12]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#1
    MOV [A0],R0
    MOV R0,#0
cepl_form_fn_enable_return_18:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_form_fn_start:
    ADD A3,#-36
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#16
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_if_end_261
    MOV R0,#1
    JMP cepl_form_fn_start_return_19
cepl_form_if_end_261:
cepl_form_while_begin_262:
    MOV R0,[A3+8]
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_while_end_263
    MOV R0,[A3+8]
    LEA A1,cepl_form_data_list_index
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_if_end_264
    LEA A0,cepl_form_array_ptrs
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#32
    MOV [A0],A1
    MOV R0,[A3+32]
    MOV R1,[A3+34]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_form_u32_eq_zero_266
    MOV R0,#0
    JMP cepl_form_u32_eq_done_267
cepl_form_u32_eq_zero_266:
    MOV R0,#1
cepl_form_u32_eq_done_267:
    JZ R0,cepl_form_if_end_265
    MOV R0,#6
    JMP cepl_form_fn_start_return_19
cepl_form_if_end_265:
cepl_form_if_end_264:
    LEA A0,cepl_form_array_enabled
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_269
    JMP cepl_form_if_end_268
cepl_form_eq_true_269:
    LEA A0,cepl_form_array_kinds
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_271
    JMP cepl_form_if_end_270
cepl_form_eq_true_271:
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_form_if_end_270:
    MOV R0,[A3+4]
    JZ R0,cepl_form_eq_zero_true_274
    JMP cepl_form_if_else_272
cepl_form_eq_zero_true_274:
    MOV R0,[A3+20]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_eq_true_276
    JMP cepl_form_if_end_275
cepl_form_eq_true_276:
    MOV R0,[A3+8]
    MOV [A3+20],R0
cepl_form_if_end_275:
    JMP cepl_form_if_end_273
cepl_form_if_else_272:
    LEA A0,cepl_form_array_ids
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,[A3+4]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_278
    JMP cepl_form_if_end_277
cepl_form_eq_true_278:
    MOV R0,[A3+8]
    MOV [A3+20],R0
cepl_form_if_end_277:
cepl_form_if_end_273:
cepl_form_if_end_268:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_262
cepl_form_while_end_263:
    LEA A0,cepl_form_data_one
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_280
    JMP cepl_form_if_end_279
cepl_form_eq_true_280:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_if_end_281
    MOV R0,#7
    JMP cepl_form_fn_start_return_19
cepl_form_if_end_281:
cepl_form_if_end_279:
    MOV R0,[A3+20]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_form_eq_true_283
    JMP cepl_form_if_end_282
cepl_form_eq_true_283:
    MOV R0,#7
    JMP cepl_form_fn_start_return_19
cepl_form_if_end_282:
    TERMINAL COLUMNS
    MOV [A3+28],R0
    MOV R0,[A3+28]
    LEA A1,cepl_form_data_columnsv
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_if_end_284
    MOV R0,#5
    JMP cepl_form_fn_start_return_19
cepl_form_if_end_284:
    TERMINAL ROWS
    MOV [A3+28],R0
    MOV R0,[A3+28]
    LEA A1,cepl_form_data_rowsv
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_if_end_285
    MOV R0,#5
    JMP cepl_form_fn_start_return_19
cepl_form_if_end_285:
    TERMINAL COLORCOUNT
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,#16
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_286
    MOV R0,#1
    LEA A1,cepl_form_data_color_ok
    MOV [A1],R0
cepl_form_if_end_286:
    MOV R0,#0
    MOV [A3+8],R0
cepl_form_while_begin_287:
    MOV R0,[A3+8]
    MOV R1,#255
    LT R0,R1
    JZ R0,cepl_form_while_end_288
    LEA A0,cepl_form_array_blanks
    MOV R1,[A3+8]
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
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_287
cepl_form_while_end_288:
    MOV R0,[A3+20]
    CALL A2,cepl_form_fn_select_index
    MOV R0,#1
    LEA A1,cepl_form_data_first_paint
    MOV [A1],R0
    MOV R0,#2
    LEA A1,cepl_form_data_phase
    MOV [A1],R0
    MOV R0,#0
cepl_form_fn_start_return_19:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_form_fn_prev:
    ADD A3,#-8
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
cepl_form_while_begin_289:
    MOV R0,[A3]
    JZ R0,cepl_form_while_end_290
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    LEA A1,cepl_form_data_disp
    MOV [A1],A0
    MOV R1,[A3]
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_291
    ADD A0,R1
    JMP cepl_form_addr_u16_done_292
cepl_form_addr_u16_low_291:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_292:
    MOV [A1],A0
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_form_if_end_293
    MOV R0,[A3]
    JMP cepl_form_fn_prev_return_20
cepl_form_if_end_293:
    MOV R0,#191
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_form_if_end_294
    MOV R0,[A3]
    JMP cepl_form_fn_prev_return_20
cepl_form_if_end_294:
    JMP cepl_form_while_begin_289
cepl_form_while_end_290:
    MOV R0,#0
cepl_form_fn_prev_return_20:
    ADD A3,#8
    RET A2
cepl_form_fn_follow:
    ADD A3,#-8
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
cepl_form_while_begin_295:
    MOV R0,[A3]
    LEA A1,cepl_form_data_used
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_while_end_296
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    LEA A1,cepl_form_data_disp
    MOV [A1],A0
    MOV R1,[A3]
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_297
    ADD A0,R1
    JMP cepl_form_addr_u16_done_298
cepl_form_addr_u16_low_297:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_298:
    MOV [A1],A0
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_form_if_end_299
    MOV R0,[A3]
    JMP cepl_form_fn_follow_return_21
cepl_form_if_end_299:
    MOV R0,#191
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_form_if_end_300
    MOV R0,[A3]
    JMP cepl_form_fn_follow_return_21
cepl_form_if_end_300:
    JMP cepl_form_while_begin_295
cepl_form_while_end_296:
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
cepl_form_fn_follow_return_21:
    ADD A3,#8
    RET A2
cepl_form_fn_erase:
    ADD A3,#-16
    MOV [A3],R0
    MOV [A3+4],R1
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,[A3]
    MOV [A3+12],R0
cepl_form_while_begin_301:
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    MOV R1,[A3+4]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_while_end_302
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    LEA A1,cepl_form_data_disp
    MOV [A1],A0
    MOV R1,[A3+4]
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_303
    ADD A0,R1
    JMP cepl_form_addr_u16_done_304
cepl_form_addr_u16_low_303:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_304:
    MOV [A1],A0
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    LEA A1,cepl_form_data_disp
    MOV [A1],A0
    MOV R1,[A3+12]
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_305
    ADD A0,R1
    JMP cepl_form_addr_u16_done_306
cepl_form_addr_u16_low_305:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_306:
    MOV [A1],A0
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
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
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_301
cepl_form_while_end_302:
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV R0,[A3+12]
    LEA A1,cepl_form_data_used
    MOV [A1],R0
    MOV R0,[A3]
    LEA A1,cepl_form_data_pos
    MOV [A1],R0
cepl_form_fn_erase_return_22:
    ADD A3,#16
    RET A2
cepl_form_fn_fetch:
    ADD A3,#-4
    MOV [A3],R0
    LEA A0,cepl_form_array_ptrs
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_form_data_ptr
    MOV [A0],A1
    LEA A0,cepl_form_array_lens
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    LEA A1,cepl_form_data_used
    MOV [A1],R0
    LEA A0,cepl_form_array_points
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    LEA A1,cepl_form_data_pos
    MOV [A1],R0
cepl_form_fn_fetch_return_23:
    ADD A3,#4
    RET A2
cepl_form_fn_add_text:
    ADD A3,#-24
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
    INPUT TEXTLEN
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_form_eq_zero_true_308
    JMP cepl_form_if_end_307
cepl_form_eq_zero_true_308:
    MOV R0,#0
    JMP cepl_form_fn_add_text_return_24
cepl_form_if_end_307:
    MOV R0,#255
    LEA A0,cepl_form_array_keybuf
    INPUT TEXTCOPY A0 R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_form_if_end_309
    MOV R0,#8
    JMP cepl_form_fn_add_text_return_24
cepl_form_if_end_309:
    MOV R0,[A3+8]
    LEA A0,cepl_form_array_keybuf
    CALL A2,cepl_form_fn_utfok
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_form_eq_zero_true_311
    JMP cepl_form_if_end_310
cepl_form_eq_zero_true_311:
    MOV R0,#7
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_form_fn_add_text_return_24
cepl_form_if_end_310:
    LEA A0,cepl_form_array_caps
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    LEA A1,cepl_form_data_used
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_form_if_end_312
    MOV R0,#6
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_form_fn_add_text_return_24
cepl_form_if_end_312:
    MOV R0,#1
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    MOV [A3+12],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    MOV R1,[A3+8]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_form_while_begin_313:
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_form_while_end_314
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    LEA A1,cepl_form_data_disp
    MOV [A1],A0
    MOV R1,[A3+16]
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_315
    ADD A0,R1
    JMP cepl_form_addr_u16_done_316
cepl_form_addr_u16_low_315:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_316:
    MOV [A1],A0
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+4],R0
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    LEA A1,cepl_form_data_disp
    MOV [A1],A0
    MOV R1,[A3+12]
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_317
    ADD A0,R1
    JMP cepl_form_addr_u16_done_318
cepl_form_addr_u16_low_317:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_318:
    MOV [A1],A0
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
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
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_form_while_begin_313
cepl_form_while_end_314:
    MOV R0,#0
    MOV [A3+12],R0
cepl_form_while_begin_319:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_form_while_end_320
    LEA A0,cepl_form_array_keybuf
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+4],R0
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    LEA A1,cepl_form_data_disp
    MOV [A1],A0
    LEA A0,cepl_form_data_pos
    MOV R1,[A0]
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_321
    ADD A0,R1
    JMP cepl_form_addr_u16_done_322
cepl_form_addr_u16_low_321:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_322:
    MOV [A1],A0
    LEA A1,cepl_form_data_disp
    MOV A0,[A1]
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
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_319
cepl_form_while_end_320:
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    MOV R1,[A3+8]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,#0
cepl_form_fn_add_text_return_24:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_form_fn_step:
    ADD A3,#-40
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
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_origin
    MOV [A1],R0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_if_end_323
    MOV R0,#1
    JMP cepl_form_fn_step_return_25
cepl_form_if_end_323:
    INPUT KIND
    MOV [A3+8],R0
    LEA A0,cepl_form_array_kinds
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+4],R0
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_326
    JMP cepl_form_if_else_324
cepl_form_eq_true_326:
    INPUT KEY
    MOV [A3+12],R0
    MOV R0,[A3+4]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_form_eq_true_328
    JMP cepl_form_if_end_327
cepl_form_eq_true_328:
    MOV R0,[A3+12]
    MOV R1,#41
    SUB R0,R1
    JZ R0,cepl_form_if_end_329
    MOV R0,[A3+12]
    MOV R1,#43
    SUB R0,R1
    JZ R0,cepl_form_if_end_330
    MOV R0,[A3+12]
    MOV R1,#59
    SUB R0,R1
    JZ R0,cepl_form_eq_true_332
    JMP cepl_form_if_end_331
cepl_form_eq_true_332:
    MOV R0,#40
    MOV [A3+12],R0
cepl_form_if_end_331:
    MOV R0,[A3+12]
    LISTVIEW KEY R0
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    LEA A0,cepl_form_data_reply
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_333
    LEA A0,cepl_form_array_ids
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    LEA A1,cepl_form_data_origin
    MOV [A1],R0
cepl_form_if_end_333:
    MOV R0,#0
    JMP cepl_form_fn_step_return_25
cepl_form_if_end_330:
cepl_form_if_end_329:
cepl_form_if_end_327:
    MOV R0,[A3+12]
    MOV R1,#41
    SUB R0,R1
    JZ R0,cepl_form_eq_true_335
    JMP cepl_form_if_end_334
cepl_form_eq_true_335:
    MOV R0,#4
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
cepl_form_if_end_334:
    MOV R0,[A3+12]
    MOV R1,#59
    SUB R0,R1
    JZ R0,cepl_form_eq_true_337
    JMP cepl_form_if_end_336
cepl_form_eq_true_337:
    MOV R0,#3
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
cepl_form_if_end_336:
    MOV R0,[A3+12]
    MOV R1,#88
    SUB R0,R1
    JZ R0,cepl_form_eq_true_339
    JMP cepl_form_if_end_338
cepl_form_eq_true_339:
    MOV R0,#40
    MOV [A3+12],R0
cepl_form_if_end_338:
    MOV R0,[A3+12]
    MOV R1,#40
    SUB R0,R1
    JZ R0,cepl_form_eq_true_341
    JMP cepl_form_if_end_340
cepl_form_eq_true_341:
    MOV R0,[A3+4]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_344
    JMP cepl_form_if_else_342
cepl_form_eq_true_344:
    MOV R0,#5
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    JMP cepl_form_if_end_343
cepl_form_if_else_342:
    LEA A0,cepl_form_data_one
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_347
    JMP cepl_form_if_else_345
cepl_form_eq_true_347:
    MOV R0,#3
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    JMP cepl_form_if_end_346
cepl_form_if_else_345:
    MOV R0,#81
    MOV [A3+12],R0
cepl_form_if_end_346:
cepl_form_if_end_343:
cepl_form_if_end_340:
    LEA A0,cepl_form_data_reply
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_348
    LEA A0,cepl_form_array_ids
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    LEA A1,cepl_form_data_origin
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_form_fn_step_return_25
cepl_form_if_end_348:
    MOV R0,[A3+12]
    MOV R1,#43
    SUB R0,R1
    JZ R0,cepl_form_eq_true_350
    JMP cepl_form_if_end_349
cepl_form_eq_true_350:
    MOV R0,#225
    INPUT DOWN R0
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_form_eq_zero_true_352
    JMP cepl_form_if_end_351
cepl_form_eq_zero_true_352:
    MOV R0,#229
    INPUT DOWN R0
    MOV [A3+24],R0
cepl_form_if_end_351:
    MOV R0,#81
    MOV [A3+12],R0
cepl_form_if_end_349:
    MOV R0,[A3+12]
    MOV R1,#82
    SUB R0,R1
    JZ R0,cepl_form_eq_true_354
    JMP cepl_form_if_end_353
cepl_form_eq_true_354:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,#81
    MOV [A3+12],R0
cepl_form_if_end_353:
    MOV R0,[A3+12]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_form_eq_true_356
    JMP cepl_form_if_end_355
cepl_form_eq_true_356:
    LEA A0,cepl_form_data_current
    MOV R0,[A0]
    MOV R1,[A3+24]
    CALL A2,cepl_form_fn_next_slot
    MOV [A3+16],R0
    MOV R0,[A3+16]
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_if_end_357
    MOV R0,[A3+16]
    CALL A2,cepl_form_fn_select_index
    MOV R0,#2
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    LEA A0,cepl_form_array_ids
    MOV R1,[A3+16]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    LEA A1,cepl_form_data_origin
    MOV [A1],R0
cepl_form_if_end_357:
    MOV R0,#0
    JMP cepl_form_fn_step_return_25
cepl_form_if_end_355:
    JMP cepl_form_if_end_325
cepl_form_if_else_324:
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_form_if_end_358
    MOV R0,#0
    JMP cepl_form_fn_step_return_25
cepl_form_if_end_358:
cepl_form_if_end_325:
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_if_end_359
    MOV R0,#0
    JMP cepl_form_fn_step_return_25
cepl_form_if_end_359:
    LEA A0,cepl_form_data_current
    MOV R0,[A0]
    CALL A2,cepl_form_fn_fetch
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,#1
    MOV [A3+36],R0
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_form_eq_true_362
    JMP cepl_form_if_else_360
cepl_form_eq_true_362:
    CALL A2,cepl_form_fn_add_text
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_form_if_end_363
    MOV R0,[A3+20]
    JMP cepl_form_fn_step_return_25
cepl_form_if_end_363:
    JMP cepl_form_if_end_361
cepl_form_if_else_360:
    MOV R0,[A3+12]
    MOV R1,#74
    SUB R0,R1
    JZ R0,cepl_form_eq_true_365
    JMP cepl_form_if_end_364
cepl_form_eq_true_365:
    MOV R0,#0
    LEA A1,cepl_form_data_pos
    MOV [A1],R0
cepl_form_if_end_364:
    MOV R0,[A3+12]
    MOV R1,#77
    SUB R0,R1
    JZ R0,cepl_form_eq_true_367
    JMP cepl_form_if_end_366
cepl_form_eq_true_367:
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    LEA A1,cepl_form_data_pos
    MOV [A1],R0
cepl_form_if_end_366:
    MOV R0,[A3+12]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_form_eq_true_369
    JMP cepl_form_if_end_368
cepl_form_eq_true_369:
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    CALL A2,cepl_form_fn_prev
    LEA A1,cepl_form_data_pos
    MOV [A1],R0
cepl_form_if_end_368:
    MOV R0,[A3+12]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_form_eq_true_371
    JMP cepl_form_if_end_370
cepl_form_eq_true_371:
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    CALL A2,cepl_form_fn_follow
    LEA A1,cepl_form_data_pos
    MOV [A1],R0
cepl_form_if_end_370:
    MOV R0,[A3+12]
    MOV R1,#42
    SUB R0,R1
    JZ R0,cepl_form_eq_true_373
    JMP cepl_form_if_end_372
cepl_form_eq_true_373:
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_374
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    CALL A2,cepl_form_fn_prev
    MOV [A3+16],R0
    MOV R0,[A3+16]
    LEA A0,cepl_form_data_pos
    MOV R1,[A0]
    CALL A2,cepl_form_fn_erase
    MOV R0,#1
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
cepl_form_if_end_374:
cepl_form_if_end_372:
    MOV R0,[A3+12]
    MOV R1,#76
    SUB R0,R1
    JZ R0,cepl_form_eq_true_376
    JMP cepl_form_if_end_375
cepl_form_eq_true_376:
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    LEA A1,cepl_form_data_used
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_if_end_377
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    CALL A2,cepl_form_fn_follow
    MOV [A3+16],R0
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    MOV R1,[A3+16]
    CALL A2,cepl_form_fn_erase
    MOV R0,#1
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
cepl_form_if_end_377:
cepl_form_if_end_375:
cepl_form_if_end_361:
    LEA A0,cepl_form_data_reply
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_378
    LEA A0,cepl_form_array_ids
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    LEA A1,cepl_form_data_origin
    MOV [A1],R0
cepl_form_if_end_378:
    LEA A0,cepl_form_data_reply
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_380
    JMP cepl_form_if_end_379
cepl_form_eq_true_380:
    LEA A0,cepl_form_array_dirty
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_form_eq_zero_true_382
    JMP cepl_form_if_end_381
cepl_form_eq_zero_true_382:
    LEA A0,cepl_form_array_widths
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#-3
    MOV [A0],R0
    MOV R0,[A3+32]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_form_if_end_383
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_form_if_end_384
    MOV R0,[A3+28]
    LEA A1,cepl_form_data_tail_at
    MOV [A1],R0
    MOV R0,#2
    MOV [A3+36],R0
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_form_if_end_385
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    LEA A1,cepl_form_data_tail_at
    MOV [A1],R0
    MOV R0,#3
    MOV [A3+36],R0
cepl_form_if_end_385:
cepl_form_if_end_384:
cepl_form_if_end_383:
cepl_form_if_end_381:
    LEA A0,cepl_form_array_lens
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    LEA A1,cepl_form_data_used
    MOV R0,[A1]
    MOV [A0],R0
    LEA A0,cepl_form_array_dirty
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+36]
    MOV [A0],R0
cepl_form_if_end_379:
    MOV R0,[A3+28]
    LEA A1,cepl_form_data_pos
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_if_end_386
    LEA A0,cepl_form_array_points
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    LEA A1,cepl_form_data_pos
    MOV R0,[A1]
    MOV [A0],R0
    LEA A0,cepl_form_array_dirty
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+36]
    MOV [A0],R0
cepl_form_if_end_386:
    MOV R0,#0
cepl_form_fn_step_return_25:
    MOV A2,[A3]
    ADD A3,#40
    RET A2
cepl_form_fn_action:
    LEA A0,cepl_form_data_reply
    MOV R0,[A0]
cepl_form_fn_action_return_26:
    RET A2
cepl_form_fn_source:
    LEA A0,cepl_form_data_origin
    MOV R0,[A0]
cepl_form_fn_source_return_27:
    RET A2
cepl_form_fn_spaces:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
cepl_form_while_begin_387:
    MOV R0,[A3+4]
    JZ R0,cepl_form_while_end_388
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_389
    JMP cepl_form_fn_spaces_return_28
cepl_form_if_end_389:
    MOV R0,[A3+4]
    MOV [A3+8],R0
    MOV R0,#255
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_form_if_end_390
    MOV R0,#255
    MOV [A3+8],R0
cepl_form_if_end_390:
    MOV R0,[A3+8]
    LEA A0,cepl_form_array_blanks
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    MOV [A0],R0
    JMP cepl_form_while_begin_387
cepl_form_while_end_388:
cepl_form_fn_spaces_return_28:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_form_fn_slice:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_391
    JMP cepl_form_fn_slice_return_29
cepl_form_if_end_391:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_form_if_end_392
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R1,[A3+4]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_393
    ADD A0,R1
    JMP cepl_form_addr_u16_done_394
cepl_form_addr_u16_low_393:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_394:
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    MOV R1,[A3+4]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    TERMINAL UTF8 A0 R0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_if_end_392:
cepl_form_fn_slice_return_29:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_form_fn_mark:
    ADD A3,#-8
    MOV [A3],A2
    MOV [A3+4],R0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_395
    JMP cepl_form_fn_mark_return_30
cepl_form_if_end_395:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_397
    JMP cepl_form_if_end_396
cepl_form_eq_true_397:
    LEA A0,cepl_form_str_1
    TERMINAL TEXT A0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_fn_mark_return_30
cepl_form_if_end_396:
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_399
    JMP cepl_form_if_end_398
cepl_form_eq_true_399:
    LEA A0,cepl_form_str_2
    TERMINAL TEXT A0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_fn_mark_return_30
cepl_form_if_end_398:
    LEA A0,cepl_form_str_3
    TERMINAL TEXT A0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_fn_mark_return_30:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_form_fn_draw_field:
    ADD A3,#-48
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV [A3+16],R3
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
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-3
    MOV [A0],R0
    LEA A0,cepl_form_array_lefts
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+20],R0
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    CALL A2,cepl_form_fn_cells
    MOV [A3+24],R0
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    CALL A2,cepl_form_fn_cells
    MOV [A3+28],R0
    MOV R0,[A3+24]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_form_if_end_400
    MOV R0,[A3+24]
    MOV [A3+20],R0
cepl_form_if_end_400:
    MOV R0,[A3+24]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    MOV R1,[A3+20]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_401
    MOV R0,[A3+24]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    MOV [A0],R0
cepl_form_if_end_401:
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV R1,[A3+28]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_else_402
    MOV R0,#0
    MOV [A3+20],R0
    JMP cepl_form_if_end_403
cepl_form_if_else_402:
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+28]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_form_if_end_404
    MOV R0,[A3+28]
    MOV [A3+20],R0
cepl_form_if_end_404:
cepl_form_if_end_403:
    LEA A0,cepl_form_array_lefts
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+20]
    MOV [A0],R0
    MOV R0,[A3+4]
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_407
    JMP cepl_form_if_else_405
cepl_form_eq_true_407:
    MOV R0,[A3+12]
    LEA A1,cepl_form_data_carety
    MOV [A1],R0
    MOV R0,[A3+16]
    LEA A1,cepl_form_data_caretx
    MOV [A1],R0
    LEA A0,cepl_form_data_caretx
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
    LEA A0,cepl_form_data_caretx
    MOV R0,[A0]
    MOV R1,[A3+24]
    ADD R0,R1
    MOV [A0],R0
    LEA A0,cepl_form_data_caretx
    MOV R0,[A0]
    MOV R1,[A3+20]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,#1
    CALL A2,cepl_form_fn_mark
    JMP cepl_form_if_end_406
cepl_form_if_else_405:
    MOV R0,#0
    CALL A2,cepl_form_fn_mark
cepl_form_if_end_406:
    MOV R0,[A3+20]
    JZ R0,cepl_form_if_else_408
    MOV R0,#2
    CALL A2,cepl_form_fn_mark
    JMP cepl_form_if_end_409
cepl_form_if_else_408:
    MOV R0,#0
    CALL A2,cepl_form_fn_mark
cepl_form_if_end_409:
    MOV R0,#0
    MOV [A3+40],R0
cepl_form_while_begin_410:
    MOV R0,[A3+40]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_form_while_end_411
    MOV R0,[A3+36]
    CALL A2,cepl_form_fn_follow
    MOV [A3+36],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_410
cepl_form_while_end_411:
    MOV R0,[A3+36]
    MOV [A3+32],R0
    MOV R0,[A3+8]
    MOV [A3+40],R0
cepl_form_while_begin_412:
    MOV R0,[A3+44]
    MOV R1,[A3+40]
    LT R0,R1
    JZ R0,cepl_form_while_end_413
    MOV R0,[A3+32]
    LEA A1,cepl_form_data_used
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_416
    JMP cepl_form_if_else_414
cepl_form_eq_true_416:
    MOV R0,[A3+44]
    MOV [A3+40],R0
    JMP cepl_form_if_end_415
cepl_form_if_else_414:
    MOV R0,[A3+32]
    CALL A2,cepl_form_fn_follow
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_form_if_end_415:
    JMP cepl_form_while_begin_412
cepl_form_while_end_413:
    MOV R0,[A3+36]
    MOV R1,[A3+32]
    CALL A2,cepl_form_fn_slice
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    MOV R1,[A3+44]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+8]
    CALL A2,cepl_form_fn_spaces
    MOV R0,[A3+32]
    LEA A1,cepl_form_data_used
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_if_else_417
    MOV R0,#1
    CALL A2,cepl_form_fn_mark
    JMP cepl_form_if_end_418
cepl_form_if_else_417:
    MOV R0,#0
    CALL A2,cepl_form_fn_mark
cepl_form_if_end_418:
cepl_form_fn_draw_field_return_31:
    MOV A2,[A3]
    ADD A3,#48
    RET A2
cepl_form_fn_draw_title:
    ADD A3,#-36
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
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
    MOV R0,[A3+4]
    CALL A2,cepl_form_fn_get_title
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    LEA A0,cepl_form_array_keybuf
    MOV A1,A3
    ADD A1,#16
    MOV A1,[A1]
    MOV R3,#256
    JZ R3,cepl_form_text_copy_trunc_422
cepl_form_text_copy_419:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_form_text_copy_last_420
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_form_text_copy_fit_421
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
    JMP cepl_form_text_copy_419
cepl_form_text_copy_last_420:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_form_text_copy_fit_421
    JMP cepl_form_text_copy_trunc_422
cepl_form_text_copy_fit_421:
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
    JMP cepl_form_text_copy_done_423
cepl_form_text_copy_trunc_422:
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
cepl_form_text_copy_done_423:
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_424
    JMP cepl_form_fn_draw_title_return_32
cepl_form_if_end_424:
    MOV R0,#256
    LEA A0,cepl_form_array_keybuf
    CALL A2,cepl_form_fn_measure
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    LEA A1,cepl_form_data_used
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_if_end_425
    MOV R0,#8
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_fn_draw_title_return_32
cepl_form_if_end_425:
    MOV R0,#0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_used
    MOV R0,[A0]
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    CALL A2,cepl_form_fn_cells
    MOV [A3+20],R0
    MOV R0,[A3+12]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_427
    JMP cepl_form_if_end_426
cepl_form_eq_true_427:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-4
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_form_if_end_428
    MOV R0,#8
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_fn_draw_title_return_32
cepl_form_if_end_428:
    MOV R0,[A3+4]
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_431
    JMP cepl_form_if_else_429
cepl_form_eq_true_431:
    LEA A0,cepl_form_str_4
    TERMINAL TEXT A0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_if_end_430
cepl_form_if_else_429:
    LEA A0,cepl_form_str_5
    TERMINAL TEXT A0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_if_end_430:
    MOV R0,#0
    LEA A0,cepl_form_data_used
    MOV R1,[A0]
    CALL A2,cepl_form_fn_slice
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    MOV R1,[A3+20]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+8]
    CALL A2,cepl_form_fn_spaces
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_433
    JMP cepl_form_if_end_432
cepl_form_eq_zero_true_433:
    MOV R0,[A3+4]
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_436
    JMP cepl_form_if_else_434
cepl_form_eq_true_436:
    LEA A0,cepl_form_str_6
    TERMINAL TEXT A0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_if_end_435
cepl_form_if_else_434:
    LEA A0,cepl_form_str_7
    TERMINAL TEXT A0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_if_end_435:
cepl_form_if_end_432:
    JMP cepl_form_fn_draw_title_return_32
cepl_form_if_end_426:
    MOV R0,#0
    MOV [A3+32],R0
    LEA A0,cepl_form_array_caps
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JZ R0,cepl_form_eq_zero_true_438
    JMP cepl_form_if_end_437
cepl_form_eq_zero_true_438:
    MOV R0,[A3+8]
    MOV [A3+32],R0
cepl_form_if_end_437:
    MOV R0,[A3+8]
    MOV R1,[A3+20]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_439
    MOV R0,#0
    LEA A0,cepl_form_data_used
    MOV R1,[A0]
    CALL A2,cepl_form_fn_slice
    MOV R0,[A3+20]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_form_if_end_440
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    MOV R1,[A3+20]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+32]
    CALL A2,cepl_form_fn_spaces
cepl_form_if_end_440:
    LEA A0,cepl_form_array_caps
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+20]
    MOV [A0],R0
    JMP cepl_form_fn_draw_title_return_32
cepl_form_if_end_439:
    LEA A0,cepl_form_array_caps
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A3+8]
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV R1,#3
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_441
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-3
    MOV [A0],R0
    MOV R0,#1
    MOV [A3+24],R0
cepl_form_if_end_441:
cepl_form_while_begin_442:
    MOV R0,[A3+8]
    JZ R0,cepl_form_while_end_443
    MOV R0,[A3+28]
    CALL A2,cepl_form_fn_follow
    MOV [A3+28],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_form_while_begin_442
cepl_form_while_end_443:
    MOV R0,#0
    MOV R1,[A3+28]
    CALL A2,cepl_form_fn_slice
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_445
    JMP cepl_form_if_end_444
cepl_form_eq_zero_true_445:
    MOV R0,[A3+24]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_447
    JMP cepl_form_if_end_446
cepl_form_eq_true_447:
    LEA A0,cepl_form_str_8
    TERMINAL TEXT A0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_if_end_446:
cepl_form_if_end_444:
cepl_form_fn_draw_title_return_32:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_form_fn_draw:
    ADD A3,#-48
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
    LEA A0,cepl_form_array_xs
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+8],R0
    LEA A0,cepl_form_array_ys
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+12],R0
    LEA A0,cepl_form_array_widths
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+16],R0
    LEA A0,cepl_form_array_kinds
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+20],R0
    LEA A0,cepl_form_array_enabled
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+20]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_form_eq_true_449
    JMP cepl_form_if_end_448
cepl_form_eq_true_449:
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,[A3+4]
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_451
    JMP cepl_form_if_end_450
cepl_form_eq_true_451:
    MOV R0,#1
    MOV [A3+28],R0
cepl_form_if_end_450:
    MOV R0,[A3+24]
    JZ R0,cepl_form_eq_zero_true_453
    JMP cepl_form_if_end_452
cepl_form_eq_zero_true_453:
    MOV R0,#2
    MOV [A3+28],R0
cepl_form_if_end_452:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    MOV R2,[A3+28]
    LEA A0,cepl_form_data_color_ok
    MOV R3,[A0]
    LISTVIEW PAINT R0 R1 R2 R3
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_fn_draw_return_33
cepl_form_if_end_448:
    MOV R0,[A3+4]
    CALL A2,cepl_form_fn_fetch
    LEA A0,cepl_form_data_color_ok
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_454
    MOV R0,[A3+4]
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_eq_true_457
    JMP cepl_form_if_else_455
cepl_form_eq_true_457:
    MOV R0,#15
    MOV R1,#4
    TERMINAL COLORS R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_if_end_456
cepl_form_if_else_455:
    MOV R0,[A3+20]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_form_eq_true_460
    JMP cepl_form_if_else_458
cepl_form_eq_true_460:
    MOV R0,#14
    MOV R1,#0
    TERMINAL COLORS R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_if_end_459
cepl_form_if_else_458:
    MOV R0,[A3+24]
    JZ R0,cepl_form_eq_zero_true_463
    JMP cepl_form_if_else_461
cepl_form_eq_zero_true_463:
    MOV R0,#8
    MOV R1,#0
    TERMINAL COLORS R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    JMP cepl_form_if_end_462
cepl_form_if_else_461:
    MOV R0,#15
    MOV R1,#0
    TERMINAL COLORS R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_if_end_462:
cepl_form_if_end_459:
cepl_form_if_end_456:
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_464
    JMP cepl_form_fn_draw_return_33
cepl_form_if_end_464:
cepl_form_if_end_454:
    MOV R0,#0
    MOV [A3+32],R0
    MOV R0,#0
    MOV [A3+36],R0
    LEA A0,cepl_form_array_dirty
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV R0,#1
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_form_if_end_465
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
    LEA A0,cepl_form_data_tail_at
    MOV R0,[A0]
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    CALL A2,cepl_form_fn_cells
    MOV [A3+36],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    MOV R1,[A3+36]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,[A3+12]
    LEA A1,cepl_form_data_carety
    MOV [A1],R0
    MOV R0,[A3+8]
    LEA A1,cepl_form_data_caretx
    MOV [A1],R0
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    LEA A1,cepl_form_data_tail_at
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_form_if_end_466
    MOV R0,#0
    MOV [A3+40],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    LEA A1,cepl_form_data_ptr
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#44
    MOV [A1],A0
    LEA A0,cepl_form_data_tail_at
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#44
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_form_addr_u16_low_467
    ADD A0,R1
    JMP cepl_form_addr_u16_done_468
cepl_form_addr_u16_low_467:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_form_addr_u16_done_468:
    MOV [A1],A0
    LEA A0,cepl_form_data_pos
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    LEA A1,cepl_form_data_tail_at
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV A1,A3
    ADD A1,#44
    MOV A0,[A1]
    CALL A2,cepl_form_fn_cells
    MOV [A3+36],R0
    LEA A0,cepl_form_data_caretx
    MOV R0,[A0]
    MOV R1,[A3+36]
    ADD R0,R1
    MOV [A0],R0
cepl_form_if_end_466:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_tail_at
    MOV R0,[A0]
    LEA A0,cepl_form_data_used
    MOV R1,[A0]
    CALL A2,cepl_form_fn_slice
    MOV R0,[A3+32]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_form_eq_true_470
    JMP cepl_form_if_end_469
cepl_form_eq_true_470:
    MOV R0,#1
    CALL A2,cepl_form_fn_spaces
cepl_form_if_end_469:
    JMP cepl_form_fn_draw_return_33
cepl_form_if_end_465:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_472
    JMP cepl_form_if_end_471
cepl_form_eq_zero_true_472:
    MOV R0,[A3+20]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_475
    JMP cepl_form_if_else_473
cepl_form_eq_true_475:
    MOV R0,[A3+4]
    MOV R1,[A3+16]
    MOV R2,[A3+12]
    MOV R3,[A3+8]
    CALL A2,cepl_form_fn_draw_field
    JMP cepl_form_if_end_474
cepl_form_if_else_473:
    MOV R0,[A3+4]
    MOV R1,[A3+16]
    MOV R2,[A3+20]
    CALL A2,cepl_form_fn_draw_title
cepl_form_if_end_474:
cepl_form_if_end_471:
cepl_form_fn_draw_return_33:
    MOV A2,[A3]
    ADD A3,#48
    RET A2
cepl_form_fn_paint:
    ADD A3,#-16
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_if_end_476
    MOV R0,#1
    JMP cepl_form_fn_paint_return_34
cepl_form_if_end_476:
    MOV R0,#0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_list_index
    MOV R0,[A0]
    MOV R1,#16
    LT R0,R1
    JZ R0,cepl_form_if_end_477
    LISTVIEW DIRTY
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_form_if_end_478
    LEA A0,cepl_form_array_dirty
    LEA A1,cepl_form_data_list_index
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#1
    MOV [A0],R0
cepl_form_if_end_478:
cepl_form_if_end_477:
cepl_form_while_begin_479:
    MOV R0,[A3+4]
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_while_end_480
    LEA A0,cepl_form_array_dirty
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_form_if_end_481
    MOV R0,[A3+12]
    JZ R0,cepl_form_eq_zero_true_483
    JMP cepl_form_if_end_482
cepl_form_eq_zero_true_483:
    MOV R0,#1
    MOV [A3+12],R0
    MOV R0,#0
    TERMINAL VISIBLE R0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_485
    JMP cepl_form_if_end_484
cepl_form_eq_zero_true_485:
    LEA A0,cepl_form_data_first_paint
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_486
    MOV R0,#0
    LEA A1,cepl_form_data_first_paint
    MOV [A1],R0
    TERMINAL CLEAR
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_if_end_486:
cepl_form_if_end_484:
cepl_form_if_end_482:
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_488
    JMP cepl_form_if_end_487
cepl_form_eq_zero_true_488:
    MOV R0,[A3+4]
    CALL A2,cepl_form_fn_draw
cepl_form_if_end_487:
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_489
    MOV R0,#3
    LEA A1,cepl_form_data_phase
    MOV [A1],R0
    MOV R0,#8
    JMP cepl_form_fn_paint_return_34
cepl_form_if_end_489:
    LEA A0,cepl_form_array_dirty
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    MOV R0,#0
    MOV [A0],R0
cepl_form_if_end_481:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_479
cepl_form_while_end_480:
    MOV R0,[A3+12]
    JZ R0,cepl_form_eq_zero_true_491
    JMP cepl_form_if_end_490
cepl_form_eq_zero_true_491:
    MOV R0,#0
    JMP cepl_form_fn_paint_return_34
cepl_form_if_end_490:
    LEA A0,cepl_form_data_color_ok
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_492
    MOV R0,#65535
    MOV R1,#65535
    TERMINAL COLORS R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_if_end_492:
    LEA A0,cepl_form_array_kinds
    LEA A1,cepl_form_data_current
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    MOV R0,[A0]
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_form_eq_true_494
    JMP cepl_form_if_end_493
cepl_form_eq_true_494:
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_496
    JMP cepl_form_if_end_495
cepl_form_eq_zero_true_496:
    LEA A0,cepl_form_data_carety
    MOV R0,[A0]
    LEA A0,cepl_form_data_caretx
    MOV R1,[A0]
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_eq_zero_true_498
    JMP cepl_form_if_end_497
cepl_form_eq_zero_true_498:
    MOV R0,#1
    TERMINAL VISIBLE R0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
cepl_form_if_end_497:
cepl_form_if_end_495:
cepl_form_if_end_493:
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_499
    MOV R0,#3
    LEA A1,cepl_form_data_phase
    MOV [A1],R0
    MOV R0,#8
    JMP cepl_form_fn_paint_return_34
cepl_form_if_end_499:
    MOV R0,#0
cepl_form_fn_paint_return_34:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_form_fn_close:
    ADD A3,#-12
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_form_data_phase
    MOV R0,[A0]
    MOV R1,#2
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_form_if_end_500
    LEA A0,cepl_form_data_color_ok
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_501
    MOV R0,#65535
    MOV R1,#65535
    TERMINAL COLORS R0 R1
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_502
    MOV R0,#8
    MOV [A3+4],R0
cepl_form_if_end_502:
cepl_form_if_end_501:
    MOV R0,#1
    TERMINAL VISIBLE R0
    LEA A1,cepl_form_data_io
    MOV [A1],R0
    LEA A0,cepl_form_data_io
    MOV R0,[A0]
    JZ R0,cepl_form_if_end_503
    MOV R0,#8
    MOV [A3+4],R0
cepl_form_if_end_503:
cepl_form_if_end_500:
cepl_form_while_begin_504:
    MOV R0,[A3+8]
    LEA A1,cepl_form_data_nc
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_form_while_end_505
    LEA A0,cepl_form_array_ptrs
    MOV R1,[A3+8]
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
    MOV R0,[A3+8]
    LEA A0,cepl_form_str_0
    CALL A2,cepl_form_fn_keep_title
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_form_while_begin_504
cepl_form_while_end_505:
    LISTVIEW RESET
    MOV R0,#16
    LEA A1,cepl_form_data_list_index
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_form_data_ptr
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_form_data_disp
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_form_data_nc
    MOV [A1],R0
    MOV R0,#16
    LEA A1,cepl_form_data_current
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_phase
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_reply
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_form_data_origin
    MOV [A1],R0
    MOV R0,[A3+4]
cepl_form_fn_close_return_35:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
; ---- language string literals ----
cepl_form_str_0: .byte 0x00
cepl_form_str_1: .byte 0x3E,0x00
cepl_form_str_2: .byte 0x3C,0x00
cepl_form_str_3: .byte 0x20,0x00
cepl_form_str_4: .byte 0x3C,0x20,0x00
cepl_form_str_5: .byte 0x5B,0x20,0x00
cepl_form_str_6: .byte 0x20,0x3E,0x00
cepl_form_str_7: .byte 0x20,0x5D,0x00
cepl_form_str_8: .byte 0x2E,0x2E,0x2E,0x00
; ---- language scalar data ----
cepl_form_data_phase: .word 0
cepl_form_data_nc: .word 0
cepl_form_data_list_index: .word 16
cepl_form_data_list_height: .word 0
cepl_form_data_columnsv: .word 0
cepl_form_data_rowsv: .word 0
cepl_form_data_current: .word 16
cepl_form_data_one: .word 0
cepl_form_data_reply: .word 0
cepl_form_data_origin: .word 0
cepl_form_data_first_paint: .word 0
cepl_form_data_color_ok: .word 0
cepl_form_data_title0: .word 0,0
cepl_form_data_title1: .word 0,0
cepl_form_data_title2: .word 0,0
cepl_form_data_title3: .word 0,0
cepl_form_data_title4: .word 0,0
cepl_form_data_title5: .word 0,0
cepl_form_data_title6: .word 0,0
cepl_form_data_title7: .word 0,0
cepl_form_data_title8: .word 0,0
cepl_form_data_title9: .word 0,0
cepl_form_data_title10: .word 0,0
cepl_form_data_title11: .word 0,0
cepl_form_data_title12: .word 0,0
cepl_form_data_title13: .word 0,0
cepl_form_data_title14: .word 0,0
cepl_form_data_title15: .word 0,0
cepl_form_data_ptr: .word 0,0
cepl_form_data_disp: .word 0,0
cepl_form_data_pos: .word 0
cepl_form_data_used: .word 0
cepl_form_data_tail_at: .word 0
cepl_form_data_caretx: .word 0
cepl_form_data_carety: .word 0
cepl_form_data_io: .word 0
; ---- language arrays ----
cepl_form_array_ids: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_kinds: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_ys: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_xs: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_widths: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_enabled: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_dirty: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_caps: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_lens: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_points: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_lefts: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_ptrs: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_keybuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_form_array_blanks: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
