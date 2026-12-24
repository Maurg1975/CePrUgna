cepl_resourcesave_fn_init_numbers:
    MOV A0,#1
    LEA A1,cepl_resourcesave_data_place
    MOV [A1],A0
    MOV R0,#9
    LEA A1,cepl_resourcesave_data_numpos
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_decimal_places
    LEA A1,cepl_resourcesave_data_numpos
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_resourcesave_data_place
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
cepl_resourcesave_while_begin_37:
    LEA A0,cepl_resourcesave_data_numpos
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_while_end_38
    LEA A1,cepl_resourcesave_data_place
    MOV A0,[A1]
    LEA A1,cepl_resourcesave_data_number_arg
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_place
    ADD A3,#-4
    LEA A1,cepl_resourcesave_data_place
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
    LEA A0,cepl_resourcesave_data_place
    ADD A3,#-4
    LEA A1,cepl_resourcesave_data_place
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
    LEA A0,cepl_resourcesave_data_place
    ADD A3,#-4
    LEA A1,cepl_resourcesave_data_number_arg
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
    LEA A0,cepl_resourcesave_data_place
    ADD A3,#-4
    LEA A1,cepl_resourcesave_data_place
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
    LEA A0,cepl_resourcesave_data_numpos
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_resourcesave_array_decimal_places
    LEA A1,cepl_resourcesave_data_numpos
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_resourcesave_data_place
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    JMP cepl_resourcesave_while_begin_37
cepl_resourcesave_while_end_38:
cepl_resourcesave_fn_init_numbers_return_0:
    RET A2
cepl_resourcesave_fn_format_number:
    ADD A3,#-8
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_resourcesave_data_number
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_numpos
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_numberlen
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_show_digits
    MOV [A1],R0
cepl_resourcesave_while_begin_39:
    LEA A0,cepl_resourcesave_data_numpos
    MOV R0,[A0]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_resourcesave_while_end_40
    LEA A0,cepl_resourcesave_array_decimal_places
    LEA A1,cepl_resourcesave_data_numpos
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    LEA A0,cepl_resourcesave_data_place
    MOV [A0],A1
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_digit
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_resourcesave_data_digit_active
    MOV [A1],R0
cepl_resourcesave_while_begin_41:
    LEA A0,cepl_resourcesave_data_digit_active
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_43
    JMP cepl_resourcesave_while_end_42
cepl_resourcesave_eq_true_43:
    LEA A0,cepl_resourcesave_data_number
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_resourcesave_data_place
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourcesave_u32_lt_heq_46
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourcesave_u32_lt_done_47
cepl_resourcesave_u32_lt_heq_46:
    LEA A1,cepl_resourcesave_data_place
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_resourcesave_u32_lt_done_47:
    JZ R0,cepl_resourcesave_if_else_44
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_digit_active
    MOV [A1],R0
    JMP cepl_resourcesave_if_end_45
cepl_resourcesave_if_else_44:
    LEA A0,cepl_resourcesave_data_number
    ADD A3,#-4
    LEA A1,cepl_resourcesave_data_place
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
    LEA A0,cepl_resourcesave_data_digit
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourcesave_if_end_45:
    JMP cepl_resourcesave_while_begin_41
cepl_resourcesave_while_end_42:
    LEA A0,cepl_resourcesave_data_digit
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_48
    MOV R0,#1
    LEA A1,cepl_resourcesave_data_show_digits
    MOV [A1],R0
cepl_resourcesave_if_end_48:
    LEA A0,cepl_resourcesave_data_numpos
    MOV R0,[A0]
    MOV R1,#9
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_50
    JMP cepl_resourcesave_if_end_49
cepl_resourcesave_eq_true_50:
    MOV R0,#1
    LEA A1,cepl_resourcesave_data_show_digits
    MOV [A1],R0
cepl_resourcesave_if_end_49:
    LEA A0,cepl_resourcesave_data_show_digits
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_52
    JMP cepl_resourcesave_if_end_51
cepl_resourcesave_eq_true_52:
    LEA A0,cepl_resourcesave_data_digit
    MOV R0,[A0]
    ADD R0,#48
    MOV [A0],R0
    LEA A0,cepl_resourcesave_array_numbuf
    LEA A1,cepl_resourcesave_data_numberlen
    MOV R1,[A1]
    ADD A0,R1
    LEA A1,cepl_resourcesave_data_digit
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
    LEA A0,cepl_resourcesave_data_numberlen
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourcesave_if_end_51:
    LEA A0,cepl_resourcesave_data_numpos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourcesave_while_begin_39
cepl_resourcesave_while_end_40:
    LEA A0,cepl_resourcesave_array_numbuf
    LEA A1,cepl_resourcesave_data_numberlen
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
cepl_resourcesave_fn_format_number_return_1:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourcesave_fn_utfok:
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
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
cepl_resourcesave_while_begin_53:
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourcesave_while_end_54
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
    JZ R0,cepl_resourcesave_if_end_55
    MOV R0,#0
    JMP cepl_resourcesave_fn_utfok_return_2
cepl_resourcesave_if_end_55:
    MOV R0,[A3+16]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_57
    JMP cepl_resourcesave_if_end_56
cepl_resourcesave_eq_true_57:
    MOV R0,#0
    JMP cepl_resourcesave_fn_utfok_return_2
cepl_resourcesave_if_end_56:
    MOV R0,[A3+16]
    MOV R1,#128
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_58
    MOV R0,[A3+16]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_resourcesave_if_end_59
    MOV R0,#0
    JMP cepl_resourcesave_fn_utfok_return_2
cepl_resourcesave_if_end_59:
    MOV R0,#1
    MOV [A3+24],R0
    MOV R0,[A3+16]
    MOV R1,#224
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_60
    MOV R0,#2
    MOV [A3+24],R0
cepl_resourcesave_if_end_60:
    MOV R0,[A3+16]
    MOV R1,#240
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_61
    MOV R0,#3
    MOV [A3+24],R0
cepl_resourcesave_if_end_61:
    MOV R0,[A3+16]
    MOV R1,#245
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_62
    MOV R0,#0
    JMP cepl_resourcesave_fn_utfok_return_2
cepl_resourcesave_if_end_62:
    MOV R0,#128
    MOV [A3+28],R0
    MOV R0,#191
    MOV [A3+32],R0
    MOV R0,[A3+16]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_64
    JMP cepl_resourcesave_if_end_63
cepl_resourcesave_eq_true_64:
    MOV R0,#160
    MOV [A3+28],R0
cepl_resourcesave_if_end_63:
    MOV R0,[A3+16]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_66
    JMP cepl_resourcesave_if_end_65
cepl_resourcesave_eq_true_66:
    MOV R0,#159
    MOV [A3+32],R0
cepl_resourcesave_if_end_65:
    MOV R0,[A3+16]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_68
    JMP cepl_resourcesave_if_end_67
cepl_resourcesave_eq_true_68:
    MOV R0,#144
    MOV [A3+28],R0
cepl_resourcesave_if_end_67:
    MOV R0,[A3+16]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_70
    JMP cepl_resourcesave_if_end_69
cepl_resourcesave_eq_true_70:
    MOV R0,#143
    MOV [A3+32],R0
cepl_resourcesave_if_end_69:
cepl_resourcesave_while_begin_71:
    MOV R0,[A3+24]
    JZ R0,cepl_resourcesave_while_end_72
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_73
    MOV R0,#0
    JMP cepl_resourcesave_fn_utfok_return_2
cepl_resourcesave_if_end_73:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R0,[A3+20]
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_resourcesave_if_end_74
    MOV R0,#0
    JMP cepl_resourcesave_fn_utfok_return_2
cepl_resourcesave_if_end_74:
    MOV R0,[A3+32]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourcesave_if_end_75
    MOV R0,#0
    JMP cepl_resourcesave_fn_utfok_return_2
cepl_resourcesave_if_end_75:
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
    JMP cepl_resourcesave_while_begin_71
cepl_resourcesave_while_end_72:
cepl_resourcesave_if_end_58:
    JMP cepl_resourcesave_while_begin_53
cepl_resourcesave_while_end_54:
    MOV R0,#1
cepl_resourcesave_fn_utfok_return_2:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_resourcesave_fn_status:
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
cepl_resourcesave_fn_status_return_3:
    RET A2
cepl_resourcesave_fn_close_status:
    LEA A0,cepl_resourcesave_data_clean
    MOV R0,[A0]
cepl_resourcesave_fn_close_status_return_4:
    RET A2
cepl_resourcesave_fn_config:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_76
    MOV R0,#256
    JMP cepl_resourcesave_fn_config_return_5
cepl_resourcesave_if_end_76:
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_ready
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_resourcesave_data_parent
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_nrel
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_nmeta
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_clean
    MOV [A1],R0
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_description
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
    LEA A0,cepl_resourcesave_array_subjects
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
    LEA A0,cepl_resourcesave_array_filename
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
    LEA A0,cepl_resourcesave_array_mime
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#129
    JZ R3,cepl_resourcesave_text_copy_trunc_80
cepl_resourcesave_text_copy_77:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_78
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_79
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
    JMP cepl_resourcesave_text_copy_77
cepl_resourcesave_text_copy_last_78:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_79
    JMP cepl_resourcesave_text_copy_trunc_80
cepl_resourcesave_text_copy_fit_79:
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
    JMP cepl_resourcesave_text_copy_done_81
cepl_resourcesave_text_copy_trunc_80:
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
cepl_resourcesave_text_copy_done_81:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_82
    MOV R0,#257
    JMP cepl_resourcesave_fn_config_return_5
cepl_resourcesave_if_end_82:
    LEA A0,cepl_resourcesave_array_mime
    MOV R0,#0
    MOV R3,#64
cepl_resourcesave_text_len_pair_85:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_84
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_84
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_83
    JMP cepl_resourcesave_text_len_pair_85
cepl_resourcesave_text_len_83:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_84
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_83
cepl_resourcesave_text_len_done_84:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_87
    JMP cepl_resourcesave_if_end_86
cepl_resourcesave_eq_zero_true_87:
    MOV R0,#257
    JMP cepl_resourcesave_fn_config_return_5
cepl_resourcesave_if_end_86:
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_array_mime
    CALL A2,cepl_resourcesave_fn_utfok
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_88
    MOV R0,#257
    JMP cepl_resourcesave_fn_config_return_5
cepl_resourcesave_if_end_88:
    LEA A0,cepl_resourcesave_array_charset
    MOV A1,A3
    ADD A1,#8
    MOV A1,[A1]
    MOV R3,#129
    JZ R3,cepl_resourcesave_text_copy_trunc_92
cepl_resourcesave_text_copy_89:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_90
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_91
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
    JMP cepl_resourcesave_text_copy_89
