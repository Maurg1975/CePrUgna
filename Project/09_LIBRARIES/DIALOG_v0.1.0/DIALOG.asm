cepl_dialog_fn_close:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_dialog_data_phase
    MOV R0,[A0]
    JZ R0,cepl_dialog_if_end_14
    FORM CLOSE
    MOV [A3+4],R0
cepl_dialog_if_end_14:
    MOV R0,#0
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_dialog_data_answer
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_dialog_data_count
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_dialog_data_used
    MOV [A1],R0
    MOV R0,[A3+4]
cepl_dialog_fn_close_return_0:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_dialog_fn_fail:
    ADD A3,#-4
    MOV [A3],R0
    MOV R0,#4
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_dialog_data_answer
    MOV [A1],R0
    MOV R0,[A3]
cepl_dialog_fn_fail_return_1:
    ADD A3,#4
    RET A2
cepl_dialog_fn_label:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_dialog_data_y
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,[A3+8]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,[A3+4]
    MOV R1,[A3+20]
    LEA A0,cepl_dialog_data_x
    MOV R2,[A0]
    MOV R3,#60
    FORM LABEL R0 R1 R2 R3
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_dialog_eq_zero_true_16
    JMP cepl_dialog_if_end_15
cepl_dialog_eq_zero_true_16:
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    FORM CAPTION R0 A0
    MOV [A3+16],R0
cepl_dialog_if_end_15:
    MOV R0,[A3+16]
cepl_dialog_fn_label_return_2:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_dialog_fn_check:
    ADD A3,#-32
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
    MOV R0,#0
    MOV [A3+28],R0
    LEA A0,cepl_dialog_array_work
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#256
    JZ R3,cepl_dialog_text_copy_trunc_20
cepl_dialog_text_copy_17:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_dialog_text_copy_last_18
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_dialog_text_copy_fit_19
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
    JMP cepl_dialog_text_copy_17
cepl_dialog_text_copy_last_18:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_dialog_text_copy_fit_19
    JMP cepl_dialog_text_copy_trunc_20
cepl_dialog_text_copy_fit_19:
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
    JMP cepl_dialog_text_copy_done_21
cepl_dialog_text_copy_trunc_20:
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
cepl_dialog_text_copy_done_21:
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_dialog_if_end_22
    MOV R0,#6
    JMP cepl_dialog_fn_check_return_3
cepl_dialog_if_end_22:
    LEA A0,cepl_dialog_array_work
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
cepl_dialog_while_begin_23:
    MOV R0,[A3+24]
    JZ R0,cepl_dialog_while_end_24
    MOV R0,[A3+24]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_25
    MOV R0,#1
    MOV [A3+28],R0
cepl_dialog_if_end_25:
    MOV R0,[A3+24]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_dialog_if_else_26
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_dialog_if_end_27
cepl_dialog_if_else_26:
    MOV R0,[A3+24]
    MOV R1,#192
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_dialog_if_end_28
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_dialog_if_end_28:
cepl_dialog_if_end_27:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_dialog_array_work
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    JMP cepl_dialog_while_begin_23
cepl_dialog_while_end_24:
    MOV R0,[A3+28]
    JZ R0,cepl_dialog_eq_zero_true_30
    JMP cepl_dialog_if_end_29
cepl_dialog_eq_zero_true_30:
    MOV R0,#6
    JMP cepl_dialog_fn_check_return_3
cepl_dialog_if_end_29:
    MOV R0,[A3+16]
    LEA A1,cepl_dialog_data_measured
    MOV [A1],R0
    MOV R0,[A3+8]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_dialog_if_end_31
    MOV R0,#5
    JMP cepl_dialog_fn_check_return_3
cepl_dialog_if_end_31:
    MOV R0,#0
cepl_dialog_fn_check_return_3:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_dialog_fn_open_ui:
    ADD A3,#-32
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV A2,A3
    ADD A2,#16
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    LEA A0,cepl_dialog_data_phase
    MOV R0,[A0]
    JZ R0,cepl_dialog_if_end_32
    MOV R0,#2
    JMP cepl_dialog_fn_open_ui_return_4
