cepl_search_fn_query:
    ADD A3,#-36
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
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    LEA A0,cepl_search_data_pending
    MOV R0,[A0]
    JZ R0,cepl_search_if_end_7
    MOV R0,#256
    JMP cepl_search_fn_query_return_0
cepl_search_if_end_7:
    MOV R0,[A3+12]
    JZ R0,cepl_search_eq_zero_true_9
    JMP cepl_search_if_end_8
cepl_search_eq_zero_true_9:
    MOV R0,#257
    JMP cepl_search_fn_query_return_0
cepl_search_if_end_8:
    MOV R0,#60
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_search_if_end_10
    MOV R0,#257
    JMP cepl_search_fn_query_return_0
cepl_search_if_end_10:
    LEA A0,cepl_search_array_exprbuf
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#249
    JZ R3,cepl_search_text_copy_trunc_14
cepl_search_text_copy_11:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_search_text_copy_last_12
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_search_text_copy_fit_13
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
    JMP cepl_search_text_copy_11
cepl_search_text_copy_last_12:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_search_text_copy_fit_13
    JMP cepl_search_text_copy_trunc_14
cepl_search_text_copy_fit_13:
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
    JMP cepl_search_text_copy_done_15
cepl_search_text_copy_trunc_14:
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
cepl_search_text_copy_done_15:
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_search_if_end_16
    MOV R0,#257
    JMP cepl_search_fn_query_return_0
cepl_search_if_end_16:
    LEA A0,cepl_search_array_tx
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A3+12]
    MOV [A0],R0
    LEA A0,cepl_search_array_exprbuf
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
cepl_search_while_begin_17:
    MOV R0,[A3+32]
    JZ R0,cepl_search_while_end_18
    MOV R0,[A3+28]
    MOV R1,#248
    SUB R0,R1
    JZ R0,cepl_search_eq_true_20
    JMP cepl_search_if_end_19
cepl_search_eq_true_20:
    MOV R0,#257
    JMP cepl_search_fn_query_return_0
cepl_search_if_end_19:
    MOV R0,[A3+28]
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#7
    MOV [A0],R0
    LEA A0,cepl_search_array_tx
    MOV R1,[A3+24]
    ADD A0,R1
    MOV R0,[A3+32]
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
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    JMP cepl_search_while_begin_17
cepl_search_while_end_18:
    MOV R0,[A3+28]
    JZ R0,cepl_search_eq_zero_true_22
    JMP cepl_search_if_end_21
cepl_search_eq_zero_true_22:
    MOV R0,#257
    JMP cepl_search_fn_query_return_0
cepl_search_if_end_21:
    LEA A0,cepl_search_data_nextid
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_search_data_nextid
    MOV R0,[A0]
    JZ R0,cepl_search_eq_zero_true_24
    JMP cepl_search_if_end_23
cepl_search_eq_zero_true_24:
    MOV R0,#1
    LEA A1,cepl_search_data_nextid
    MOV [A1],R0
cepl_search_if_end_23:
    LEA A0,cepl_search_array_tx
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    LEA A1,cepl_search_data_nextid
    MOV R0,[A1]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#2
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#12
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#7
    MOV [A0],R0
    MOV R0,#10
    MOV R1,#34
    MOV R2,[A3+28]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_search_event_bounded_25
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_search_event_done_26
cepl_search_event_bounded_25:
    LEA A0,cepl_search_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_search_abi_after_27
    JMP A1
cepl_search_abi_after_27:
cepl_search_event_done_26:
    MOV [A3+16],R2
    MOV R0,[A3+16]
    JZ R0,cepl_search_if_end_28
    MOV R0,#258
    JMP cepl_search_fn_query_return_0
cepl_search_if_end_28:
    MOV R0,#1
    LEA A1,cepl_search_data_pending
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_search_data_pendingafter
    MOV [A1],A0
    MOV R0,[A3+12]
    LEA A1,cepl_search_data_pendinglimit
    MOV [A1],R0
    MOV R0,#65535
    LEA A1,cepl_search_data_laststatus
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_search_data_lastcount
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_search_data_lastnext
    MOV [A1],A0
    MOV R0,#0
cepl_search_fn_query_return_0:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_search_fn_accept:
    ADD A3,#-68
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#60
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+64],R0
    LEA A0,cepl_search_data_pending
    MOV R0,[A0]
    JZ R0,cepl_search_eq_zero_true_30
    JMP cepl_search_if_end_29
cepl_search_eq_zero_true_30:
    MOV R0,#0
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_29:
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_search_if_end_31
    MOV R0,#0
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_31:
    MOV R0,[A3+12]
    MOV R1,#128
    SUB R0,R1
    JZ R0,cepl_search_if_end_32
    MOV R0,#0
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_32:
    MOV R0,[A3+16]
    MOV R1,#4
    LT R0,R1
    JZ R0,cepl_search_if_end_33
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_33:
    MOV R0,#255
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_search_if_end_34
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_34:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV R0,[A3+32]
    MOV R1,#34
    SUB R0,R1
    JZ R0,cepl_search_if_end_35
    MOV R0,#0
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_35:
    MOV R0,[A3+28]
    LEA A1,cepl_search_data_nextid
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_search_if_end_36
    MOV R0,#0
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_36:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+36],R0
    MOV R0,[A3+36]
    JZ R0,cepl_search_if_end_37
    MOV R0,[A3+16]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_search_if_end_38
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_38:
    MOV R0,[A3+36]
    LEA A1,cepl_search_data_laststatus
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_search_data_pending
    MOV [A1],R0
    MOV R0,#1
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_37:
    MOV R0,[A3+16]
    MOV R1,#9
    LT R0,R1
    JZ R0,cepl_search_if_end_39
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_39:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+40],R0
    LEA A0,cepl_search_data_pendinglimit
    MOV R0,[A0]
    MOV R1,[A3+40]
    LT R0,R1
    JZ R0,cepl_search_if_end_40
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_40:
    MOV R0,[A3+40]
    MOV [A3+44],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,R0
    ADD R0,R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,#9
    MOV [A0],R0
    MOV R0,[A3+44]
    MOV R1,[A3+16]
    SUB R0,R1
    JZ R0,cepl_search_if_end_41
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_41:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#5
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#52
    MOV [A0],A1
    LEA A1,cepl_search_data_pendingafter
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#9
    MOV [A1],A0