cepl_resourcesave_text_copy_last_90:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_91
    JMP cepl_resourcesave_text_copy_trunc_92
cepl_resourcesave_text_copy_fit_91:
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
    JMP cepl_resourcesave_text_copy_done_93
cepl_resourcesave_text_copy_trunc_92:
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
cepl_resourcesave_text_copy_done_93:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_94
    MOV R0,#257
    JMP cepl_resourcesave_fn_config_return_5
cepl_resourcesave_if_end_94:
    LEA A0,cepl_resourcesave_array_charset
    MOV R0,#0
    MOV R3,#64
cepl_resourcesave_text_len_pair_97:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_96
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_96
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_95
    JMP cepl_resourcesave_text_len_pair_97
cepl_resourcesave_text_len_95:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_96
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_95
cepl_resourcesave_text_len_done_96:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_array_charset
    CALL A2,cepl_resourcesave_fn_utfok
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_98
    MOV R0,#257
    JMP cepl_resourcesave_fn_config_return_5
cepl_resourcesave_if_end_98:
    MOV R0,#1
    LEA A1,cepl_resourcesave_data_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    MOV R0,#0
cepl_resourcesave_fn_config_return_5:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourcesave_fn_suggest:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_99
    MOV R0,#256
    JMP cepl_resourcesave_fn_suggest_return_6
cepl_resourcesave_if_end_99:
    LEA A0,cepl_resourcesave_data_config_err
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_100
    MOV R0,#257
    JMP cepl_resourcesave_fn_suggest_return_6
cepl_resourcesave_if_end_100:
    LEA A0,cepl_resourcesave_data_ready
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_101
    MOV R0,#257
    JMP cepl_resourcesave_fn_suggest_return_6
cepl_resourcesave_if_end_101:
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_description
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#129
    JZ R3,cepl_resourcesave_text_copy_trunc_105
cepl_resourcesave_text_copy_102:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_103
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_104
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
    JMP cepl_resourcesave_text_copy_102
cepl_resourcesave_text_copy_last_103:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_104
    JMP cepl_resourcesave_text_copy_trunc_105
cepl_resourcesave_text_copy_fit_104:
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
    JMP cepl_resourcesave_text_copy_done_106
cepl_resourcesave_text_copy_trunc_105:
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
cepl_resourcesave_text_copy_done_106:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_107
    MOV R0,#257
    JMP cepl_resourcesave_fn_suggest_return_6
cepl_resourcesave_if_end_107:
    LEA A0,cepl_resourcesave_array_description
    MOV R0,#0
    MOV R3,#64
cepl_resourcesave_text_len_pair_110:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_109
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_109
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_108
    JMP cepl_resourcesave_text_len_pair_110
cepl_resourcesave_text_len_108:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_109
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_108
cepl_resourcesave_text_len_done_109:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_array_description
    CALL A2,cepl_resourcesave_fn_utfok
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_111
    MOV R0,#257
    JMP cepl_resourcesave_fn_suggest_return_6
cepl_resourcesave_if_end_111:
    LEA A0,cepl_resourcesave_array_subjects
    MOV A1,A3
    ADD A1,#8
    MOV A1,[A1]
    MOV R3,#249
    JZ R3,cepl_resourcesave_text_copy_trunc_115
cepl_resourcesave_text_copy_112:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_113
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_114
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
    JMP cepl_resourcesave_text_copy_112
cepl_resourcesave_text_copy_last_113:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_114
    JMP cepl_resourcesave_text_copy_trunc_115
cepl_resourcesave_text_copy_fit_114:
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
    JMP cepl_resourcesave_text_copy_done_116
cepl_resourcesave_text_copy_trunc_115:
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
cepl_resourcesave_text_copy_done_116:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_117
    MOV R0,#257
    JMP cepl_resourcesave_fn_suggest_return_6
cepl_resourcesave_if_end_117:
    LEA A0,cepl_resourcesave_array_subjects
    MOV R0,#0
    MOV R3,#124
cepl_resourcesave_text_len_pair_120:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_119
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_119
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_118
    JMP cepl_resourcesave_text_len_pair_120
cepl_resourcesave_text_len_118:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_119
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_118
cepl_resourcesave_text_len_done_119:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_array_subjects
    CALL A2,cepl_resourcesave_fn_utfok
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_121
    MOV R0,#257
    JMP cepl_resourcesave_fn_suggest_return_6
cepl_resourcesave_if_end_121:
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    MOV R0,#0
cepl_resourcesave_fn_suggest_return_6:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourcesave_fn_name:
    ADD A3,#-8
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_122
    MOV R0,#256
    JMP cepl_resourcesave_fn_name_return_7
cepl_resourcesave_if_end_122:
    LEA A0,cepl_resourcesave_data_config_err
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_123
    MOV R0,#257
    JMP cepl_resourcesave_fn_name_return_7
cepl_resourcesave_if_end_123:
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_filename
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#161
    JZ R3,cepl_resourcesave_text_copy_trunc_127
cepl_resourcesave_text_copy_124:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_125
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_126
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
    JMP cepl_resourcesave_text_copy_124
cepl_resourcesave_text_copy_last_125:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_126
    JMP cepl_resourcesave_text_copy_trunc_127
cepl_resourcesave_text_copy_fit_126:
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
    JMP cepl_resourcesave_text_copy_done_128
cepl_resourcesave_text_copy_trunc_127:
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
cepl_resourcesave_text_copy_done_128:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_129
    MOV R0,#257
    JMP cepl_resourcesave_fn_name_return_7
cepl_resourcesave_if_end_129:
    LEA A0,cepl_resourcesave_array_filename
    MOV R0,#0
    MOV R3,#80
cepl_resourcesave_text_len_pair_132:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_131
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_131
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_130
    JMP cepl_resourcesave_text_len_pair_132
cepl_resourcesave_text_len_130:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_131
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_130
cepl_resourcesave_text_len_done_131:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_array_filename
    CALL A2,cepl_resourcesave_fn_utfok
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_133
    MOV R0,#257
    JMP cepl_resourcesave_fn_name_return_7
cepl_resourcesave_if_end_133:
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    MOV R0,#0
cepl_resourcesave_fn_name_return_7:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourcesave_fn_slot:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
cepl_resourcesave_while_begin_134:
    MOV R0,[A3+8]
    JZ R0,cepl_resourcesave_while_end_135
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourcesave_addr_u16_low_136
    ADD A0,R1
    JMP cepl_resourcesave_addr_u16_done_137
cepl_resourcesave_addr_u16_low_136:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourcesave_addr_u16_done_137:
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JMP cepl_resourcesave_while_begin_134
cepl_resourcesave_while_end_135:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
cepl_resourcesave_fn_slot_return_8:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourcesave_fn_copyz:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV R0,#1
    MOV [A3+12],R0
cepl_resourcesave_while_begin_138:
    MOV R0,[A3+12]
    JZ R0,cepl_resourcesave_while_end_139
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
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
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    JMP cepl_resourcesave_while_begin_138
cepl_resourcesave_while_end_139:
cepl_resourcesave_fn_copyz_return_9:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourcesave_fn_relate:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_140
    MOV R0,#256
    JMP cepl_resourcesave_fn_relate_return_10
cepl_resourcesave_if_end_140:
    LEA A0,cepl_resourcesave_data_config_err
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_141
    MOV R0,#257
    JMP cepl_resourcesave_fn_relate_return_10
cepl_resourcesave_if_end_141:
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ready
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_142
    MOV R0,#257
    JMP cepl_resourcesave_fn_relate_return_10
cepl_resourcesave_if_end_142:
    LEA A0,cepl_resourcesave_data_nrel
    MOV R0,[A0]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_144
    JMP cepl_resourcesave_if_end_143
cepl_resourcesave_eq_true_144:
    MOV R0,#257
    JMP cepl_resourcesave_fn_relate_return_10
cepl_resourcesave_if_end_143:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_146
    MOV R0,#0
    JMP cepl_resourcesave_u32_eq_done_147
cepl_resourcesave_u32_eq_zero_146:
    MOV R0,#1
cepl_resourcesave_u32_eq_done_147:
    JZ R0,cepl_resourcesave_if_end_145
    MOV R0,#257
    JMP cepl_resourcesave_fn_relate_return_10
cepl_resourcesave_if_end_145:
    LEA A0,cepl_resourcesave_array_tmp
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#129
    JZ R3,cepl_resourcesave_text_copy_trunc_151
cepl_resourcesave_text_copy_148:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_149
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_150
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
    JMP cepl_resourcesave_text_copy_148
cepl_resourcesave_text_copy_last_149:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_150
    JMP cepl_resourcesave_text_copy_trunc_151
cepl_resourcesave_text_copy_fit_150:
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
    JMP cepl_resourcesave_text_copy_done_152
cepl_resourcesave_text_copy_trunc_151:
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
cepl_resourcesave_text_copy_done_152:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_153
    MOV R0,#257
    JMP cepl_resourcesave_fn_relate_return_10
cepl_resourcesave_if_end_153:
    LEA A0,cepl_resourcesave_array_tmp
    MOV R0,#0
    MOV R3,#64
cepl_resourcesave_text_len_pair_156:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_155
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_155
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_154
    JMP cepl_resourcesave_text_len_pair_156
cepl_resourcesave_text_len_154:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_155
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_154
cepl_resourcesave_text_len_done_155:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_158
    JMP cepl_resourcesave_if_end_157
cepl_resourcesave_eq_zero_true_158:
    MOV R0,#257
    JMP cepl_resourcesave_fn_relate_return_10
cepl_resourcesave_if_end_157:
    LEA A0,cepl_resourcesave_data_nrel
    MOV R0,[A0]
    MOV R1,#129
    LEA A0,cepl_resourcesave_array_types
    CALL A2,cepl_resourcesave_fn_slot
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_tmp
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_array_targets
    LEA A1,cepl_resourcesave_data_nrel
    MOV R1,[A1]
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
    LEA A0,cepl_resourcesave_data_nrel
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    MOV R0,#0
cepl_resourcesave_fn_relate_return_10:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourcesave_fn_meta:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_159
    MOV R0,#256
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_159:
    LEA A0,cepl_resourcesave_data_config_err
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_160
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_160:
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ready
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_161
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_161:
    LEA A0,cepl_resourcesave_data_nmeta
    MOV R0,[A0]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_163
    JMP cepl_resourcesave_if_end_162
cepl_resourcesave_eq_true_163:
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_162:
    LEA A0,cepl_resourcesave_array_kbuf
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#97
    JZ R3,cepl_resourcesave_text_copy_trunc_167
cepl_resourcesave_text_copy_164:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_165
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_166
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
    JMP cepl_resourcesave_text_copy_164
cepl_resourcesave_text_copy_last_165:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_166
    JMP cepl_resourcesave_text_copy_trunc_167