cepl_dialog_if_end_32:
    MOV R0,[A3+12]
    JZ R0,cepl_dialog_eq_zero_true_34
    JMP cepl_dialog_if_end_33
cepl_dialog_eq_zero_true_34:
    MOV R0,#3
    JMP cepl_dialog_fn_open_ui_return_4
cepl_dialog_if_end_33:
    MOV R0,#5
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_dialog_if_end_35
    MOV R0,#3
    JMP cepl_dialog_fn_open_ui_return_4
cepl_dialog_if_end_35:
    MOV R0,[A3+4]
    MOV R1,#64
    LT R0,R1
    JZ R0,cepl_dialog_if_end_36
    MOV R0,#5
    JMP cepl_dialog_fn_open_ui_return_4
cepl_dialog_if_end_36:
    MOV R0,[A3+8]
    MOV R1,#16
    LT R0,R1
    JZ R0,cepl_dialog_if_end_37
    MOV R0,#5
    JMP cepl_dialog_fn_open_ui_return_4
cepl_dialog_if_end_37:
    MOV R0,#60
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_check
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_dialog_if_end_38
    MOV R0,[A3+20]
    JMP cepl_dialog_fn_open_ui_return_4
cepl_dialog_if_end_38:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    FORM BEGIN_UI R0 R1
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_dialog_if_end_39
    MOV R0,[A3+20]
    JMP cepl_dialog_fn_open_ui_return_4
cepl_dialog_if_end_39:
    MOV R0,#1
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,[A3+12]
    LEA A1,cepl_dialog_data_mode
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_dialog_data_answer
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_dialog_data_count
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_dialog_data_used
    MOV [A1],R0
    MOV R0,[A3+4]
    LEA A1,cepl_dialog_data_x
    MOV [A1],R0
    LEA A0,cepl_dialog_data_x
    MOV R0,[A0]
    ADD R0,#-60
    MOV [A0],R0
    LEA A0,cepl_dialog_data_x
    MOV R0,[A0]
    SHR R0
    MOV [A0],R0
    MOV R0,[A3+8]
    LEA A1,cepl_dialog_data_y
    MOV [A1],R0
    LEA A0,cepl_dialog_data_y
    MOV R0,[A0]
    ADD R0,#-13
    MOV [A0],R0
    LEA A0,cepl_dialog_data_y
    MOV R0,[A0]
    SHR R0
    MOV [A0],R0
    LEA A0,cepl_dialog_str_0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,[A3+12]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_41
    JMP cepl_dialog_if_end_40
cepl_dialog_eq_true_41:
    LEA A0,cepl_dialog_str_1
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
cepl_dialog_if_end_40:
    MOV R0,[A3+12]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_43
    JMP cepl_dialog_if_end_42
cepl_dialog_eq_true_43:
    LEA A0,cepl_dialog_str_2
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
cepl_dialog_if_end_42:
    MOV R0,[A3+12]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_45
    JMP cepl_dialog_if_end_44
cepl_dialog_eq_true_45:
    LEA A0,cepl_dialog_str_3
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
cepl_dialog_if_end_44:
    MOV R0,[A3+12]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_47
    JMP cepl_dialog_if_end_46
cepl_dialog_eq_true_47:
    LEA A0,cepl_dialog_str_4
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
cepl_dialog_if_end_46:
    MOV R0,#1
    MOV R1,#0
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_label
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_dialog_eq_zero_true_49
    JMP cepl_dialog_if_end_48
cepl_dialog_eq_zero_true_49:
    MOV R0,#2
    MOV R1,#1
    LEA A0,cepl_dialog_str_5
    CALL A2,cepl_dialog_fn_label
    MOV [A3+20],R0
cepl_dialog_if_end_48:
    MOV R0,[A3+20]
    JZ R0,cepl_dialog_eq_zero_true_51
    JMP cepl_dialog_if_end_50
cepl_dialog_eq_zero_true_51:
    MOV R0,#3
    MOV R1,#3
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_label
    MOV [A3+20],R0
cepl_dialog_if_end_50:
    MOV R0,[A3+20]
    JZ R0,cepl_dialog_eq_zero_true_53
    JMP cepl_dialog_if_end_52