cepl_search_while_begin_42:
    MOV R0,[A3+48]
    MOV R1,[A3+40]
    LT R0,R1
    JZ R0,cepl_search_while_end_43
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#60
    MOV [A0],A1
    MOV R0,[A3+56]
    MOV R1,[A3+58]
    MOV R2,[A3+60]
    MOV R3,[A3+62]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_search_u32_lt_heq_45
    LT R1,R3
    MOV R0,R1
    JMP cepl_search_u32_lt_done_46
cepl_search_u32_lt_heq_45:
    MOV R2,[A3+60]
    MOV R3,[A3+62]
    LT R0,R2
cepl_search_u32_lt_done_46:
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_search_if_end_44
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_44:
    MOV A1,A3
    ADD A1,#60
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#4
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#48
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_search_while_begin_42
cepl_search_while_end_43:
    MOV R0,[A3+52]
    MOV R1,[A3+54]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_search_u32_eq_zero_48
    MOV R0,#1
    JMP cepl_search_u32_eq_done_49
cepl_search_u32_eq_zero_48:
    MOV R0,#0
cepl_search_u32_eq_done_49:
    JZ R0,cepl_search_if_end_47
    MOV R0,[A3+40]
    LEA A1,cepl_search_data_pendinglimit
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_search_if_end_50
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_50:
    MOV R0,[A3+52]
    MOV R1,[A3+54]
    MOV R2,[A3+56]
    MOV R3,[A3+58]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_search_u32_eq_zero_52
    MOV R0,#1
    JMP cepl_search_u32_eq_done_53
cepl_search_u32_eq_zero_52:
    MOV R0,#0
cepl_search_u32_eq_done_53:
    JZ R0,cepl_search_if_end_51
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_51:
    MOV R0,[A3+52]
    MOV R1,[A3+54]
    MOV R2,#65535
    MOV R3,#65535
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_search_u32_eq_zero_55
    MOV R0,#0
    JMP cepl_search_u32_eq_done_56
cepl_search_u32_eq_zero_55:
    MOV R0,#1
cepl_search_u32_eq_done_56:
    JZ R0,cepl_search_if_end_54
    MOV R0,#2
    JMP cepl_search_fn_accept_return_1
cepl_search_if_end_54:
cepl_search_if_end_47:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    LEA A0,cepl_search_array_rx
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R2,#0
cepl_search_count_begin_57:
    MOV R0,R2
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_search_count_end_58
    MOV [A3+48],R2
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+64],R0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R0,[A3+64]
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
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV R2,[A3+48]
    ADD R2,#1
    JMP cepl_search_count_begin_57
cepl_search_count_end_58:
    MOV [A3+48],R2
    MOV R0,[A3+40]
    LEA A1,cepl_search_data_lastcount
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#52
    MOV A0,[A1]
    LEA A1,cepl_search_data_lastnext
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_search_data_laststatus
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_search_data_pending
    MOV [A1],R0
    MOV R0,#1
cepl_search_fn_accept_return_1:
    MOV A2,[A3]
    ADD A3,#68
    RET A2
cepl_search_fn_status_get:
    LEA A0,cepl_search_data_laststatus
    MOV R0,[A0]
cepl_search_fn_status_get_return_2:
    RET A2
cepl_search_fn_inflight_get:
    LEA A0,cepl_search_data_pending
    MOV R0,[A0]
cepl_search_fn_inflight_get_return_3:
    RET A2
cepl_search_fn_count_get:
    LEA A0,cepl_search_data_lastcount
    MOV R0,[A0]
cepl_search_fn_count_get_return_4:
    RET A2
cepl_search_fn_next_get:
    LEA A1,cepl_search_data_lastnext
    MOV A0,[A1]
cepl_search_fn_next_get_return_5:
    RET A2
cepl_search_fn_id_get:
    ADD A3,#-20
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
    MOV R0,[A3+4]
    LEA A1,cepl_search_data_lastcount
    MOV R1,[A1]
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    MOV R0,R1
    JZ R0,cepl_search_if_end_59
    MOV A0,#0
    JMP cepl_search_fn_id_get_return_6
cepl_search_if_end_59:
    MOV R0,[A3+4]
    MOV [A3+12],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,R0
    ADD R0,R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#9
    MOV [A0],R0
    LEA A0,cepl_search_array_rx
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R1,[A3+12]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_search_addr_u16_low_60
    ADD A0,R1
    JMP cepl_search_addr_u16_done_61
cepl_search_addr_u16_low_60:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_search_addr_u16_done_61:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#16
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
cepl_search_fn_id_get_return_6:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
; ---- language scalar data ----
cepl_search_data_nextid: .word 0
cepl_search_data_pending: .word 0
cepl_search_data_pendingafter: .word 0,0
cepl_search_data_pendinglimit: .word 0
cepl_search_data_laststatus: .word 65535
cepl_search_data_lastcount: .word 0
cepl_search_data_lastnext: .word 0,0
; ---- language arrays ----
cepl_search_array_tx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_search_array_rx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_search_array_exprbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