cepl_resourcesave_text_copy_fit_166:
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
    JMP cepl_resourcesave_text_copy_done_168
cepl_resourcesave_text_copy_trunc_167:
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
cepl_resourcesave_text_copy_done_168:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_169
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_169:
    LEA A0,cepl_resourcesave_array_kbuf
    MOV R0,#0
    MOV R3,#48
cepl_resourcesave_text_len_pair_172:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_171
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_171
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_170
    JMP cepl_resourcesave_text_len_pair_172
cepl_resourcesave_text_len_170:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_171
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_170
cepl_resourcesave_text_len_done_171:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_174
    JMP cepl_resourcesave_if_end_173
cepl_resourcesave_eq_zero_true_174:
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_173:
    LEA A0,cepl_resourcesave_array_kbuf
    LEA A1,cepl_resourcesave_str_0
cepl_resourcesave_text_cmp_175:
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
    JZ R2,cepl_resourcesave_text_cmp_same_176
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourcesave_text_cmp_greater_178
cepl_resourcesave_text_cmp_less_177:
    MOV R0,#1
    JMP cepl_resourcesave_text_cmp_done_179
cepl_resourcesave_text_cmp_greater_178:
    MOV R0,#2
    JMP cepl_resourcesave_text_cmp_done_179
cepl_resourcesave_text_cmp_same_176:
    JZ R0,cepl_resourcesave_text_cmp_done_179
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourcesave_text_cmp_175
cepl_resourcesave_text_cmp_done_179:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_181
    JMP cepl_resourcesave_if_end_180
cepl_resourcesave_eq_zero_true_181:
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_180:
    LEA A0,cepl_resourcesave_array_kbuf
    LEA A1,cepl_resourcesave_str_1
cepl_resourcesave_text_cmp_182:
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
    JZ R2,cepl_resourcesave_text_cmp_same_183
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourcesave_text_cmp_greater_185
cepl_resourcesave_text_cmp_less_184:
    MOV R0,#1
    JMP cepl_resourcesave_text_cmp_done_186
cepl_resourcesave_text_cmp_greater_185:
    MOV R0,#2
    JMP cepl_resourcesave_text_cmp_done_186
cepl_resourcesave_text_cmp_same_183:
    JZ R0,cepl_resourcesave_text_cmp_done_186
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourcesave_text_cmp_182
cepl_resourcesave_text_cmp_done_186:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_188
    JMP cepl_resourcesave_if_end_187
cepl_resourcesave_eq_zero_true_188:
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_187:
    LEA A0,cepl_resourcesave_array_kbuf
    LEA A1,cepl_resourcesave_str_2
cepl_resourcesave_text_cmp_189:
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
    JZ R2,cepl_resourcesave_text_cmp_same_190
    MOV R2,R0
    LT R2,R1
    JZ R2,cepl_resourcesave_text_cmp_greater_192
cepl_resourcesave_text_cmp_less_191:
    MOV R0,#1
    JMP cepl_resourcesave_text_cmp_done_193
cepl_resourcesave_text_cmp_greater_192:
    MOV R0,#2
    JMP cepl_resourcesave_text_cmp_done_193
cepl_resourcesave_text_cmp_same_190:
    JZ R0,cepl_resourcesave_text_cmp_done_193
    ADD A0,#1
    ADD A1,#1
    JMP cepl_resourcesave_text_cmp_189
cepl_resourcesave_text_cmp_done_193:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_195
    JMP cepl_resourcesave_if_end_194
cepl_resourcesave_eq_zero_true_195:
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_194:
    LEA A0,cepl_resourcesave_array_vbuf
    MOV A1,A3
    ADD A1,#8
    MOV A1,[A1]
    MOV R3,#129
    JZ R3,cepl_resourcesave_text_copy_trunc_199
cepl_resourcesave_text_copy_196:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_197
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_198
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
    JMP cepl_resourcesave_text_copy_196
cepl_resourcesave_text_copy_last_197:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_198
    JMP cepl_resourcesave_text_copy_trunc_199
cepl_resourcesave_text_copy_fit_198:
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
    JMP cepl_resourcesave_text_copy_done_200
cepl_resourcesave_text_copy_trunc_199:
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
cepl_resourcesave_text_copy_done_200:
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_201
    MOV R0,#257
    JMP cepl_resourcesave_fn_meta_return_11
cepl_resourcesave_if_end_201:
    LEA A0,cepl_resourcesave_data_nmeta
    MOV R0,[A0]
    MOV R1,#97
    LEA A0,cepl_resourcesave_array_mkeys
    CALL A2,cepl_resourcesave_fn_slot
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_kbuf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_data_nmeta
    MOV R0,[A0]
    MOV R1,#129
    LEA A0,cepl_resourcesave_array_mvalues
    CALL A2,cepl_resourcesave_fn_slot
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_vbuf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_data_nmeta
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_config_err
    MOV [A1],R0
    MOV R0,#0
cepl_resourcesave_fn_meta_return_11:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourcesave_fn_register_label:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV [A3+16],R3
    MOV A2,A3
    ADD A2,#20
    MOV [A2],A0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_203
    JMP cepl_resourcesave_if_end_202
cepl_resourcesave_eq_zero_true_203:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV R2,[A3+12]
    MOV R3,[A3+16]
    FORM LABEL R0 R1 R2 R3
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_205
    JMP cepl_resourcesave_if_end_204
cepl_resourcesave_eq_zero_true_205:
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
cepl_resourcesave_if_end_204:
cepl_resourcesave_if_end_202:
cepl_resourcesave_fn_register_label_return_12:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourcesave_fn_register_field:
    ADD A3,#-20
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV [A3+16],R2
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_207
    JMP cepl_resourcesave_if_end_206
cepl_resourcesave_eq_zero_true_207:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    FORM FIELD R0 R1 R2 R3
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_209
    JMP cepl_resourcesave_if_end_208
cepl_resourcesave_eq_zero_true_209:
    MOV R0,[A3+4]
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    FORM BIND R0 A0 R1
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
cepl_resourcesave_if_end_208:
cepl_resourcesave_if_end_206:
cepl_resourcesave_fn_register_field_return_13:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourcesave_fn_register_value:
    ADD A3,#-28
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    LEA A0,cepl_resourcesave_data_width
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#-12
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_resourcesave_eq_zero_true_211
    JMP cepl_resourcesave_if_end_210
cepl_resourcesave_eq_zero_true_211:
    LEA A0,cepl_resourcesave_str_3
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
cepl_resourcesave_if_end_210:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV R2,#14
    MOV R3,[A3+20]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_register_label
cepl_resourcesave_fn_register_value_return_14:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourcesave_fn_refresh:
    ADD A3,#-20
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_212
    JMP cepl_resourcesave_fn_refresh_return_15
cepl_resourcesave_if_end_212:
    LEA A0,cepl_resourcesave_data_notice
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_214
    JMP cepl_resourcesave_if_end_213
cepl_resourcesave_eq_true_214:
    LEA A0,cepl_resourcesave_str_4
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourcesave_if_end_213:
    LEA A0,cepl_resourcesave_data_notice
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_216
    JMP cepl_resourcesave_if_end_215
cepl_resourcesave_eq_true_216:
    LEA A0,cepl_resourcesave_str_5
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourcesave_if_end_215:
    LEA A0,cepl_resourcesave_data_notice
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_218
    JMP cepl_resourcesave_if_end_217
cepl_resourcesave_eq_true_218:
    LEA A0,cepl_resourcesave_str_6
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourcesave_if_end_217:
    LEA A0,cepl_resourcesave_data_notice
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_220
    JMP cepl_resourcesave_if_end_219
cepl_resourcesave_eq_true_220:
    LEA A0,cepl_resourcesave_str_7
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourcesave_if_end_219:
    LEA A0,cepl_resourcesave_data_notice
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_222
    JMP cepl_resourcesave_if_end_221
cepl_resourcesave_eq_zero_true_222:
    LEA A0,cepl_resourcesave_data_active
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_224
    JMP cepl_resourcesave_if_end_223
cepl_resourcesave_eq_true_224:
    LEA A0,cepl_resourcesave_array_description
    MOV R0,#0
    MOV R3,#64
cepl_resourcesave_text_len_pair_227:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_226
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_226
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_225
    JMP cepl_resourcesave_text_len_pair_227
cepl_resourcesave_text_len_225:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_226
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_225
cepl_resourcesave_text_len_done_226:
    MOV [A3+8],R0
    LEA A0,cepl_resourcesave_array_counter
    LEA A1,cepl_resourcesave_str_8
    MOV R3,#40
    JZ R3,cepl_resourcesave_text_copy_trunc_231
cepl_resourcesave_text_copy_228:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_229
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_230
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
    JMP cepl_resourcesave_text_copy_228
cepl_resourcesave_text_copy_last_229:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_230
    JMP cepl_resourcesave_text_copy_trunc_231
cepl_resourcesave_text_copy_fit_230:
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
    JMP cepl_resourcesave_text_copy_done_232
cepl_resourcesave_text_copy_trunc_231:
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
cepl_resourcesave_text_copy_done_232:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_suffix
    LEA A1,cepl_resourcesave_str_9
    MOV R3,#16
    JZ R3,cepl_resourcesave_text_copy_trunc_236
cepl_resourcesave_text_copy_233:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_234
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_235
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
    JMP cepl_resourcesave_text_copy_233
cepl_resourcesave_text_copy_last_234:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_235
    JMP cepl_resourcesave_text_copy_trunc_236
cepl_resourcesave_text_copy_fit_235:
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
    JMP cepl_resourcesave_text_copy_done_237
cepl_resourcesave_text_copy_trunc_236:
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
cepl_resourcesave_text_copy_done_237:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
cepl_resourcesave_if_end_223:
    LEA A0,cepl_resourcesave_data_active
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_239
    JMP cepl_resourcesave_if_end_238
cepl_resourcesave_eq_true_239:
    LEA A0,cepl_resourcesave_array_subjects
    MOV R0,#0
    MOV R3,#124
cepl_resourcesave_text_len_pair_242:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_241
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_241
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_240
    JMP cepl_resourcesave_text_len_pair_242
cepl_resourcesave_text_len_240:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_241
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_240
cepl_resourcesave_text_len_done_241:
    MOV [A3+8],R0
    LEA A0,cepl_resourcesave_array_counter
    LEA A1,cepl_resourcesave_str_10
    MOV R3,#40
    JZ R3,cepl_resourcesave_text_copy_trunc_246
cepl_resourcesave_text_copy_243:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_244
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_245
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
    JMP cepl_resourcesave_text_copy_243
cepl_resourcesave_text_copy_last_244:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_245
    JMP cepl_resourcesave_text_copy_trunc_246