cepl_dialog_eq_zero_true_53:
    MOV R0,#8
    MOV R1,#9
    LEA A0,cepl_dialog_str_5
    CALL A2,cepl_dialog_fn_label
    MOV [A3+20],R0
cepl_dialog_if_end_52:
    MOV R0,[A3+20]
    JZ R0,cepl_dialog_if_end_54
    CALL A2,cepl_dialog_fn_close
    MOV [A3+24],R0
cepl_dialog_if_end_54:
    MOV R0,[A3+20]
cepl_dialog_fn_open_ui_return_4:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_dialog_fn_after:
    ADD A3,#-8
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_dialog_array_work
    MOV R1,[A3]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+4],R0
cepl_dialog_while_begin_55:
    MOV R0,[A3+4]
    MOV R1,#128
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_dialog_while_end_56
    MOV R0,[A3+4]
    MOV R1,#192
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_dialog_if_end_57
    MOV R0,[A3]
    JMP cepl_dialog_fn_after_return_5
cepl_dialog_if_end_57:
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_dialog_array_work
    MOV R1,[A3]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+4],R0
    JMP cepl_dialog_while_begin_55
cepl_dialog_while_end_56:
    MOV R0,[A3]
cepl_dialog_fn_after_return_5:
    ADD A3,#8
    RET A2
cepl_dialog_fn_append:
    ADD A3,#-56
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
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
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#0
    MOV [A3+40],R0
    MOV R0,#0
    MOV [A3+44],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#48
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#52
    MOV [A1],A0
    MOV R0,#255
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_check
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_58
    MOV R0,[A3+8]
    JMP cepl_dialog_fn_append_return_6
cepl_dialog_if_end_58:
    LEA A0,cepl_dialog_array_work
    MOV R0,#0
    MOV R3,#128
cepl_dialog_text_len_pair_61:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_dialog_text_len_done_60
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_dialog_text_len_done_60
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_dialog_text_len_59
    JMP cepl_dialog_text_len_pair_61
cepl_dialog_text_len_59:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_dialog_text_len_done_60
    ADD R0,#1
    ADD A0,#1
    JMP cepl_dialog_text_len_59
cepl_dialog_text_len_done_60:
    MOV [A3+12],R0
cepl_dialog_while_begin_62:
    MOV R0,[A3+16]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_dialog_while_end_63
    LEA A0,cepl_dialog_array_work
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
cepl_dialog_while_begin_64:
    MOV R0,[A3+20]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_66
    JMP cepl_dialog_while_end_65
cepl_dialog_eq_true_66:
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_dialog_array_work
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    JMP cepl_dialog_while_begin_64
cepl_dialog_while_end_65:
    MOV R0,[A3+16]
    MOV R1,[A3+12]
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_68
    JMP cepl_dialog_if_end_67
cepl_dialog_eq_true_68:
    MOV R0,#0
    JMP cepl_dialog_fn_append_return_6
cepl_dialog_if_end_67:
    LEA A0,cepl_dialog_data_count
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_70
    JMP cepl_dialog_if_end_69
cepl_dialog_eq_true_70:
    MOV R0,#4
    JMP cepl_dialog_fn_append_return_6
cepl_dialog_if_end_69:
    LEA A0,cepl_dialog_data_count
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    LEA A0,cepl_dialog_data_count
    MOV R0,[A0]
    MOV [A3+44],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,#5
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+44]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_label
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_71
    MOV R0,[A3+8]
    JMP cepl_dialog_fn_append_return_6
cepl_dialog_if_end_71:
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,[A3+16]
    MOV [A3+32],R0
    MOV R0,[A3+12]
    MOV [A3+28],R0
cepl_dialog_while_begin_72:
    MOV R0,[A3+16]
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_dialog_while_end_73
    LEA A0,cepl_dialog_array_work
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_75
    JMP cepl_dialog_if_end_74
cepl_dialog_eq_true_75:
    MOV R0,[A3+16]
    MOV [A3+36],R0
cepl_dialog_if_end_74:
    MOV R0,[A3+24]
    MOV R1,#60
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_78
    JMP cepl_dialog_if_else_76
cepl_dialog_eq_true_78:
    MOV R0,[A3+36]
    JZ R0,cepl_dialog_if_end_79
    MOV R0,[A3+36]
    MOV [A3+16],R0
