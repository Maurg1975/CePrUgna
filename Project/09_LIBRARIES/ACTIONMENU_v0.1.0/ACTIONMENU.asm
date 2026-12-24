cepl_actionmenu_fn_close:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_actionmenu_data_owned
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_8
    JMP cepl_actionmenu_if_end_7
cepl_actionmenu_eq_true_8:
    FORM CLOSE
    MOV [A3+4],R0
cepl_actionmenu_if_end_7:
    MOV R0,#0
    LEA A1,cepl_actionmenu_data_owned
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_actionmenu_data_items
    MOV [A1],R0
    MOV R0,[A3+4]
cepl_actionmenu_fn_close_return_0:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_actionmenu_fn_copy_row:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    LEA A0,cepl_actionmenu_array_lines
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
cepl_actionmenu_while_begin_9:
    MOV R0,[A3+4]
    JZ R0,cepl_actionmenu_while_end_10
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#48
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_actionmenu_while_begin_9
cepl_actionmenu_while_end_10:
    LEA A0,cepl_actionmenu_array_temp
    MOV A1,A3
    ADD A1,#8
    MOV A1,[A1]
    MOV R3,#256
    JZ R3,cepl_actionmenu_text_copy_trunc_14
cepl_actionmenu_text_copy_11:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_actionmenu_text_copy_last_12
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_actionmenu_text_copy_fit_13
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
    JMP cepl_actionmenu_text_copy_11
cepl_actionmenu_text_copy_last_12:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_actionmenu_text_copy_fit_13
    JMP cepl_actionmenu_text_copy_trunc_14
cepl_actionmenu_text_copy_fit_13:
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
    JMP cepl_actionmenu_text_copy_done_15
cepl_actionmenu_text_copy_trunc_14:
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
cepl_actionmenu_text_copy_done_15:
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_if_end_16
    JMP cepl_actionmenu_fn_copy_row_return_1
cepl_actionmenu_if_end_16:
    LEA A0,cepl_actionmenu_array_temp
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
cepl_actionmenu_while_begin_17:
    MOV R0,[A3+20]
    JZ R0,cepl_actionmenu_while_end_18
    MOV R0,[A3+16]
    MOV R1,#47
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_20
    JMP cepl_actionmenu_if_end_19
cepl_actionmenu_eq_true_20:
    MOV R0,#4
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
    JMP cepl_actionmenu_fn_copy_row_return_1
cepl_actionmenu_if_end_19:
    MOV A1,A3
    ADD A1,#12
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
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_actionmenu_array_temp
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    JMP cepl_actionmenu_while_begin_17
cepl_actionmenu_while_end_18:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,#0
    MOV [A0],R0
cepl_actionmenu_fn_copy_row_return_1:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_actionmenu_fn_open_ui:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    LEA A0,cepl_actionmenu_data_owned
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_if_end_21
    MOV R0,#2
    JMP cepl_actionmenu_fn_open_ui_return_2
cepl_actionmenu_if_end_21:
    MOV R0,#0
    LEA A1,cepl_actionmenu_data_items
    MOV [A1],R0
    MOV R0,[A3+12]
    LEA A1,cepl_actionmenu_data_direct
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_actionmenu_data_invalid
    MOV [A1],R0
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    FORM BEGIN_UI R0 R1
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_23
    JMP cepl_actionmenu_if_end_22
cepl_actionmenu_eq_zero_true_23:
    MOV R0,#1
    LEA A1,cepl_actionmenu_data_owned
    MOV [A1],R0
    MOV R0,#0
    LEA A0,cepl_actionmenu_str_0
    CALL A2,cepl_actionmenu_fn_copy_row
cepl_actionmenu_if_end_22:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
cepl_actionmenu_fn_open_ui_return_2:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_actionmenu_fn_item:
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
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_if_end_24
    JMP cepl_actionmenu_fn_item_return_3
cepl_actionmenu_if_end_24:
    LEA A0,cepl_actionmenu_data_items
    MOV R0,[A0]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_26
    JMP cepl_actionmenu_if_end_25
cepl_actionmenu_eq_true_26:
    MOV R0,#4
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
    JMP cepl_actionmenu_fn_item_return_3
cepl_actionmenu_if_end_25:
    MOV R1,[A3+4]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_actionmenu_addr_u16_low_27
    ADD A0,R1
    JMP cepl_actionmenu_addr_u16_done_28
cepl_actionmenu_addr_u16_low_27:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_actionmenu_addr_u16_done_28:
    MOV [A1],A0
    LEA A0,cepl_actionmenu_array_ids
    LEA A1,cepl_actionmenu_data_items
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#16
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_actionmenu_data_items
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_actionmenu_data_items
    MOV R0,[A0]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_actionmenu_fn_copy_row