cepl_resourcesave_text_copy_fit_245:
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
    JMP cepl_resourcesave_text_copy_done_247
cepl_resourcesave_text_copy_trunc_246:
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
cepl_resourcesave_text_copy_done_247:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_suffix
    LEA A1,cepl_resourcesave_str_11
    MOV R3,#16
    JZ R3,cepl_resourcesave_text_copy_trunc_251
cepl_resourcesave_text_copy_248:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_249
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_250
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
    JMP cepl_resourcesave_text_copy_248
cepl_resourcesave_text_copy_last_249:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_250
    JMP cepl_resourcesave_text_copy_trunc_251
cepl_resourcesave_text_copy_fit_250:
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
    JMP cepl_resourcesave_text_copy_done_252
cepl_resourcesave_text_copy_trunc_251:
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
cepl_resourcesave_text_copy_done_252:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
cepl_resourcesave_if_end_238:
    LEA A0,cepl_resourcesave_data_active
    MOV R0,[A0]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_254
    JMP cepl_resourcesave_if_end_253
cepl_resourcesave_eq_true_254:
    LEA A0,cepl_resourcesave_array_filename
    MOV R0,#0
    MOV R3,#80
cepl_resourcesave_text_len_pair_257:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_256
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_256
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_255
    JMP cepl_resourcesave_text_len_pair_257
cepl_resourcesave_text_len_255:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_256
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_255
cepl_resourcesave_text_len_done_256:
    MOV [A3+8],R0
    LEA A0,cepl_resourcesave_array_counter
    LEA A1,cepl_resourcesave_str_12
    MOV R3,#40
    JZ R3,cepl_resourcesave_text_copy_trunc_261
cepl_resourcesave_text_copy_258:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_259
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_260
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
    JMP cepl_resourcesave_text_copy_258
cepl_resourcesave_text_copy_last_259:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_260
    JMP cepl_resourcesave_text_copy_trunc_261
cepl_resourcesave_text_copy_fit_260:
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
    JMP cepl_resourcesave_text_copy_done_262
cepl_resourcesave_text_copy_trunc_261:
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
cepl_resourcesave_text_copy_done_262:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_suffix
    LEA A1,cepl_resourcesave_str_13
    MOV R3,#16
    JZ R3,cepl_resourcesave_text_copy_trunc_266
cepl_resourcesave_text_copy_263:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_264
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_265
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
    JMP cepl_resourcesave_text_copy_263
cepl_resourcesave_text_copy_last_264:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_265
    JMP cepl_resourcesave_text_copy_trunc_266
cepl_resourcesave_text_copy_fit_265:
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
    JMP cepl_resourcesave_text_copy_done_267
cepl_resourcesave_text_copy_trunc_266:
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
cepl_resourcesave_text_copy_done_267:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
cepl_resourcesave_if_end_253:
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourcesave_addr_u16_low_268
    ADD A0,R1
    JMP cepl_resourcesave_addr_u16_done_269
cepl_resourcesave_addr_u16_low_268:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourcesave_addr_u16_done_269:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_format_number
    LEA A0,cepl_resourcesave_array_counter
    ADD A0,#14
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_numbuf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_data_numberlen
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourcesave_addr_u16_low_270
    ADD A0,R1
    JMP cepl_resourcesave_addr_u16_done_271
cepl_resourcesave_addr_u16_low_270:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourcesave_addr_u16_done_271:
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_suffix
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_array_counter
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_resourcesave_if_end_221:
    MOV R0,#14
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FORM CAPTION R0 A0
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
cepl_resourcesave_fn_refresh_return_15:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourcesave_fn_frame:
    ADD A3,#-16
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
    LEA A0,cepl_resourcesave_str_14
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_copymode
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_272
    LEA A0,cepl_resourcesave_str_15
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
cepl_resourcesave_if_end_272:
    MOV R0,#1
    MOV R1,#1
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#5
    MOV R1,#3
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    LEA A0,cepl_resourcesave_str_16
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#2
    MOV R1,#5
    MOV R2,#129
    LEA A0,cepl_resourcesave_array_description
    CALL A2,cepl_resourcesave_fn_register_field
    MOV R0,#6
    MOV R1,#7
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    LEA A0,cepl_resourcesave_str_17
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#3
    MOV R1,#9
    MOV R2,#249
    LEA A0,cepl_resourcesave_array_subjects
    CALL A2,cepl_resourcesave_fn_register_field
    MOV R0,#7
    MOV R1,#11
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    LEA A0,cepl_resourcesave_str_18
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#4
    MOV R1,#13
    MOV R2,#161
    LEA A0,cepl_resourcesave_array_filename
    CALL A2,cepl_resourcesave_fn_register_field
    MOV R0,#8
    MOV R1,#16
    MOV R2,#2
    MOV R3,#12
    LEA A0,cepl_resourcesave_str_19
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#9
    MOV R1,#16
    LEA A0,cepl_resourcesave_array_mime
    CALL A2,cepl_resourcesave_fn_register_value
    MOV R0,#10
    MOV R1,#17
    MOV R2,#2
    MOV R3,#12
    LEA A0,cepl_resourcesave_str_20
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#11
    MOV R1,#17
    LEA A0,cepl_resourcesave_array_charset
    CALL A2,cepl_resourcesave_fn_register_value
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_273
    JMP cepl_resourcesave_fn_frame_return_16
cepl_resourcesave_if_end_273:
    CALL A2,cepl_resourcesave_fn_init_numbers
    LEA A1,cepl_resourcesave_data_size
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_format_number
    LEA A0,cepl_resourcesave_array_sizeline
    LEA A1,cepl_resourcesave_str_21
    MOV R3,#32
    JZ R3,cepl_resourcesave_text_copy_trunc_277
cepl_resourcesave_text_copy_274:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_275
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_276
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
    JMP cepl_resourcesave_text_copy_274
cepl_resourcesave_text_copy_last_275:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_276
    JMP cepl_resourcesave_text_copy_trunc_277
cepl_resourcesave_text_copy_fit_276:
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
    JMP cepl_resourcesave_text_copy_done_278
cepl_resourcesave_text_copy_trunc_277:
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
cepl_resourcesave_text_copy_done_278:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_sizeline
    ADD A0,#12
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_numbuf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_data_numberlen
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourcesave_addr_u16_low_279
    ADD A0,R1
    JMP cepl_resourcesave_addr_u16_done_280
cepl_resourcesave_addr_u16_low_279:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourcesave_addr_u16_done_280:
    MOV [A1],A0
    LEA A0,cepl_resourcesave_array_suffix
    LEA A1,cepl_resourcesave_str_22
    MOV R3,#16
    JZ R3,cepl_resourcesave_text_copy_trunc_284
cepl_resourcesave_text_copy_281:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_282
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_283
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
    JMP cepl_resourcesave_text_copy_281
cepl_resourcesave_text_copy_last_282:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_283
    JMP cepl_resourcesave_text_copy_trunc_284
cepl_resourcesave_text_copy_fit_283:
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
    JMP cepl_resourcesave_text_copy_done_285
cepl_resourcesave_text_copy_trunc_284:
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
cepl_resourcesave_text_copy_done_285:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_suffix
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_array_sizeline
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#12
    MOV R1,#18
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_register_label
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_286
    JMP cepl_resourcesave_fn_frame_return_16
cepl_resourcesave_if_end_286:
    LEA A0,cepl_resourcesave_data_nrel
    MOV R1,[A0]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourcesave_addr_u16_low_287
    ADD A0,R1
    JMP cepl_resourcesave_addr_u16_done_288
cepl_resourcesave_addr_u16_low_287:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourcesave_addr_u16_done_288:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_format_number
    LEA A0,cepl_resourcesave_array_relline
    LEA A1,cepl_resourcesave_str_23
    MOV R3,#24
    JZ R3,cepl_resourcesave_text_copy_trunc_292
cepl_resourcesave_text_copy_289:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_resourcesave_text_copy_last_290
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_291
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
    JMP cepl_resourcesave_text_copy_289
cepl_resourcesave_text_copy_last_290:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_resourcesave_text_copy_fit_291
    JMP cepl_resourcesave_text_copy_trunc_292
cepl_resourcesave_text_copy_fit_291:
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
    JMP cepl_resourcesave_text_copy_done_293
cepl_resourcesave_text_copy_trunc_292:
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
cepl_resourcesave_text_copy_done_293:
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_array_relline
    ADD A0,#12
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_numbuf
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_array_relline
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#13
    MOV R1,#19
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#14
    MOV R1,#21
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    LEA A0,cepl_resourcesave_str_24
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#15
    MOV R1,#23
    MOV R2,#2
    LEA A0,cepl_resourcesave_data_width
    MOV R3,[A0]
    LEA A0,cepl_resourcesave_str_25
    CALL A2,cepl_resourcesave_fn_register_label
    MOV R0,#2
    LEA A1,cepl_resourcesave_data_active
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_notice
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_refresh
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_295
    JMP cepl_resourcesave_if_end_294
cepl_resourcesave_eq_zero_true_295:
    LEA A0,cepl_resourcesave_data_active
    MOV R0,[A0]
    FORM START R0
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
cepl_resourcesave_if_end_294:
cepl_resourcesave_fn_frame_return_16:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_resourcesave_fn_focus_error:
    ADD A3,#-8
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,[A3+4]
    LEA A1,cepl_resourcesave_data_active
    MOV [A1],R0
    MOV R0,[A3+4]
    FORM FOCUS R0
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
cepl_resourcesave_fn_focus_error_return_17:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourcesave_fn_validate:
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
    LEA A0,cepl_resourcesave_array_filename
    MOV R0,#0
    MOV R3,#80
cepl_resourcesave_text_len_pair_298:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_297
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_297
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_296
    JMP cepl_resourcesave_text_len_pair_298
cepl_resourcesave_text_len_296:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_297
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_296
cepl_resourcesave_text_len_done_297:
    MOV [A3+16],R0
cepl_resourcesave_while_begin_299:
    MOV R0,[A3+4]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_resourcesave_while_end_300
    LEA A0,cepl_resourcesave_array_filename
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_301
    MOV R0,#1
    MOV [A3+12],R0
cepl_resourcesave_if_end_301:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourcesave_while_begin_299
cepl_resourcesave_while_end_300:
    MOV R0,[A3+12]
    JZ R0,cepl_resourcesave_eq_zero_true_303
    JMP cepl_resourcesave_if_end_302
cepl_resourcesave_eq_zero_true_303:
    MOV R0,#1
    LEA A1,cepl_resourcesave_data_notice
    MOV [A1],R0
    MOV R0,#4
    CALL A2,cepl_resourcesave_fn_focus_error
    JMP cepl_resourcesave_fn_validate_return_18
cepl_resourcesave_if_end_302:
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_resourcesave_array_subjects
    MOV R0,#0
    MOV R3,#124