cepl_dialog_if_end_79:
    MOV R0,#0
    MOV [A3+28],R0
    JMP cepl_dialog_if_end_77
cepl_dialog_if_else_76:
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+16]
    CALL A2,cepl_dialog_fn_after
    MOV [A3+16],R0
cepl_dialog_if_end_77:
    JMP cepl_dialog_while_begin_72
cepl_dialog_while_end_73:
    LEA A0,cepl_dialog_array_lines
    MOV A1,A3
    ADD A1,#48
    MOV [A1],A0
    LEA A0,cepl_dialog_data_used
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_dialog_addr_u16_low_80
    ADD A0,R1
    JMP cepl_dialog_addr_u16_done_81
cepl_dialog_addr_u16_low_80:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_dialog_addr_u16_done_81:
    MOV [A1],A0
cepl_dialog_while_begin_82:
    MOV R0,[A3+32]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_dialog_while_end_83
    LEA A0,cepl_dialog_data_used
    MOV R0,[A0]
    MOV R1,#511
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_dialog_if_end_84
    MOV R0,#4
    JMP cepl_dialog_fn_append_return_6
cepl_dialog_if_end_84:
    LEA A0,cepl_dialog_array_work
    MOV R1,[A3+32]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    LEA A0,cepl_dialog_array_lines
    LEA A1,cepl_dialog_data_used
    MOV R1,[A1]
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
    LEA A0,cepl_dialog_data_used
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_dialog_while_begin_82
cepl_dialog_while_end_83:
    LEA A0,cepl_dialog_array_lines
    LEA A1,cepl_dialog_data_used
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
    LEA A0,cepl_dialog_data_used
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#48
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#52
    MOV [A1],A0
    MOV R0,[A3+40]
    MOV A1,A3
    ADD A1,#52
    MOV A0,[A1]
    FORM CAPTION R0 A0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_85
    MOV R0,[A3+8]
    JMP cepl_dialog_fn_append_return_6
cepl_dialog_if_end_85:
    LEA A0,cepl_dialog_data_count
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_dialog_while_begin_62
cepl_dialog_while_end_63:
    MOV R0,#0
cepl_dialog_fn_append_return_6:
    MOV A2,[A3]
    ADD A3,#56
    RET A2
cepl_dialog_fn_add_text:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_dialog_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_86
    MOV R0,#1
    JMP cepl_dialog_fn_add_text_return_7
cepl_dialog_if_end_86:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_append
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_87
    MOV R0,#4
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
cepl_dialog_if_end_87:
    MOV R0,[A3+8]
cepl_dialog_fn_add_text_return_7:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_dialog_fn_button:
    ADD A3,#-32
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV A2,A3
    ADD A2,#16
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    LEA A0,cepl_dialog_data_y
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#10
    MOV [A0],R0
    LEA A0,cepl_dialog_data_x
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    MOV R1,[A3+8]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,[A3+4]
    MOV R1,[A3+24]
    MOV R2,[A3+28]
    MOV R3,[A3+12]
    FORM BUTTON R0 R1 R2 R3
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_dialog_eq_zero_true_89
    JMP cepl_dialog_if_end_88
cepl_dialog_eq_zero_true_89:
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    FORM CAPTION R0 A0
    MOV [A3+20],R0
cepl_dialog_if_end_88:
    MOV R0,[A3+20]
cepl_dialog_fn_button_return_8:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_dialog_fn_configure:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#10
    LEA A1,cepl_dialog_data_first
    MOV [A1],R0
    MOV R0,#10
    LEA A1,cepl_dialog_data_last
    MOV [A1],R0
    LEA A0,cepl_dialog_data_count
    MOV R0,[A0]
    JZ R0,cepl_dialog_eq_zero_true_91
    JMP cepl_dialog_if_end_90
cepl_dialog_eq_zero_true_91:
    MOV R0,#3
    JMP cepl_dialog_fn_configure_return_9