cepl_actionmenu_fn_item_return_3:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_actionmenu_fn_start:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_30
    JMP cepl_actionmenu_if_end_29
cepl_actionmenu_eq_zero_true_30:
    MOV R0,[A3+4]
    LEA A1,cepl_actionmenu_data_items
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_actionmenu_if_end_31
    LEA A0,cepl_actionmenu_array_ids
    MOV R1,[A3+4]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#8
    MOV [A0],A1
cepl_actionmenu_if_end_31:
    LEA A0,cepl_actionmenu_data_items
    MOV R0,[A0]
    LISTVIEW INIT R0
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
cepl_actionmenu_if_end_29:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_33
    JMP cepl_actionmenu_if_end_32
cepl_actionmenu_eq_zero_true_33:
    MOV R0,#48
    MOV R1,#44
    MOV R2,#0
    LEA A0,cepl_actionmenu_array_lines
    LISTVIEW COLUMN A0 R0 R1 R2
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
cepl_actionmenu_if_end_32:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_35
    JMP cepl_actionmenu_if_end_34
cepl_actionmenu_eq_zero_true_35:
    ADD A3,#-16
    LEA A0,cepl_actionmenu_array_ids
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_actionmenu_data_items
    MOV R3,[A0]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],R3
    MOV R3,#0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],R3
    MOV A1,A3
    ADD A1,#24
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
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
cepl_actionmenu_if_end_34:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_37
    JMP cepl_actionmenu_if_end_36
cepl_actionmenu_eq_zero_true_37:
    MOV R0,#1
    MOV R1,#4
    MOV R2,#2
    FORM LIST R0 R1 R2
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
cepl_actionmenu_if_end_36:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_39
    JMP cepl_actionmenu_if_end_38
cepl_actionmenu_eq_zero_true_39:
    MOV R0,#2
    MOV R1,#0
    MOV R2,#2
    MOV R3,#46
    FORM LABEL R0 R1 R2 R3
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
cepl_actionmenu_if_end_38:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_41
    JMP cepl_actionmenu_if_end_40
cepl_actionmenu_eq_zero_true_41:
    MOV R0,#2
    LEA A0,cepl_actionmenu_str_1
    FORM CAPTION R0 A0
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
cepl_actionmenu_if_end_40:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_43
    JMP cepl_actionmenu_if_end_42
cepl_actionmenu_eq_zero_true_43:
    MOV R0,#1
    FORM START R0
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
cepl_actionmenu_if_end_42:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_eq_zero_true_45
    JMP cepl_actionmenu_if_end_44
cepl_actionmenu_eq_zero_true_45:
    FORM PAINT
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
cepl_actionmenu_if_end_44:
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
cepl_actionmenu_fn_start_return_4:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_actionmenu_fn_row_index:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LISTVIEW INDEX
    MOV [A3+4],R0
    MOV R0,[A3+4]
cepl_actionmenu_fn_row_index_return_5:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_actionmenu_fn_step:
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
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+28],R0
    INPUT KIND
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_48
    JMP cepl_actionmenu_if_else_46
cepl_actionmenu_eq_true_48:
    INPUT TEXTLEN
    MOV [A3+16],R0
    MOV R0,#255
    LEA A0,cepl_actionmenu_array_temp
    INPUT TEXTCOPY A0 R0
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_if_end_49
    MOV R0,#257
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_49:
    MOV R0,[A3+16]
    JZ R0,cepl_actionmenu_eq_zero_true_51
    JMP cepl_actionmenu_if_end_50
cepl_actionmenu_eq_zero_true_51:
    MOV R0,#0
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_50:
    MOV R0,#2
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_actionmenu_if_end_52
    MOV R0,#1
    LEA A1,cepl_actionmenu_data_invalid
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_52:
    MOV R0,[A3+16]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_54
    JMP cepl_actionmenu_if_end_53
cepl_actionmenu_eq_true_54:
    LEA A0,cepl_actionmenu_array_temp
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_actionmenu_if_end_55
    MOV R0,#1
    LEA A1,cepl_actionmenu_data_invalid
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_55:
    MOV R0,#9
    MOV [A3+12],R0
cepl_actionmenu_if_end_53:
    LEA A0,cepl_actionmenu_array_temp
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_58
    JMP cepl_actionmenu_if_else_56
cepl_actionmenu_eq_true_58:
    MOV R0,#9
    MOV [A3+12],R0
    JMP cepl_actionmenu_if_end_57
cepl_actionmenu_if_else_56:
    MOV R0,[A3+20]
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#97
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_actionmenu_if_end_59
    MOV R0,#122
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_actionmenu_if_end_60
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-32
    MOV [A0],R0