cepl_resourcesave_text_len_pair_306:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_305
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_305
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_304
    JMP cepl_resourcesave_text_len_pair_306
cepl_resourcesave_text_len_304:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_305
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_304
cepl_resourcesave_text_len_done_305:
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+12],R0
cepl_resourcesave_while_begin_307:
    MOV R0,[A3+16]
    MOV R1,[A3+4]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_while_end_308
    LEA A0,cepl_resourcesave_array_subjects
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_resourcesave_eq_zero_true_310
    JMP cepl_resourcesave_if_end_309
cepl_resourcesave_eq_zero_true_310:
    MOV R0,#44
    MOV [A3+8],R0
cepl_resourcesave_if_end_309:
    MOV R0,[A3+8]
    MOV R1,#44
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_313
    JMP cepl_resourcesave_if_else_311
cepl_resourcesave_eq_true_313:
    MOV R0,#128
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_resourcesave_if_end_314
    MOV R0,#4
    LEA A1,cepl_resourcesave_data_notice
    MOV [A1],R0
    MOV R0,#3
    CALL A2,cepl_resourcesave_fn_focus_error
    JMP cepl_resourcesave_fn_validate_return_18
cepl_resourcesave_if_end_314:
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+20],R0
    JMP cepl_resourcesave_if_end_312
cepl_resourcesave_if_else_311:
    MOV R0,[A3+8]
    MOV R1,#32
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_else_315
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+12]
    MOV [A3+20],R0
    JMP cepl_resourcesave_if_end_316
cepl_resourcesave_if_else_315:
    MOV R0,[A3+12]
    JZ R0,cepl_resourcesave_if_end_317
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_resourcesave_if_end_317:
cepl_resourcesave_if_end_316:
cepl_resourcesave_if_end_312:
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourcesave_while_begin_307
cepl_resourcesave_while_end_308:
    MOV R0,#1
    LEA A1,cepl_resourcesave_data_action
    MOV [A1],R0
cepl_resourcesave_fn_validate_return_18:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_resourcesave_fn_on_input:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    FORM STEP
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_318
    JMP cepl_resourcesave_fn_on_input_return_19
cepl_resourcesave_if_end_318:
    FORM ACTION
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourcesave_eq_zero_true_320
    JMP cepl_resourcesave_if_end_319
cepl_resourcesave_eq_zero_true_320:
    JMP cepl_resourcesave_fn_on_input_return_19
cepl_resourcesave_if_end_319:
    MOV R0,[A3+4]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_322
    JMP cepl_resourcesave_if_end_321
cepl_resourcesave_eq_true_322:
    MOV R0,#2
    LEA A1,cepl_resourcesave_data_action
    MOV [A1],R0
    JMP cepl_resourcesave_fn_on_input_return_19
cepl_resourcesave_if_end_321:
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_notice
    MOV [A1],R0
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_324
    JMP cepl_resourcesave_if_end_323
cepl_resourcesave_eq_true_324:
    FORM SOURCE
    LEA A1,cepl_resourcesave_data_active
    MOV [A1],R0
cepl_resourcesave_if_end_323:
    MOV R0,[A3+4]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_326
    JMP cepl_resourcesave_if_end_325
cepl_resourcesave_eq_true_326:
    CALL A2,cepl_resourcesave_fn_validate
cepl_resourcesave_if_end_325:
    MOV R0,[A3+4]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_328
    JMP cepl_resourcesave_if_end_327
cepl_resourcesave_eq_true_328:
    MOV R0,#2
    LEA A1,cepl_resourcesave_data_notice
    MOV [A1],R0
cepl_resourcesave_if_end_327:
    MOV R0,[A3+4]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_330
    JMP cepl_resourcesave_if_end_329
cepl_resourcesave_eq_true_330:
    MOV R0,#3
    LEA A1,cepl_resourcesave_data_notice
    MOV [A1],R0
cepl_resourcesave_if_end_329:
    LEA A0,cepl_resourcesave_data_action
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_332
    JMP cepl_resourcesave_if_end_331
cepl_resourcesave_eq_zero_true_332:
    CALL A2,cepl_resourcesave_fn_refresh
cepl_resourcesave_if_end_331:
cepl_resourcesave_fn_on_input_return_19:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourcesave_fn_form_loop:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_action
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_frame
cepl_resourcesave_while_begin_333:
    LEA A0,cepl_resourcesave_data_action
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_335
    JMP cepl_resourcesave_while_end_334
cepl_resourcesave_eq_zero_true_335:
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_336
    MOV R0,#260
    JMP cepl_resourcesave_fn_form_loop_return_20
cepl_resourcesave_if_end_336:
    FORM PAINT
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_337
    MOV R0,#260
    JMP cepl_resourcesave_fn_form_loop_return_20
cepl_resourcesave_if_end_337:
    MOV R0,#255
    LEA A0,cepl_resourcesave_array_events
    TERMINAL POLL_UI A0 R0
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_340
    JMP cepl_resourcesave_if_else_338
cepl_resourcesave_eq_true_340:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourcesave_event_bounded_341
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourcesave_event_done_342
cepl_resourcesave_event_bounded_341:
    LEA A0,cepl_resourcesave_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourcesave_abi_after_343
    JMP A1
cepl_resourcesave_abi_after_343:
cepl_resourcesave_event_done_342:
    LEA A1,cepl_resourcesave_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourcesave_data_op
    MOV [A1],R1
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R3
    LEA A1,cepl_resourcesave_data_io
    MOV [A1],R2
    JMP cepl_resourcesave_if_end_339
cepl_resourcesave_if_else_338:
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_io
    MOV [A1],R0
    TERMINAL UI_ENDPOINT
    LEA A1,cepl_resourcesave_data_ep
    MOV [A1],R0
    TERMINAL UI_OPCODE
    LEA A1,cepl_resourcesave_data_op
    MOV [A1],R0
cepl_resourcesave_if_end_339:
    LEA A0,cepl_resourcesave_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_344
    MOV R0,#260
    JMP cepl_resourcesave_fn_form_loop_return_20
cepl_resourcesave_if_end_344:
    LEA A0,cepl_resourcesave_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_347
    JMP cepl_resourcesave_if_else_345
cepl_resourcesave_eq_zero_true_347:
    LEA A0,cepl_resourcesave_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_349
    JMP cepl_resourcesave_if_end_348
cepl_resourcesave_eq_true_349:
    MOV R0,#260
    JMP cepl_resourcesave_fn_form_loop_return_20
cepl_resourcesave_if_end_348:
    JMP cepl_resourcesave_if_end_346
cepl_resourcesave_if_else_345:
    MOV R0,#2
    LEA A1,cepl_resourcesave_data_ep
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_350
    LEA A0,cepl_resourcesave_data_ep
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_data_op
    MOV R1,[A0]
    LEA A0,cepl_resourcesave_data_len
    MOV R2,[A0]
    LEA A0,cepl_resourcesave_array_events
    INPUT DECODE R0 R1 A0 R2
    LEA A1,cepl_resourcesave_data_io
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_352
    JMP cepl_resourcesave_if_end_351
cepl_resourcesave_eq_zero_true_352:
    CALL A2,cepl_resourcesave_fn_on_input
cepl_resourcesave_if_end_351:
cepl_resourcesave_if_end_350:
cepl_resourcesave_if_end_346:
    JMP cepl_resourcesave_while_begin_333
cepl_resourcesave_while_end_334:
    LEA A0,cepl_resourcesave_data_action
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_354
    JMP cepl_resourcesave_if_end_353
cepl_resourcesave_eq_true_354:
    MOV R0,#512
    JMP cepl_resourcesave_fn_form_loop_return_20
cepl_resourcesave_if_end_353:
    MOV R0,#0
cepl_resourcesave_fn_form_loop_return_20:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourcesave_fn_dialog:
    ADD A3,#-12
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    TERMINAL COLUMNS
    LEA A1,cepl_resourcesave_data_width
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_width
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_356
    JMP cepl_resourcesave_if_end_355
cepl_resourcesave_eq_zero_true_356:
    TERMINAL QUERY_UI
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_357
    MOV R0,#262
    JMP cepl_resourcesave_fn_dialog_return_21
cepl_resourcesave_if_end_357:
    TERMINAL COLUMNS
    LEA A1,cepl_resourcesave_data_width
    MOV [A1],R0
cepl_resourcesave_if_end_355:
    TERMINAL ROWS
    MOV [A3+4],R0
    LEA A0,cepl_resourcesave_data_width
    MOV R0,[A0]
    MOV R1,#68
    LT R0,R1
    JZ R0,cepl_resourcesave_if_end_358
    MOV R0,#262
    JMP cepl_resourcesave_fn_dialog_return_21
cepl_resourcesave_if_end_358:
    MOV R0,[A3+4]
    MOV R1,#25
    LT R0,R1
    JZ R0,cepl_resourcesave_if_end_359
    MOV R0,#262
    JMP cepl_resourcesave_fn_dialog_return_21
cepl_resourcesave_if_end_359:
    LEA A0,cepl_resourcesave_data_width
    MOV R0,[A0]
    MOV R1,[A3+4]
    FORM BEGIN_UI R0 R1
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_360
    MOV R0,#256
    JMP cepl_resourcesave_fn_dialog_return_21
cepl_resourcesave_if_end_360:
    LEA A0,cepl_resourcesave_data_width
    MOV R0,[A0]
    ADD R0,#-4
    MOV [A0],R0
    INPUT RESET
    CALL A2,cepl_resourcesave_fn_form_loop
    MOV [A3+8],R0
    FORM CLOSE
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    INPUT RESET
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_361
    MOV R0,#260
    JMP cepl_resourcesave_fn_dialog_return_21
cepl_resourcesave_if_end_361:
    MOV R0,[A3+8]
    MOV R1,#260
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_363
    JMP cepl_resourcesave_if_end_362
cepl_resourcesave_eq_true_363:
    MOV R0,[A3+8]
    JMP cepl_resourcesave_fn_dialog_return_21
cepl_resourcesave_if_end_362:
    TERMINAL CLEAR
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_ui_status
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_366
    JMP cepl_resourcesave_if_else_364
cepl_resourcesave_eq_zero_true_366:
    MOV R0,#0
    MOV R1,#0
    TERMINAL CURSOR R0 R1
    LEA A1,cepl_resourcesave_data_ui_status
    MOV [A1],R0
    JMP cepl_resourcesave_if_pair_end_365
cepl_resourcesave_if_else_364:
    MOV R0,#260
    JMP cepl_resourcesave_fn_dialog_return_21
cepl_resourcesave_if_pair_end_365:
    MOV R0,[A3+8]