cepl_dialog_if_end_90:
    LEA A0,cepl_dialog_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_92
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    LEA A1,cepl_dialog_str_6
cepl_dialog_text_cmp_93:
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
    JZ R2,cepl_dialog_text_cmp_same_94
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_dialog_text_cmp_greater_96
cepl_dialog_text_cmp_less_95:
    MOV R0,#1
    JMP cepl_dialog_text_cmp_done_97
cepl_dialog_text_cmp_greater_96:
    MOV R0,#2
    JMP cepl_dialog_text_cmp_done_97
cepl_dialog_text_cmp_same_94:
    JZ R0,cepl_dialog_text_cmp_done_97
    ADD A0,#1
    ADD A1,#1
    JMP cepl_dialog_text_cmp_93
cepl_dialog_text_cmp_done_97:
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_98
    MOV R0,#3
    JMP cepl_dialog_fn_configure_return_9
cepl_dialog_if_end_98:
cepl_dialog_if_end_92:
    LEA A0,cepl_dialog_data_mode
    MOV R0,[A0]
    MOV R1,#4
    LT R0,R1
    JZ R0,cepl_dialog_if_else_99
    MOV R0,#10
    MOV R1,#0
    MOV R2,#6
    LEA A0,cepl_dialog_str_7
    CALL A2,cepl_dialog_fn_button
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_eq_zero_true_102
    JMP cepl_dialog_if_end_101
cepl_dialog_eq_zero_true_102:
    MOV R0,#9
    MOV R1,#12
    LEA A0,cepl_dialog_str_8
    CALL A2,cepl_dialog_fn_label
    MOV [A3+8],R0
cepl_dialog_if_end_101:
    JMP cepl_dialog_if_end_100
cepl_dialog_if_else_99:
    MOV R0,#10
    MOV R1,#0
    MOV R2,#10
    LEA A0,cepl_dialog_str_9
    CALL A2,cepl_dialog_fn_button
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_103
    MOV R0,[A3+8]
    JMP cepl_dialog_fn_configure_return_9
cepl_dialog_if_end_103:
    LEA A0,cepl_dialog_data_mode
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_106
    JMP cepl_dialog_if_else_104
cepl_dialog_eq_true_106:
    MOV R0,#16
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_check
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_107
    MOV R0,[A3+8]
    JMP cepl_dialog_fn_configure_return_9
cepl_dialog_if_end_107:
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    LEA A1,cepl_dialog_str_9
cepl_dialog_text_cmp_108:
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
    JZ R2,cepl_dialog_text_cmp_same_109
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_dialog_text_cmp_greater_111
cepl_dialog_text_cmp_less_110:
    MOV R0,#1
    JMP cepl_dialog_text_cmp_done_112
cepl_dialog_text_cmp_greater_111:
    MOV R0,#2
    JMP cepl_dialog_text_cmp_done_112
cepl_dialog_text_cmp_same_109:
    JZ R0,cepl_dialog_text_cmp_done_112
    ADD A0,#1
    ADD A1,#1
    JMP cepl_dialog_text_cmp_108
cepl_dialog_text_cmp_done_112:
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_eq_zero_true_114
    JMP cepl_dialog_if_end_113
cepl_dialog_eq_zero_true_114:
    MOV R0,#3
    JMP cepl_dialog_fn_configure_return_9
cepl_dialog_if_end_113:
    MOV R0,#11
    LEA A1,cepl_dialog_data_last
    MOV [A1],R0
    LEA A0,cepl_dialog_data_measured
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    MOV R0,#11
    MOV R1,#14
    LEA A0,cepl_dialog_data_measured
    MOV R2,[A0]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_button
    MOV [A3+8],R0
    JMP cepl_dialog_if_end_105
cepl_dialog_if_else_104:
    MOV R0,#12
    LEA A1,cepl_dialog_data_last
    MOV [A1],R0
    MOV R0,#11
    MOV R1,#14
    MOV R2,#11
    LEA A0,cepl_dialog_str_10
    CALL A2,cepl_dialog_fn_button
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_eq_zero_true_116
    JMP cepl_dialog_if_end_115
cepl_dialog_eq_zero_true_116:
    MOV R0,#12
    MOV R1,#29
    MOV R2,#8
    LEA A0,cepl_dialog_str_11
    CALL A2,cepl_dialog_fn_button
    MOV [A3+8],R0