cepl_actionmenu_if_end_60:
cepl_actionmenu_if_end_59:
    MOV R0,[A3+8]
    MOV R1,#81
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_62
    JMP cepl_actionmenu_if_end_61
cepl_actionmenu_eq_true_62:
    LEA A0,cepl_actionmenu_data_direct
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_64
    JMP cepl_actionmenu_if_end_63
cepl_actionmenu_eq_true_64:
    MOV R0,#256
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_63:
cepl_actionmenu_if_end_61:
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_actionmenu_addr_u16_low_65
    ADD A0,R1
    JMP cepl_actionmenu_addr_u16_done_66
cepl_actionmenu_addr_u16_low_65:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_actionmenu_addr_u16_done_66:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    LISTVIEW SELECT_ID A0
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_if_end_67
    MOV R0,#1
    LEA A1,cepl_actionmenu_data_invalid
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_67:
    MOV R0,#0
    LEA A1,cepl_actionmenu_data_invalid
    MOV [A1],R0
    LEA A0,cepl_actionmenu_data_direct
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_69
    JMP cepl_actionmenu_if_end_68
cepl_actionmenu_eq_true_69:
    MOV R0,#9
    MOV [A3+12],R0
cepl_actionmenu_if_end_68:
cepl_actionmenu_if_end_57:
    JMP cepl_actionmenu_if_end_47
cepl_actionmenu_if_else_46:
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_actionmenu_if_end_70
    MOV R0,#0
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_70:
    INPUT KEY
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#59
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_72
    JMP cepl_actionmenu_if_end_71
cepl_actionmenu_eq_true_72:
    LEA A0,cepl_actionmenu_data_direct
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_74
    JMP cepl_actionmenu_if_end_73
cepl_actionmenu_eq_true_74:
    MOV R0,#258
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_73:
    MOV R0,#0
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_71:
    FORM STEP
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_if_end_75
    MOV R0,#257
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_75:
    FORM ACTION
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_77
    JMP cepl_actionmenu_if_end_76
cepl_actionmenu_eq_true_77:
    MOV R0,#256
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_76:
    MOV R0,[A3+12]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_79
    JMP cepl_actionmenu_if_end_78
cepl_actionmenu_eq_true_79:
    MOV R0,#0
    LEA A1,cepl_actionmenu_data_invalid
    MOV [A1],R0
cepl_actionmenu_if_end_78:
cepl_actionmenu_if_end_47:
    MOV R0,[A3+12]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_actionmenu_eq_true_81
    JMP cepl_actionmenu_if_end_80
cepl_actionmenu_eq_true_81:
    LEA A0,cepl_actionmenu_data_invalid
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_if_end_82
    MOV R0,#0
    LEA A1,cepl_actionmenu_data_invalid
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_82:
    LISTVIEW INDEX
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+28],R0
    LEA A0,cepl_actionmenu_array_ids
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
cepl_actionmenu_while_begin_83:
    MOV R0,[A3+8]
    JZ R0,cepl_actionmenu_while_end_84
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#4
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_actionmenu_while_begin_83
cepl_actionmenu_while_end_84:
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV [A3+28],R0
    MOV R0,[A3+28]
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_80:
    FORM PAINT
    LEA A1,cepl_actionmenu_data_err
    MOV [A1],R0
    LEA A0,cepl_actionmenu_data_err
    MOV R0,[A0]
    JZ R0,cepl_actionmenu_if_end_85
    MOV R0,#257
    JMP cepl_actionmenu_fn_step_return_6
cepl_actionmenu_if_end_85:
    MOV R0,#0
cepl_actionmenu_fn_step_return_6:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
; ---- language string literals ----
cepl_actionmenu_str_0: .byte 0x41,0x63,0x74,0x69,0x6F,0x6E,0x73,0x00
cepl_actionmenu_str_1: .byte 0x55,0x70,0x2F,0x44,0x6F,0x77,0x6E,0x20,0x20,0x4D,0x6F,0x76,0x65,0x20,0x20,0x20,0x20,0x45,0x6E,0x74,0x65,0x72,0x20,0x20,0x43,0x68,0x6F,0x6F,0x73,0x65,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x20,0x45,0x78,0x69,0x74,0x00
; ---- language scalar data ----
cepl_actionmenu_data_items: .word 0
cepl_actionmenu_data_owned: .word 0
cepl_actionmenu_data_err: .word 0
cepl_actionmenu_data_direct: .word 0
cepl_actionmenu_data_invalid: .word 0
; ---- language arrays ----
cepl_actionmenu_array_lines: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_actionmenu_array_ids: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_actionmenu_array_temp: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