cepl_resourcesave_fn_dialog_return_21:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourcesave_fn_wait_file:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_367
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_wait_file_return_22
cepl_resourcesave_if_end_367:
cepl_resourcesave_while_begin_368:
    MOV R0,[A3+4]
    JZ R0,cepl_resourcesave_eq_zero_true_370
    JMP cepl_resourcesave_while_end_369
cepl_resourcesave_eq_zero_true_370:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_resourcesave_event_bounded_371
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_resourcesave_event_done_372
cepl_resourcesave_event_bounded_371:
    LEA A0,cepl_resourcesave_array_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_resourcesave_abi_after_373
    JMP A1
cepl_resourcesave_abi_after_373:
cepl_resourcesave_event_done_372:
    LEA A1,cepl_resourcesave_data_ep
    MOV [A1],R0
    LEA A1,cepl_resourcesave_data_op
    MOV [A1],R1
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R3
    LEA A1,cepl_resourcesave_data_io
    MOV [A1],R2
    LEA A0,cepl_resourcesave_data_io
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_374
    MOV R0,#260
    JMP cepl_resourcesave_fn_wait_file_return_22
cepl_resourcesave_if_end_374:
    LEA A0,cepl_resourcesave_data_ep
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_376
    JMP cepl_resourcesave_if_end_375
cepl_resourcesave_eq_zero_true_376:
    LEA A0,cepl_resourcesave_data_op
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_378
    JMP cepl_resourcesave_if_end_377
cepl_resourcesave_eq_true_378:
    MOV R0,#260
    JMP cepl_resourcesave_fn_wait_file_return_22
cepl_resourcesave_if_end_377:
cepl_resourcesave_if_end_375:
    LEA A0,cepl_resourcesave_data_ep
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_data_op
    MOV R1,[A0]
    LEA A0,cepl_resourcesave_data_len
    MOV R2,[A0]
    LEA A0,cepl_resourcesave_array_events
    FILE ACCEPT A0 R0 R1 R2
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_380
    JMP cepl_resourcesave_if_end_379
cepl_resourcesave_eq_true_380:
    MOV R0,#261
    JMP cepl_resourcesave_fn_wait_file_return_22
cepl_resourcesave_if_end_379:
    JMP cepl_resourcesave_while_begin_368
cepl_resourcesave_while_end_369:
    FILE STATUS
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
cepl_resourcesave_fn_wait_file_return_22:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourcesave_fn_put_meta:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    ADD A3,#-12
    LEA A0,cepl_resourcesave_data_fh
    MOV R3,[A0]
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
    FILE META_SET R0 A0 A1
    ADD A3,#12
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
cepl_resourcesave_fn_put_meta_return_23:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourcesave_fn_stage:
    ADD A3,#-28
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_383
    MOV R0,#0
    JMP cepl_resourcesave_u32_eq_done_384
cepl_resourcesave_u32_eq_zero_383:
    MOV R0,#1
cepl_resourcesave_u32_eq_done_384:
    JZ R0,cepl_resourcesave_if_else_381
    LEA A0,cepl_resourcesave_array_filename
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    FILE CREATE_ORIGINAL A0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    JMP cepl_resourcesave_if_end_382
cepl_resourcesave_if_else_381:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    FILE OPEN_REVISION A0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
cepl_resourcesave_if_end_382:
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_385
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_385:
    FILE HANDLE
    LEA A1,cepl_resourcesave_data_fh
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_387
    JMP cepl_resourcesave_if_end_386
cepl_resourcesave_eq_zero_true_387:
    MOV R0,#261
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_386:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_390
    MOV R0,#0
    JMP cepl_resourcesave_u32_eq_done_391
cepl_resourcesave_u32_eq_zero_390:
    MOV R0,#1
cepl_resourcesave_u32_eq_done_391:
    JZ R0,cepl_resourcesave_if_else_388
    LEA A0,cepl_resourcesave_array_subjects
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    FILE SAVE_CATALOG R0 A0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    JMP cepl_resourcesave_if_end_389
cepl_resourcesave_if_else_388:
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_str_24
    FILE SAVE_CATALOG R0 A0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
cepl_resourcesave_if_end_389:
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_392
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_392:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_395
    MOV R0,#1
    JMP cepl_resourcesave_u32_eq_done_396
cepl_resourcesave_u32_eq_zero_395:
    MOV R0,#0
cepl_resourcesave_u32_eq_done_396:
    JZ R0,cepl_resourcesave_if_else_393
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    MOV A0,#0
    FILE TRUNCATE R0 A0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_397
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_397:
    JMP cepl_resourcesave_if_end_394
cepl_resourcesave_if_else_393:
    LEA A0,cepl_resourcesave_array_description
    MOV R0,#0
    MOV R3,#64
cepl_resourcesave_text_len_pair_400:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_399
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_399
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_398
    JMP cepl_resourcesave_text_len_pair_400
cepl_resourcesave_text_len_398:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_399
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_398
cepl_resourcesave_text_len_done_399:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_401
    LEA A0,cepl_resourcesave_array_description
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourcesave_str_0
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
    CALL A2,cepl_resourcesave_fn_put_meta
    ADD A3,#8
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_402
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_402:
cepl_resourcesave_if_end_401:
cepl_resourcesave_if_end_394:
    LEA A0,cepl_resourcesave_array_mime
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourcesave_str_1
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
    CALL A2,cepl_resourcesave_fn_put_meta
    ADD A3,#8
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_403
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_403:
    LEA A0,cepl_resourcesave_array_charset
    MOV R0,#0
    MOV R3,#64
cepl_resourcesave_text_len_pair_406:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_405
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_405
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_404
    JMP cepl_resourcesave_text_len_pair_406
cepl_resourcesave_text_len_404:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_405
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_404
cepl_resourcesave_text_len_done_405:
    LEA A1,cepl_resourcesave_data_len
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_len
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_else_407
    LEA A0,cepl_resourcesave_array_charset
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourcesave_str_2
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
    CALL A2,cepl_resourcesave_fn_put_meta
    ADD A3,#8
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_409
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_409:
    JMP cepl_resourcesave_if_end_408
cepl_resourcesave_if_else_407:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_411
    MOV R0,#1
    JMP cepl_resourcesave_u32_eq_done_412
cepl_resourcesave_u32_eq_zero_411:
    MOV R0,#0
cepl_resourcesave_u32_eq_done_412:
    JZ R0,cepl_resourcesave_if_end_410
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    LEA A0,cepl_resourcesave_str_2
    FILE META_DELETE R0 A0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_413
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_413:
cepl_resourcesave_if_end_410:
cepl_resourcesave_if_end_408:
cepl_resourcesave_while_begin_414:
    MOV R0,[A3+20]
    LEA A1,cepl_resourcesave_data_nmeta
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourcesave_while_end_415
    MOV R0,[A3+20]
    MOV R1,#97
    LEA A0,cepl_resourcesave_array_mkeys
    CALL A2,cepl_resourcesave_fn_slot
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_kbuf
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#24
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
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    MOV R0,[A3+20]
    MOV R1,#129
    LEA A0,cepl_resourcesave_array_mvalues
    CALL A2,cepl_resourcesave_fn_slot
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_vbuf
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#24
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
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_array_kbuf
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    LEA A0,cepl_resourcesave_array_vbuf
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#16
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
    CALL A2,cepl_resourcesave_fn_put_meta
    ADD A3,#8
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_416
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_416:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourcesave_while_begin_414
cepl_resourcesave_while_end_415:
    MOV R0,#0
    MOV [A3+20],R0
cepl_resourcesave_while_begin_417:
    MOV R0,[A3+20]
    LEA A1,cepl_resourcesave_data_nrel
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_resourcesave_while_end_418
    MOV R0,[A3+20]
    MOV R1,#129
    LEA A0,cepl_resourcesave_array_types
    CALL A2,cepl_resourcesave_fn_slot
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_tmp
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#24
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
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    LEA A0,cepl_resourcesave_array_tmp
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    FILE REL_TYPE_SET A0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_419
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_419:
    LEA A0,cepl_resourcesave_array_targets
    MOV R1,[A3+20]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#24
    MOV [A0],A1
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    FILE SAVE_LINK R0 A0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_420
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_stage_return_24
cepl_resourcesave_if_end_420:
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_resourcesave_while_begin_417
cepl_resourcesave_while_end_418:
    MOV R0,#0
cepl_resourcesave_fn_stage_return_24:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourcesave_fn_commit_file:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    FILE COMMIT R0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_421
    LEA A0,cepl_resourcesave_data_st
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_commit_file_return_25
cepl_resourcesave_if_end_421:
    FILE ENTRYID
    LEA A1,cepl_resourcesave_data_rid
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_rid
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_423
    MOV R0,#0
    JMP cepl_resourcesave_u32_eq_done_424
cepl_resourcesave_u32_eq_zero_423:
    MOV R0,#1
cepl_resourcesave_u32_eq_done_424:
    JZ R0,cepl_resourcesave_if_end_422
    MOV R0,#261
    JMP cepl_resourcesave_fn_commit_file_return_25
cepl_resourcesave_if_end_422:
    MOV R0,#0
cepl_resourcesave_fn_commit_file_return_25:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourcesave_fn_revision:
    ADD A3,#-8
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_425
    MOV R0,#256
    JMP cepl_resourcesave_fn_revision_return_26
cepl_resourcesave_if_end_425:
    LEA A0,cepl_resourcesave_data_ready
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_426
    MOV R0,#257
    JMP cepl_resourcesave_fn_revision_return_26
cepl_resourcesave_if_end_426:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_resourcesave_data_parent
    MOV [A1],A0
    MOV R0,#0
cepl_resourcesave_fn_revision_return_26:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourcesave_fn_restore_fields:
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_filename
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_oldname
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_description
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_olddesc
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_subjects
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_oldsub
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
cepl_resourcesave_fn_restore_fields_return_27:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourcesave_fn_release_write:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_427
    FILE INFLIGHT
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_resourcesave_eq_zero_true_430
    JMP cepl_resourcesave_if_else_428
cepl_resourcesave_eq_zero_true_430:
    LEA A0,cepl_resourcesave_data_fh
    MOV R0,[A0]
    FILE CLOSE R0
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_clean
    MOV [A1],R0
    JMP cepl_resourcesave_if_end_429
cepl_resourcesave_if_else_428:
    MOV R0,#256
    LEA A1,cepl_resourcesave_data_clean
    MOV [A1],R0
cepl_resourcesave_if_end_429:
cepl_resourcesave_if_end_427:
    LEA A0,cepl_resourcesave_data_rid
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_433
    MOV R0,#1
    JMP cepl_resourcesave_u32_eq_done_434
cepl_resourcesave_u32_eq_zero_433:
    MOV R0,#0