cepl_dialog_if_end_115:
cepl_dialog_if_end_105:
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_eq_zero_true_118
    JMP cepl_dialog_if_end_117
cepl_dialog_eq_zero_true_118:
    MOV R0,#9
    MOV R1,#12
    LEA A0,cepl_dialog_str_12
    CALL A2,cepl_dialog_fn_label
    MOV [A3+8],R0
cepl_dialog_if_end_117:
cepl_dialog_if_end_100:
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_119
    MOV R0,[A3+8]
    JMP cepl_dialog_fn_configure_return_9
cepl_dialog_if_end_119:
    LEA A0,cepl_dialog_data_first
    MOV R0,[A0]
    LEA A1,cepl_dialog_data_active
    MOV [A1],R0
    LEA A0,cepl_dialog_data_first
    MOV R0,[A0]
    FORM START R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
cepl_dialog_fn_configure_return_9:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_dialog_fn_start:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_dialog_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_120
    MOV R0,#1
    JMP cepl_dialog_fn_start_return_10
cepl_dialog_if_end_120:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_dialog_fn_configure
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_121
    MOV R0,#4
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,[A3+8]
    JMP cepl_dialog_fn_start_return_10
cepl_dialog_if_end_121:
    MOV R0,#2
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,#0
cepl_dialog_fn_start_return_10:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_dialog_fn_step:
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
    LEA A0,cepl_dialog_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_122
    MOV R0,#1
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_122:
    FORM STEP
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_dialog_if_end_123
    MOV R0,#4
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,[A3+4]
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_123:
    FORM ACTION
    MOV [A3+8],R0
    FORM SOURCE
    MOV [A3+12],R0
    MOV R0,[A3+8]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_125
    JMP cepl_dialog_if_end_124
cepl_dialog_eq_true_125:
    MOV R0,[A3+12]
    LEA A1,cepl_dialog_data_active
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_124:
    MOV R0,[A3+8]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_127
    JMP cepl_dialog_if_end_126
cepl_dialog_eq_true_127:
    MOV R0,#2
    LEA A1,cepl_dialog_data_answer
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_126:
    MOV R0,[A3+8]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_129
    JMP cepl_dialog_if_end_128
cepl_dialog_eq_true_129:
    LEA A0,cepl_dialog_data_active
    MOV R0,[A0]
    MOV R1,[A3+12]
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_130
    MOV R0,#7
    CALL A2,cepl_dialog_fn_fail
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_130:
    MOV R0,#1
    LEA A1,cepl_dialog_data_answer
    MOV [A1],R0
    LEA A0,cepl_dialog_data_mode
    MOV R0,[A0]
    MOV R1,#4
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_dialog_if_end_131
    MOV R0,[A3+12]
    LEA A1,cepl_dialog_data_first
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_134
    JMP cepl_dialog_if_else_132
cepl_dialog_eq_true_134:
    MOV R0,#2
    LEA A1,cepl_dialog_data_answer
    MOV [A1],R0
    JMP cepl_dialog_if_end_133
cepl_dialog_if_else_132:
    MOV R0,[A3+12]
    LEA A1,cepl_dialog_data_last
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_135
    MOV R0,#3
    LEA A1,cepl_dialog_data_answer
    MOV [A1],R0
cepl_dialog_if_end_135:
cepl_dialog_if_end_133:
cepl_dialog_if_end_131:
    MOV R0,#3
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_128:
    MOV R0,[A3+8]
    JZ R0,cepl_dialog_if_end_136
    MOV R0,#0
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_136:
    INPUT KIND
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_137
    MOV R0,#0
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_137:
    INPUT KEY
    MOV [A3+16],R0
    LEA A0,cepl_dialog_data_active
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV R0,[A3+16]
    MOV R1,#79
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_139
    JMP cepl_dialog_if_end_138
cepl_dialog_eq_true_139:
    LEA A0,cepl_dialog_data_active
    MOV R0,[A0]
    LEA A1,cepl_dialog_data_last
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_dialog_if_end_140
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_dialog_if_end_140:
cepl_dialog_if_end_138:
    MOV R0,[A3+16]
    MOV R1,#80
    SUB R0,R1
    JZ R0,cepl_dialog_eq_true_142
    JMP cepl_dialog_if_end_141
cepl_dialog_eq_true_142:
    LEA A0,cepl_dialog_data_first
    MOV R0,[A0]
    LEA A1,cepl_dialog_data_active
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_dialog_if_end_143
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_dialog_if_end_143:
cepl_dialog_if_end_141:
    MOV R0,[A3+20]
    LEA A1,cepl_dialog_data_active
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_144
    MOV R0,[A3+20]
    FORM FOCUS R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_dialog_if_end_145
    MOV R0,#4
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
    MOV R0,[A3+4]
    JMP cepl_dialog_fn_step_return_11
cepl_dialog_if_end_145:
    MOV R0,[A3+20]
    LEA A1,cepl_dialog_data_active
    MOV [A1],R0
cepl_dialog_if_end_144:
    MOV R0,#0
cepl_dialog_fn_step_return_11:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_dialog_fn_paint:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_dialog_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_dialog_if_end_146
    MOV R0,#1
    JMP cepl_dialog_fn_paint_return_12
cepl_dialog_if_end_146:
    FORM PAINT
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_dialog_if_end_147
    MOV R0,#4
    LEA A1,cepl_dialog_data_phase
    MOV [A1],R0
cepl_dialog_if_end_147:
    MOV R0,[A3+4]
cepl_dialog_fn_paint_return_12:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_dialog_fn_result:
    LEA A0,cepl_dialog_data_answer
    MOV R0,[A0]
cepl_dialog_fn_result_return_13:
    RET A2
; ---- language string literals ----
cepl_dialog_str_0: .byte 0x5B,0x69,0x5D,0x20,0x20,0x49,0x4E,0x46,0x4F,0x52,0x4D,0x41,0x54,0x49,0x4F,0x4E,0x00
cepl_dialog_str_1: .byte 0x5B,0x21,0x5D,0x20,0x20,0x57,0x41,0x52,0x4E,0x49,0x4E,0x47,0x00
cepl_dialog_str_2: .byte 0x5B,0x78,0x5D,0x20,0x20,0x45,0x52,0x52,0x4F,0x52,0x00
cepl_dialog_str_3: .byte 0x5B,0x3F,0x5D,0x20,0x20,0x43,0x4F,0x4E,0x46,0x49,0x52,0x4D,0x00
cepl_dialog_str_4: .byte 0x5B,0x3F,0x5D,0x20,0x20,0x55,0x4E,0x53,0x41,0x56,0x45,0x44,0x20,0x43,0x48,0x41,0x4E,0x47,0x45,0x53,0x00
cepl_dialog_str_5: .byte 0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x00
cepl_dialog_str_6: .byte 0x00
cepl_dialog_str_7: .byte 0x4F,0x4B,0x00
cepl_dialog_str_8: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x4F,0x4B,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x43,0x6C,0x6F,0x73,0x65,0x00
cepl_dialog_str_9: .byte 0x43,0x61,0x6E,0x63,0x65,0x6C,0x00
cepl_dialog_str_10: .byte 0x44,0x69,0x73,0x63,0x61,0x72,0x64,0x00
cepl_dialog_str_11: .byte 0x53,0x61,0x76,0x65,0x00
cepl_dialog_str_12: .byte 0x54,0x61,0x62,0x20,0x6F,0x72,0x20,0x61,0x72,0x72,0x6F,0x77,0x73,0x20,0x20,0x43,0x68,0x6F,0x6F,0x73,0x65,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x53,0x65,0x6C,0x65,0x63,0x74,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x00
; ---- language scalar data ----
cepl_dialog_data_phase: .word 0
cepl_dialog_data_mode: .word 0
cepl_dialog_data_answer: .word 0
cepl_dialog_data_active: .word 0
cepl_dialog_data_first: .word 0
cepl_dialog_data_last: .word 0
cepl_dialog_data_x: .word 0
cepl_dialog_data_y: .word 0
cepl_dialog_data_count: .word 0
cepl_dialog_data_used: .word 0
cepl_dialog_data_measured: .word 0
; ---- language arrays ----
cepl_dialog_array_work: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_dialog_array_lines: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