cepl_resourcesave_u32_eq_done_434:
    JZ R0,cepl_resourcesave_if_else_431
    LEA A1,cepl_resourcesave_data_rid
    MOV A0,[A1]
    LEA A1,cepl_resourcesave_data_parent
    MOV [A1],A0
    JMP cepl_resourcesave_if_end_432
cepl_resourcesave_if_else_431:
    LEA A0,cepl_resourcesave_data_copymode
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_436
    JMP cepl_resourcesave_if_end_435
cepl_resourcesave_eq_true_436:
    CALL A2,cepl_resourcesave_fn_restore_fields
cepl_resourcesave_if_end_435:
cepl_resourcesave_if_end_432:
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_writing
    MOV [A1],R0
cepl_resourcesave_fn_release_write_return_28:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_resourcesave_fn_begin_save:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_437
    MOV R0,#256
    JMP cepl_resourcesave_fn_begin_save_return_29
cepl_resourcesave_if_end_437:
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_clean
    MOV [A1],R0
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_resourcesave_data_rid
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_ready
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_resourcesave_if_end_438
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_begin_save_return_29
cepl_resourcesave_if_end_438:
    LEA A0,cepl_resourcesave_data_config_err
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_439
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_begin_save_return_29
cepl_resourcesave_if_end_439:
    MOV R0,#1
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_resourcesave_if_end_440
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_begin_save_return_29
cepl_resourcesave_if_end_440:
    MOV R0,[A3+8]
    LEA A1,cepl_resourcesave_data_copymode
    MOV [A1],R0
    FILE INFLIGHT
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_resourcesave_if_end_441
    MOV R0,#256
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_begin_save_return_29
cepl_resourcesave_if_end_441:
    MOV R0,#65152
    MOV R1,#191
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourcesave_u32_lt_heq_443
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourcesave_u32_lt_done_444
cepl_resourcesave_u32_lt_heq_443:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_resourcesave_u32_lt_done_444:
    JZ R0,cepl_resourcesave_if_end_442
    MOV R0,#7
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_begin_save_return_29
cepl_resourcesave_if_end_442:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_resourcesave_data_size
    MOV [A1],A0
    LEA A0,cepl_resourcesave_data_copymode
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_446
    JMP cepl_resourcesave_if_end_445
cepl_resourcesave_eq_zero_true_446:
    LEA A1,cepl_resourcesave_data_parent
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
cepl_resourcesave_if_end_445:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_448
    MOV R0,#0
    JMP cepl_resourcesave_u32_eq_done_449
cepl_resourcesave_u32_eq_zero_448:
    MOV R0,#1
cepl_resourcesave_u32_eq_done_449:
    JZ R0,cepl_resourcesave_if_end_447
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_oldname
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_filename
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_olddesc
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_description
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    ADD A3,#-8
    LEA A0,cepl_resourcesave_array_oldsub
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_subjects
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    CALL A2,cepl_resourcesave_fn_dialog
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_450
    CALL A2,cepl_resourcesave_fn_restore_fields
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JMP cepl_resourcesave_fn_begin_save_return_29
cepl_resourcesave_if_end_450:
cepl_resourcesave_if_end_447:
    MOV R0,#0
    LEA A1,cepl_resourcesave_data_fh
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_resourcesave_data_sent
    MOV [A1],A0
    MOV R0,#1
    LEA A1,cepl_resourcesave_data_writing
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_stage
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_451
    CALL A2,cepl_resourcesave_fn_release_write
cepl_resourcesave_if_end_451:
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
cepl_resourcesave_fn_begin_save_return_29:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourcesave_fn_append:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_453
    JMP cepl_resourcesave_if_end_452
cepl_resourcesave_eq_zero_true_453:
    MOV R0,#257
    JMP cepl_resourcesave_fn_append_return_30
cepl_resourcesave_if_end_452:
    LEA A1,cepl_resourcesave_data_sent
    MOV A0,[A1]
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
    JZ R2,cepl_resourcesave_addr_u16_low_454
    ADD A0,R1
    JMP cepl_resourcesave_addr_u16_done_455
cepl_resourcesave_addr_u16_low_454:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourcesave_addr_u16_done_455:
    MOV [A1],A0
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_457
    MOV R0,#1
    JMP cepl_resourcesave_u32_eq_done_458
cepl_resourcesave_u32_eq_zero_457:
    MOV R0,#0
cepl_resourcesave_u32_eq_done_458:
    JZ R0,cepl_resourcesave_if_end_456
    MOV R0,[A3+8]
    JZ R0,cepl_resourcesave_if_end_459
    MOV R0,#192
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_460
    LEA A0,cepl_resourcesave_data_size
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourcesave_u32_lt_heq_462
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourcesave_u32_lt_done_463
cepl_resourcesave_u32_lt_heq_462:
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    LT R0,R2
cepl_resourcesave_u32_lt_done_463:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_461
    ADD A3,#-16
    LEA A0,cepl_resourcesave_data_fh
    MOV R3,[A0]
    MOV A2,A3
    MOV [A2],R3
    LEA A1,cepl_resourcesave_data_sent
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
    FILE WRITE R0 A0 A1 R1
    ADD A3,#16
    LEA A1,cepl_resourcesave_data_st
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_wait_file
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_465
    JMP cepl_resourcesave_if_end_464
cepl_resourcesave_eq_zero_true_465:
    FILE WRITTEN
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    SUB R0,R1
    JZ R0,cepl_resourcesave_eq_true_467
    JMP cepl_resourcesave_if_end_466
cepl_resourcesave_eq_true_467:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    LEA A1,cepl_resourcesave_data_sent
    MOV [A1],A0
    MOV R0,#0
    JMP cepl_resourcesave_fn_append_return_30
cepl_resourcesave_if_end_466:
    MOV R0,#261
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
cepl_resourcesave_if_end_464:
cepl_resourcesave_if_end_461:
cepl_resourcesave_if_end_460:
cepl_resourcesave_if_end_459:
cepl_resourcesave_if_end_456:
    CALL A2,cepl_resourcesave_fn_release_write
    LEA A0,cepl_resourcesave_data_last
    MOV R0,[A0]
cepl_resourcesave_fn_append_return_30:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_resourcesave_fn_abort_save:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_469
    JMP cepl_resourcesave_if_end_468
cepl_resourcesave_eq_zero_true_469:
    MOV R0,#257
    JMP cepl_resourcesave_fn_abort_save_return_31
cepl_resourcesave_if_end_468:
    MOV R0,#512
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    CALL A2,cepl_resourcesave_fn_release_write
    LEA A0,cepl_resourcesave_data_clean
    MOV R0,[A0]
cepl_resourcesave_fn_abort_save_return_31:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourcesave_fn_finish:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_eq_zero_true_471
    JMP cepl_resourcesave_if_end_470
cepl_resourcesave_eq_zero_true_471:
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourcesave_fn_finish_return_32
cepl_resourcesave_if_end_470:
    MOV R0,#261
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    LEA A0,cepl_resourcesave_data_sent
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_resourcesave_data_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_473
    MOV R0,#0
    JMP cepl_resourcesave_u32_eq_done_474
cepl_resourcesave_u32_eq_zero_473:
    MOV R0,#1
cepl_resourcesave_u32_eq_done_474:
    JZ R0,cepl_resourcesave_if_end_472
    CALL A2,cepl_resourcesave_fn_commit_file
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
cepl_resourcesave_if_end_472:
    CALL A2,cepl_resourcesave_fn_release_write
    LEA A1,cepl_resourcesave_data_rid
    MOV A0,[A1]
cepl_resourcesave_fn_finish_return_32:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_resourcesave_fn_publish:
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+24],R0
    LEA A0,cepl_resourcesave_data_writing
    MOV R0,[A0]
    JZ R0,cepl_resourcesave_if_end_475
    MOV A0,#0
    JMP cepl_resourcesave_fn_publish_return_33
cepl_resourcesave_if_end_475:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_477
    MOV R0,#1
    JMP cepl_resourcesave_u32_eq_done_478
cepl_resourcesave_u32_eq_zero_477:
    MOV R0,#0
cepl_resourcesave_u32_eq_done_478:
    JZ R0,cepl_resourcesave_if_end_476
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_480
    MOV R0,#0
    JMP cepl_resourcesave_u32_eq_done_481
cepl_resourcesave_u32_eq_zero_480:
    MOV R0,#1
cepl_resourcesave_u32_eq_done_481:
    JZ R0,cepl_resourcesave_if_end_479
    MOV R0,#257
    LEA A1,cepl_resourcesave_data_last
    MOV [A1],R0
    MOV A0,#0
    JMP cepl_resourcesave_fn_publish_return_33
cepl_resourcesave_if_end_479:
cepl_resourcesave_if_end_476:
    TERMINAL FORGET
    MOV R0,[A3+12]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_begin_save
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_resourcesave_if_end_482
    MOV A0,#0
    JMP cepl_resourcesave_fn_publish_return_33
cepl_resourcesave_if_end_482:
cepl_resourcesave_while_begin_483:
    LEA A0,cepl_resourcesave_data_sent
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_resourcesave_data_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourcesave_u32_lt_heq_485
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourcesave_u32_lt_done_486
cepl_resourcesave_u32_lt_heq_485:
    LEA A1,cepl_resourcesave_data_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_resourcesave_u32_lt_done_486:
    JZ R0,cepl_resourcesave_while_end_484
    LEA A1,cepl_resourcesave_data_sent
    MOV A0,[A1]
    ADD A0,#192
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,#192
    MOV [A3+16],R0
    LEA A0,cepl_resourcesave_data_size
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+20]
    MOV R3,[A3+22]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourcesave_u32_lt_heq_488
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourcesave_u32_lt_done_489
cepl_resourcesave_u32_lt_heq_488:
    MOV R2,[A3+20]
    MOV R3,[A3+22]
    LT R0,R2
cepl_resourcesave_u32_lt_done_489:
    JZ R0,cepl_resourcesave_if_end_487
    MOV R0,#0
    MOV [A3+16],R0
    LEA A1,cepl_resourcesave_data_sent
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
cepl_resourcesave_while_begin_490:
    MOV R0,[A3+20]
    MOV R1,[A3+22]
    LEA A1,cepl_resourcesave_data_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_resourcesave_u32_lt_heq_492
    LT R1,R3
    MOV R0,R1
    JMP cepl_resourcesave_u32_lt_done_493
cepl_resourcesave_u32_lt_heq_492:
    LEA A1,cepl_resourcesave_data_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_resourcesave_u32_lt_done_493:
    JZ R0,cepl_resourcesave_while_end_491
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
    JMP cepl_resourcesave_while_begin_490
cepl_resourcesave_while_end_491:
cepl_resourcesave_if_end_487:
    MOV R0,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_resourcesave_fn_append
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_resourcesave_if_end_494
    MOV A0,#0
    JMP cepl_resourcesave_fn_publish_return_33
cepl_resourcesave_if_end_494:
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_resourcesave_addr_u16_low_495
    ADD A0,R1
    JMP cepl_resourcesave_addr_u16_done_496
cepl_resourcesave_addr_u16_low_495:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_resourcesave_addr_u16_done_496:
    MOV [A1],A0
    JMP cepl_resourcesave_while_begin_483
cepl_resourcesave_while_end_484:
    CALL A2,cepl_resourcesave_fn_finish
    LEA A1,cepl_resourcesave_data_rid
    MOV [A1],A0
    LEA A1,cepl_resourcesave_data_rid
    MOV A0,[A1]
cepl_resourcesave_fn_publish_return_33:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_resourcesave_fn_save:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R3,#0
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
    CALL A2,cepl_resourcesave_fn_publish
    ADD A3,#12
    LEA A1,cepl_resourcesave_data_rid
    MOV [A1],A0
    LEA A1,cepl_resourcesave_data_rid
    MOV A0,[A1]
cepl_resourcesave_fn_save_return_34:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourcesave_fn_save_as:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    ADD A3,#-12
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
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
    CALL A2,cepl_resourcesave_fn_publish
    ADD A3,#12
    LEA A1,cepl_resourcesave_data_rid
    MOV [A1],A0
    LEA A1,cepl_resourcesave_data_rid
    MOV A0,[A1]
cepl_resourcesave_fn_save_as_return_35:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_resourcesave_fn_getname:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_resourcesave_array_filename
    MOV R0,#0
    MOV R3,#80
cepl_resourcesave_text_len_pair_499:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_resourcesave_text_len_done_498
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_resourcesave_text_len_done_498
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_resourcesave_text_len_497
    JMP cepl_resourcesave_text_len_pair_499
cepl_resourcesave_text_len_497:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_resourcesave_text_len_done_498
    ADD R0,#1
    ADD A0,#1
    JMP cepl_resourcesave_text_len_497
cepl_resourcesave_text_len_done_498:
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,[A3+8]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_resourcesave_if_end_500
    MOV R0,#257
    JMP cepl_resourcesave_fn_getname_return_36
cepl_resourcesave_if_end_500:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_resourcesave_u32_eq_zero_502
    MOV R0,#0
    JMP cepl_resourcesave_u32_eq_done_503
cepl_resourcesave_u32_eq_zero_502:
    MOV R0,#1
cepl_resourcesave_u32_eq_done_503:
    JZ R0,cepl_resourcesave_if_end_501
    MOV R0,#257
    JMP cepl_resourcesave_fn_getname_return_36
cepl_resourcesave_if_end_501:
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV A2,A3
    MOV [A2],A0
    LEA A0,cepl_resourcesave_array_filename
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    MOV A0,[A2]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    ; CEPR_FAR_A1_LIVE
    CALL A2,cepl_resourcesave_fn_copyz
    ADD A3,#8
    MOV R0,#0
cepl_resourcesave_fn_getname_return_36:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
; ---- language string literals ----
cepl_resourcesave_str_0: .byte 0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x2E,0x64,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x00
cepl_resourcesave_str_1: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x74,0x79,0x70,0x65,0x00
cepl_resourcesave_str_2: .byte 0x63,0x6F,0x6E,0x74,0x65,0x6E,0x74,0x2E,0x63,0x68,0x61,0x72,0x73,0x65,0x74,0x00
cepl_resourcesave_str_3: .byte 0x2D,0x00
cepl_resourcesave_str_4: .byte 0x45,0x6E,0x74,0x65,0x72,0x20,0x61,0x20,0x72,0x65,0x73,0x6F,0x75,0x72,0x63,0x65,0x20,0x6E,0x61,0x6D,0x65,0x2E,0x00
cepl_resourcesave_str_5: .byte 0x46,0x69,0x65,0x6C,0x64,0x20,0x66,0x75,0x6C,0x6C,0x2E,0x20,0x49,0x6E,0x70,0x75,0x74,0x20,0x77,0x61,0x73,0x20,0x6E,0x6F,0x74,0x20,0x69,0x6E,0x73,0x65,0x72,0x74,0x65,0x64,0x2E,0x00
cepl_resourcesave_str_6: .byte 0x55,0x73,0x65,0x20,0x6F,0x6E,0x65,0x20,0x6C,0x69,0x6E,0x65,0x20,0x6F,0x66,0x20,0x55,0x54,0x46,0x2D,0x38,0x20,0x74,0x65,0x78,0x74,0x2E,0x00
cepl_resourcesave_str_7: .byte 0x45,0x61,0x63,0x68,0x20,0x73,0x75,0x62,0x6A,0x65,0x63,0x74,0x20,0x63,0x61,0x6E,0x20,0x63,0x6F,0x6E,0x74,0x61,0x69,0x6E,0x20,0x61,0x74,0x20,0x6D,0x6F,0x73,0x74,0x20,0x31,0x32,0x38,0x20,0x55,0x54,0x46,0x2D,0x38,0x20,0x62,0x79,0x74,0x65,0x73,0x2E,0x00
cepl_resourcesave_str_8: .byte 0x44,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x20,0x20,0x20,0x00
cepl_resourcesave_str_9: .byte 0x20,0x2F,0x20,0x31,0x32,0x38,0x20,0x62,0x79,0x74,0x65,0x73,0x00
cepl_resourcesave_str_10: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x73,0x20,0x20,0x20,0x20,0x20,0x20,0x00
cepl_resourcesave_str_11: .byte 0x20,0x2F,0x20,0x32,0x34,0x38,0x20,0x62,0x79,0x74,0x65,0x73,0x00
cepl_resourcesave_str_12: .byte 0x4E,0x61,0x6D,0x65,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
cepl_resourcesave_str_13: .byte 0x20,0x2F,0x20,0x31,0x36,0x30,0x20,0x62,0x79,0x74,0x65,0x73,0x00
cepl_resourcesave_str_14: .byte 0x43,0x65,0x50,0x72,0x55,0x67,0x6E,0x61,0x20,0x20,0x2F,0x20,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x20,0x53,0x41,0x56,0x45,0x00
cepl_resourcesave_str_15: .byte 0x43,0x65,0x50,0x72,0x55,0x67,0x6E,0x61,0x20,0x20,0x2F,0x20,0x20,0x53,0x41,0x56,0x45,0x20,0x41,0x53,0x20,0x4E,0x45,0x57,0x20,0x52,0x45,0x53,0x4F,0x55,0x52,0x43,0x45,0x00
cepl_resourcesave_str_16: .byte 0x44,0x65,0x73,0x63,0x72,0x69,0x70,0x74,0x69,0x6F,0x6E,0x20,0x28,0x6F,0x70,0x74,0x69,0x6F,0x6E,0x61,0x6C,0x29,0x00
cepl_resourcesave_str_17: .byte 0x53,0x75,0x62,0x6A,0x65,0x63,0x74,0x73,0x20,0x28,0x6F,0x70,0x74,0x69,0x6F,0x6E,0x61,0x6C,0x2C,0x20,0x73,0x65,0x70,0x61,0x72,0x61,0x74,0x65,0x64,0x20,0x62,0x79,0x20,0x63,0x6F,0x6D,0x6D,0x61,0x73,0x29,0x00
cepl_resourcesave_str_18: .byte 0x4E,0x61,0x6D,0x65,0x20,0x28,0x72,0x65,0x71,0x75,0x69,0x72,0x65,0x64,0x29,0x00
cepl_resourcesave_str_19: .byte 0x54,0x79,0x70,0x65,0x00
cepl_resourcesave_str_20: .byte 0x45,0x6E,0x63,0x6F,0x64,0x69,0x6E,0x67,0x00
cepl_resourcesave_str_21: .byte 0x53,0x69,0x7A,0x65,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
cepl_resourcesave_str_22: .byte 0x20,0x62,0x79,0x74,0x65,0x73,0x00
cepl_resourcesave_str_23: .byte 0x52,0x65,0x6C,0x61,0x74,0x69,0x6F,0x6E,0x73,0x20,0x20,0x20,0x00
cepl_resourcesave_str_24: .byte 0x00
cepl_resourcesave_str_25: .byte 0x45,0x6E,0x74,0x65,0x72,0x2F,0x54,0x61,0x62,0x20,0x4E,0x65,0x78,0x74,0x20,0x20,0x20,0x20,0x53,0x68,0x69,0x66,0x74,0x2B,0x54,0x61,0x62,0x20,0x50,0x72,0x65,0x76,0x69,0x6F,0x75,0x73,0x20,0x20,0x20,0x20,0x46,0x32,0x20,0x53,0x61,0x76,0x65,0x20,0x20,0x20,0x20,0x45,0x73,0x63,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x00
; ---- language scalar data ----
cepl_resourcesave_data_nrel: .word 0
cepl_resourcesave_data_nmeta: .word 0
cepl_resourcesave_data_st: .word 0
cepl_resourcesave_data_ui_status: .word 0
cepl_resourcesave_data_config_err: .word 0
cepl_resourcesave_data_last: .word 0
cepl_resourcesave_data_clean: .word 0
cepl_resourcesave_data_fh: .word 0
cepl_resourcesave_data_rid: .word 0,0
cepl_resourcesave_data_parent: .word 0,0
cepl_resourcesave_data_size: .word 0,0
cepl_resourcesave_data_writing: .word 0
cepl_resourcesave_data_sent: .word 0,0
cepl_resourcesave_data_ep: .word 0
cepl_resourcesave_data_op: .word 0
cepl_resourcesave_data_len: .word 0
cepl_resourcesave_data_io: .word 0
cepl_resourcesave_data_active: .word 0
cepl_resourcesave_data_width: .word 0
cepl_resourcesave_data_ready: .word 0
cepl_resourcesave_data_notice: .word 0
cepl_resourcesave_data_action: .word 0
cepl_resourcesave_data_copymode: .word 0
cepl_resourcesave_data_number: .word 0,0
cepl_resourcesave_data_number_arg: .word 0,0
cepl_resourcesave_data_digit: .word 0
cepl_resourcesave_data_numpos: .word 0
cepl_resourcesave_data_place: .word 0,0
cepl_resourcesave_data_numberlen: .word 0
cepl_resourcesave_data_digit_active: .word 0
cepl_resourcesave_data_show_digits: .word 0
; ---- language arrays ----
cepl_resourcesave_array_events: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_mime: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_charset: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_description: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_subjects: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_filename: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_oldname: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_olddesc: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_oldsub: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_targets: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_types: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_mkeys: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_mvalues: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_tmp: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_kbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_vbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_counter: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_suffix: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_sizeline: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_relline: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_numbuf: .byte 0,0,0,0,0,0,0,0,0,0,0
cepl_resourcesave_array_decimal_places: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
