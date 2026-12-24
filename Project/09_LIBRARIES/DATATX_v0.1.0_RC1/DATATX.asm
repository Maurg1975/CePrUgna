cepl_datatx_fn_reset:
    MOV R0,#0
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_datatx_data_transfer
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_datatx_data_size
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_datatx_data_next
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_datatx_data_acked
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_datatx_data_highwater
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_datatx_data_expected_crc
    MOV [A1],A0
    MOV A0,#4294967295
    LEA A1,cepl_datatx_data_crc_state
    MOV [A1],A0
    MOV R0,#65535
    LEA A1,cepl_datatx_data_last_remote
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_datatx_data_resumes
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_datatx_data_committed
    MOV [A1],R0
cepl_datatx_fn_reset_return_0:
    RET A2
cepl_datatx_fn_is_active:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_18
    JMP cepl_datatx_if_end_17
cepl_datatx_eq_true_18:
    MOV R0,#1
    JMP cepl_datatx_fn_is_active_return_1
cepl_datatx_if_end_17:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_20
    JMP cepl_datatx_if_end_19
cepl_datatx_eq_true_20:
    MOV R0,#1
    JMP cepl_datatx_fn_is_active_return_1
cepl_datatx_if_end_19:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_22
    JMP cepl_datatx_if_end_21
cepl_datatx_eq_true_22:
    MOV R0,#1
    JMP cepl_datatx_fn_is_active_return_1
cepl_datatx_if_end_21:
    MOV R0,#0
cepl_datatx_fn_is_active_return_1:
    RET A2
cepl_datatx_fn_begin:
    ADD A3,#-28
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A1
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+24],R0
    CALL A2,cepl_datatx_fn_is_active
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_datatx_if_end_23
    MOV R0,#258
    JMP cepl_datatx_fn_begin_return_2
cepl_datatx_if_end_23:
    MOV R0,[A3+4]
    JZ R0,cepl_datatx_eq_zero_true_25
    JMP cepl_datatx_if_end_24
cepl_datatx_eq_zero_true_25:
    MOV R0,#259
    JMP cepl_datatx_fn_begin_return_2
cepl_datatx_if_end_24:
    LEA A0,cepl_datatx_array_tx
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A3+4]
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
    MOV R0,#4
    MOV R1,#1
    MOV R2,#6
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_datatx_event_bounded_26
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_datatx_event_done_27
cepl_datatx_event_bounded_26:
    LEA A0,cepl_datatx_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_datatx_abi_after_28
    JMP A1
cepl_datatx_abi_after_28:
cepl_datatx_event_done_27:
    MOV [A3+24],R2
    MOV R0,[A3+24]
    JZ R0,cepl_datatx_if_end_29
    MOV R0,[A3+24]
    JMP cepl_datatx_fn_begin_return_2
cepl_datatx_if_end_29:
    MOV R0,[A3+4]
    LEA A1,cepl_datatx_data_transfer
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_size
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_expected_crc
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_datatx_data_next
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_datatx_data_acked
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_datatx_data_highwater
    MOV [A1],A0
    MOV R0,#65535
    LEA A1,cepl_datatx_data_last_remote
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_datatx_data_resumes
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_datatx_data_committed
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
    MOV R0,#0
cepl_datatx_fn_begin_return_2:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_datatx_fn_chunk:
    ADD A3,#-44
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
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
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#6
    MOV [A3+32],R0
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#0
    MOV [A3+40],R0
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_30
    MOV R0,#258
    JMP cepl_datatx_fn_chunk_return_3
cepl_datatx_if_end_30:
    MOV R0,[A3+8]
    JZ R0,cepl_datatx_eq_zero_true_32
    JMP cepl_datatx_if_end_31
cepl_datatx_eq_zero_true_32:
    MOV R0,#261
    JMP cepl_datatx_fn_chunk_return_3
cepl_datatx_if_end_31:
    MOV R0,#249
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_datatx_if_end_33
    MOV R0,#261
    JMP cepl_datatx_fn_chunk_return_3
cepl_datatx_if_end_33:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_datatx_u32_eq_zero_35
    MOV R0,#0
    JMP cepl_datatx_u32_eq_done_36
cepl_datatx_u32_eq_zero_35:
    MOV R0,#1
cepl_datatx_u32_eq_done_36:
    JZ R0,cepl_datatx_if_end_34
    MOV R0,#260
    JMP cepl_datatx_fn_chunk_return_3
cepl_datatx_if_end_34:
    LEA A1,cepl_datatx_data_size
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    ADD A3,#-4
    LEA A1,cepl_datatx_data_next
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_datatx_addr_u16_low_37
    ADD A0,R1
    JMP cepl_datatx_addr_u16_done_38
cepl_datatx_addr_u16_low_37:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_datatx_addr_u16_done_38:
    MOV [A1],A0
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_datatx_u32_lt_heq_40
    LT R1,R3
    MOV R0,R1
    JMP cepl_datatx_u32_lt_done_41
cepl_datatx_u32_lt_heq_40:
    MOV R2,[A3+16]
    MOV R3,[A3+18]
    LT R0,R2
cepl_datatx_u32_lt_done_41:
    JZ R0,cepl_datatx_if_end_39
    MOV R0,#262
    JMP cepl_datatx_fn_chunk_return_3
cepl_datatx_if_end_39:
    LEA A0,cepl_datatx_array_tx
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_transfer
    MOV R0,[A1]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#2
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_datatx_data_next
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
cepl_datatx_while_begin_42:
    MOV R0,[A3+28]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_datatx_while_end_43
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+36],R0
    LEA A0,cepl_datatx_array_tx
    MOV R1,[A3+32]
    ADD A0,R1
    MOV R0,[A3+36]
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
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_datatx_while_begin_42
cepl_datatx_while_end_43:
    MOV R0,#4
    MOV R1,#2
    MOV R2,[A3+32]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_datatx_event_bounded_44
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_datatx_event_done_45
cepl_datatx_event_bounded_44:
    LEA A0,cepl_datatx_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_datatx_abi_after_46
    JMP A1
cepl_datatx_abi_after_46:
cepl_datatx_event_done_45:
    MOV [A3+40],R2
    MOV R0,[A3+40]
    JZ R0,cepl_datatx_if_end_47
    MOV R0,[A3+40]
    JMP cepl_datatx_fn_chunk_return_3
cepl_datatx_if_end_47:
    LEA A0,cepl_datatx_data_next
    ADD A3,#-4
    MOV R1,[A3+20]
    MOV R2,[A3+22]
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
    LEA A0,cepl_datatx_data_highwater
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_datatx_data_next
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_datatx_u32_lt_heq_49
    LT R1,R3
    MOV R0,R1
    JMP cepl_datatx_u32_lt_done_50
cepl_datatx_u32_lt_heq_49:
    LEA A1,cepl_datatx_data_next
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_datatx_u32_lt_done_50:
    JZ R0,cepl_datatx_if_end_48
    LEA A1,cepl_datatx_data_next
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_highwater
    MOV [A1],A0
cepl_datatx_if_end_48:
    MOV R0,#0
cepl_datatx_fn_chunk_return_3:
    MOV A2,[A3]
    ADD A3,#44
    RET A2
cepl_datatx_fn_commit:
    ADD A3,#-12
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_51
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_52
    MOV R0,#258
    JMP cepl_datatx_fn_commit_return_4
cepl_datatx_if_end_52:
cepl_datatx_if_end_51:
    LEA A0,cepl_datatx_data_next
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A1,cepl_datatx_data_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_datatx_u32_eq_zero_54
    MOV R0,#1
    JMP cepl_datatx_u32_eq_done_55
cepl_datatx_u32_eq_zero_54:
    MOV R0,#0
cepl_datatx_u32_eq_done_55:
    JZ R0,cepl_datatx_if_end_53
    MOV R0,#262
    JMP cepl_datatx_fn_commit_return_4
cepl_datatx_if_end_53:
    LEA A0,cepl_datatx_array_tx
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_transfer
    MOV R0,[A1]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#2
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_datatx_data_expected_crc
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,#4
    MOV R1,#3
    MOV R2,#6
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_datatx_event_bounded_56
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_datatx_event_done_57
cepl_datatx_event_bounded_56:
    LEA A0,cepl_datatx_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_datatx_abi_after_58
    JMP A1
cepl_datatx_abi_after_58:
cepl_datatx_event_done_57:
    MOV [A3+8],R2
    MOV R0,[A3+8]
    JZ R0,cepl_datatx_if_end_59
    MOV R0,[A3+8]
    JMP cepl_datatx_fn_commit_return_4
cepl_datatx_if_end_59:
    MOV R0,#1
    LEA A1,cepl_datatx_data_committed
    MOV [A1],R0
    MOV R0,#3
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
    MOV R0,#0
cepl_datatx_fn_commit_return_4:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_datatx_fn_abort:
    ADD A3,#-16
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    CALL A2,cepl_datatx_fn_is_active
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_datatx_eq_zero_true_61
    JMP cepl_datatx_if_end_60
cepl_datatx_eq_zero_true_61:
    MOV R0,#0
    JMP cepl_datatx_fn_abort_return_5
cepl_datatx_if_end_60:
    LEA A0,cepl_datatx_array_tx
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_transfer
    MOV R0,[A1]
    MOV [A0],R0
    MOV R0,#4
    MOV R1,#4
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_datatx_event_bounded_62
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_datatx_event_done_63
cepl_datatx_event_bounded_62:
    LEA A0,cepl_datatx_array_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_datatx_abi_after_64
    JMP A1
cepl_datatx_abi_after_64:
cepl_datatx_event_done_63:
    MOV [A3+12],R2
    MOV R0,[A3+12]
    JZ R0,cepl_datatx_if_end_65
    MOV R0,[A3+12]
    JMP cepl_datatx_fn_abort_return_5
cepl_datatx_if_end_65:
    MOV R0,#6
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
    MOV R0,#0
cepl_datatx_fn_abort_return_5:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_datatx_fn_decode:
    ADD A3,#-36
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV [A3+16],R2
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
    MOV R0,[A3+4]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_66
    MOV R0,#256
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_66:
    MOV R0,[A3+8]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_67
    MOV R0,#256
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_67:
    MOV R0,[A3+16]
    MOV R1,#7
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_68
    MOV R0,#257
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_68:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_datatx_u32_eq_zero_70
    MOV R0,#0
    JMP cepl_datatx_u32_eq_done_71
cepl_datatx_u32_eq_zero_70:
    MOV R0,#1
cepl_datatx_u32_eq_done_71:
    JZ R0,cepl_datatx_if_end_69
    MOV R0,#260
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_69:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+24]
    JZ R0,cepl_datatx_eq_zero_true_73
    JMP cepl_datatx_if_end_72
cepl_datatx_eq_zero_true_73:
    MOV R0,#259
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_72:
    CALL A2,cepl_datatx_fn_is_active
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_datatx_eq_zero_true_75
    JMP cepl_datatx_if_end_74
cepl_datatx_eq_zero_true_75:
    MOV R0,#256
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_74:
    MOV R0,[A3+24]
    LEA A1,cepl_datatx_data_transfer
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_76
    MOV R0,#256
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_76:
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#3
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#32
    MOV [A0],A1
    MOV R0,#7
    MOV R1,[A3+28]
    LT R0,R1
    JZ R0,cepl_datatx_if_end_77
    MOV R0,#263
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_77:
    MOV R0,[A3+28]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_79
    JMP cepl_datatx_if_end_78
cepl_datatx_eq_true_79:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_81
    JMP cepl_datatx_if_end_80
cepl_datatx_eq_true_81:
    MOV R0,#264
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_80:
    LEA A0,cepl_datatx_data_size
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+32]
    MOV R3,[A3+34]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_datatx_u32_lt_heq_83
    LT R1,R3
    MOV R0,R1
    JMP cepl_datatx_u32_lt_done_84
cepl_datatx_u32_lt_heq_83:
    MOV R2,[A3+32]
    MOV R3,[A3+34]
    LT R0,R2
cepl_datatx_u32_lt_done_84:
    JZ R0,cepl_datatx_if_end_82
    MOV R0,#262
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_82:
    LEA A0,cepl_datatx_data_highwater
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+32]
    MOV R3,[A3+34]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_datatx_u32_lt_heq_86
    LT R1,R3
    MOV R0,R1
    JMP cepl_datatx_u32_lt_done_87
cepl_datatx_u32_lt_heq_86:
    MOV R2,[A3+32]
    MOV R3,[A3+34]
    LT R0,R2
cepl_datatx_u32_lt_done_87:
    JZ R0,cepl_datatx_if_end_85
    MOV R0,#262
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_85:
    MOV R0,[A3+32]
    MOV R1,[A3+34]
    LEA A1,cepl_datatx_data_acked
    MOV R2,[A1]
    MOV R3,[A1+2]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_datatx_u32_lt_heq_89
    LT R1,R3
    MOV R0,R1
    JMP cepl_datatx_u32_lt_done_90
cepl_datatx_u32_lt_heq_89:
    LEA A1,cepl_datatx_data_acked
    MOV R2,[A1]
    MOV R3,[A1+2]
    LT R0,R2
cepl_datatx_u32_lt_done_90:
    JZ R0,cepl_datatx_if_end_88
    MOV R0,#262
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_88:
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_acked
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_next
    MOV [A1],A0
    MOV R0,#2
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
    MOV R0,#2
    LEA A1,cepl_datatx_data_last_remote
    MOV [A1],R0
    LEA A0,cepl_datatx_data_resumes
    MOV R0,[A0]
    MOV R1,#65535
    LT R0,R1
    JZ R0,cepl_datatx_if_end_91
    LEA A0,cepl_datatx_data_resumes
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_datatx_if_end_91:
    MOV R0,#0
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_78:
    MOV R0,[A3+28]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_93
    JMP cepl_datatx_if_end_92
cepl_datatx_eq_true_93:
    LEA A0,cepl_datatx_data_committed
    MOV R0,[A0]
    JZ R0,cepl_datatx_eq_zero_true_95
    JMP cepl_datatx_if_end_94
cepl_datatx_eq_zero_true_95:
    MOV R0,#264
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_94:
    MOV R0,[A3+32]
    MOV R1,[A3+34]
    LEA A1,cepl_datatx_data_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_datatx_u32_eq_zero_97
    MOV R0,#1
    JMP cepl_datatx_u32_eq_done_98
cepl_datatx_u32_eq_zero_97:
    MOV R0,#0
cepl_datatx_u32_eq_done_98:
    JZ R0,cepl_datatx_if_end_96
    MOV R0,#262
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_96:
    LEA A1,cepl_datatx_data_size
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_acked
    MOV [A1],A0
    LEA A1,cepl_datatx_data_size
    MOV A0,[A1]
    LEA A1,cepl_datatx_data_next
    MOV [A1],A0
    MOV R0,#4
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_datatx_data_last_remote
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_92:
    MOV R0,[A3+28]
    MOV R1,#5
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_100
    JMP cepl_datatx_if_end_99
cepl_datatx_eq_true_100:
    LEA A0,cepl_datatx_data_committed
    MOV R0,[A0]
    JZ R0,cepl_datatx_eq_zero_true_102
    JMP cepl_datatx_if_end_101
cepl_datatx_eq_zero_true_102:
    MOV R0,#264
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_101:
    MOV R0,[A3+32]
    MOV R1,[A3+34]
    LEA A1,cepl_datatx_data_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_datatx_u32_eq_zero_104
    MOV R0,#1
    JMP cepl_datatx_u32_eq_done_105
cepl_datatx_u32_eq_zero_104:
    MOV R0,#0
cepl_datatx_u32_eq_done_105:
    JZ R0,cepl_datatx_if_end_103
    MOV R0,#262
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_103:
    MOV R0,#5
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
    MOV R0,#5
    LEA A1,cepl_datatx_data_last_remote
    MOV [A1],R0
    MOV R0,#0
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_99:
    MOV R0,[A3+32]
    MOV R1,[A3+34]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_datatx_u32_eq_zero_107
    MOV R0,#1
    JMP cepl_datatx_u32_eq_done_108
cepl_datatx_u32_eq_zero_107:
    MOV R0,#0
cepl_datatx_u32_eq_done_108:
    JZ R0,cepl_datatx_if_end_106
    MOV R0,#262
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_106:
    MOV R0,[A3+28]
    JZ R0,cepl_datatx_eq_zero_true_111
    JMP cepl_datatx_if_else_109
cepl_datatx_eq_zero_true_111:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_112
    MOV R0,#264
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_112:
    MOV R0,#2
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
    JMP cepl_datatx_if_end_110
cepl_datatx_if_else_109:
    MOV R0,[A3+28]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_115
    JMP cepl_datatx_if_else_113
cepl_datatx_eq_true_115:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_116
    MOV R0,#264
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_116:
    JMP cepl_datatx_if_end_114
cepl_datatx_if_else_113:
    MOV R0,[A3+28]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_119
    JMP cepl_datatx_if_else_117
cepl_datatx_eq_true_119:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_datatx_if_end_120
    MOV R0,#264
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_120:
    JMP cepl_datatx_if_end_118
cepl_datatx_if_else_117:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_datatx_eq_true_122
    JMP cepl_datatx_if_end_121
cepl_datatx_eq_true_122:
    MOV R0,#264
    JMP cepl_datatx_fn_decode_return_6
cepl_datatx_if_end_121:
cepl_datatx_if_end_118:
cepl_datatx_if_end_114:
    MOV R0,#5
    LEA A1,cepl_datatx_data_phase
    MOV [A1],R0
cepl_datatx_if_end_110:
    MOV R0,[A3+28]
    LEA A1,cepl_datatx_data_last_remote
    MOV [A1],R0
    MOV R0,#0
cepl_datatx_fn_decode_return_6:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_datatx_fn_state:
    LEA A0,cepl_datatx_data_phase
    MOV R0,[A0]
cepl_datatx_fn_state_return_7:
    RET A2
cepl_datatx_fn_id:
    LEA A0,cepl_datatx_data_transfer
    MOV R0,[A0]
cepl_datatx_fn_id_return_8:
    RET A2
cepl_datatx_fn_total:
    LEA A1,cepl_datatx_data_size
    MOV A0,[A1]
cepl_datatx_fn_total_return_9:
    RET A2
cepl_datatx_fn_offset:
    LEA A1,cepl_datatx_data_next
    MOV A0,[A1]
cepl_datatx_fn_offset_return_10:
    RET A2
cepl_datatx_fn_confirmed:
    LEA A1,cepl_datatx_data_acked
    MOV A0,[A1]
cepl_datatx_fn_confirmed_return_11:
    RET A2
cepl_datatx_fn_remote:
    LEA A0,cepl_datatx_data_last_remote
    MOV R0,[A0]
cepl_datatx_fn_remote_return_12:
    RET A2
cepl_datatx_fn_retries:
    LEA A0,cepl_datatx_data_resumes
    MOV R0,[A0]
cepl_datatx_fn_retries_return_13:
    RET A2
cepl_datatx_fn_crcreset:
    MOV A0,#4294967295
    LEA A1,cepl_datatx_data_crc_state
    MOV [A1],A0
cepl_datatx_fn_crcreset_return_14:
    RET A2
cepl_datatx_fn_crcupdate:
    ADD A3,#-36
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
    MOV R0,[A3+8]
    JZ R0,cepl_datatx_if_end_123
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_datatx_u32_eq_zero_125
    MOV R0,#0
    JMP cepl_datatx_u32_eq_done_126
cepl_datatx_u32_eq_zero_125:
    MOV R0,#1
cepl_datatx_u32_eq_done_126:
    JZ R0,cepl_datatx_if_end_124
    MOV R0,#260
    JMP cepl_datatx_fn_crcupdate_return_15
cepl_datatx_if_end_124:
cepl_datatx_if_end_123:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
cepl_datatx_while_begin_127:
    MOV R0,[A3+16]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_datatx_while_end_128
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R1,[A3+24]
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    ADD A0,R1
    MOV [A1],A0
    LEA A0,cepl_datatx_data_crc_state
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,[A3+28]
    MOV R3,[A3+30]
    ADD A3,#-4
    MOV [A3],R1
    MOV [A3+2],R3
    MOV R1,R0
    NAND R1,R2
    NAND R0,R1
    NAND R2,R1
    NAND R0,R2
    MOV R1,[A3]
    MOV R2,[A3+2]
    MOV R3,R1
    NAND R3,R2
    NAND R1,R3
    NAND R2,R3
    NAND R1,R2
    ADD A3,#4
    LEA A0,cepl_datatx_data_crc_state
    MOV [A0],R0
    MOV [A0+2],R1
    MOV R2,#0
cepl_datatx_count_begin_129:
    MOV R0,R2
    MOV R1,#8
    LT R0,R1
    JZ R0,cepl_datatx_count_end_130
    MOV [A3+20],R2
    LEA A1,cepl_datatx_data_crc_state
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R0,[A3+32]
    MOV R1,[A3+34]
    MOV R2,#1
    MOV R3,#0
    NAND R0,R2
    NAND R0,R0
    NAND R1,R3
    NAND R1,R1
    MOV [A3+32],R0
    MOV [A3+34],R1
    LEA A0,cepl_datatx_data_crc_state
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,R1
    SHR R1
    MOV R3,R1
    ADD R3,R3
    SUB R2,R3
    SHR R0
    JZ R2,cepl_datatx_u32_shr_no_carry_131
    ADD R0,#0x8000
cepl_datatx_u32_shr_no_carry_131:
    LEA A0,cepl_datatx_data_crc_state
    MOV [A0],R0
    MOV [A0+2],R1
    MOV R0,[A3+32]
    MOV R1,[A3+34]
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_datatx_if_end_133
    LEA A0,cepl_datatx_data_crc_state
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#33568
    MOV R3,#60856
    ADD A3,#-4
    MOV [A3],R1
    MOV [A3+2],R3
    MOV R1,R0
    NAND R1,R2
    NAND R0,R1
    NAND R2,R1
    NAND R0,R2
    MOV R1,[A3]
    MOV R2,[A3+2]
    MOV R3,R1
    NAND R3,R2
    NAND R1,R3
    NAND R2,R3
    NAND R1,R2
    ADD A3,#4
    LEA A0,cepl_datatx_data_crc_state
    MOV [A0],R0
    MOV [A0+2],R1
cepl_datatx_if_end_133:
    MOV R2,[A3+20]
    ADD R2,#1
    JMP cepl_datatx_count_begin_129
cepl_datatx_count_end_130:
    MOV [A3+20],R2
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
    JMP cepl_datatx_while_begin_127
cepl_datatx_while_end_128:
    MOV R0,#0
cepl_datatx_fn_crcupdate_return_15:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_datatx_fn_crc:
    ADD A3,#-4
    MOV A0,#0
    MOV A1,A3
    MOV [A1],A0
    LEA A1,cepl_datatx_data_crc_state
    MOV A0,[A1]
    MOV A1,A3
    MOV [A1],A0
    MOV R0,[A3]
    MOV R1,[A3+2]
    MOV R2,#65535
    MOV R3,#65535
    ADD A3,#-4
    MOV [A3],R1
    MOV [A3+2],R3
    MOV R1,R0
    NAND R1,R2
    NAND R0,R1
    NAND R2,R1
    NAND R0,R2
    MOV R1,[A3]
    MOV R2,[A3+2]
    MOV R3,R1
    NAND R3,R2
    NAND R1,R3
    NAND R2,R3
    NAND R1,R2
    ADD A3,#4
    MOV [A3],R0
    MOV [A3+2],R1
    MOV A1,A3
    MOV A0,[A1]
cepl_datatx_fn_crc_return_16:
    ADD A3,#4
    RET A2
; ---- language scalar data ----
cepl_datatx_data_phase: .word 0
cepl_datatx_data_transfer: .word 0
cepl_datatx_data_size: .word 0,0
cepl_datatx_data_next: .word 0,0
cepl_datatx_data_acked: .word 0,0
cepl_datatx_data_highwater: .word 0,0
cepl_datatx_data_expected_crc: .word 0,0
cepl_datatx_data_crc_state: .word 65535,65535
cepl_datatx_data_last_remote: .word 65535
cepl_datatx_data_resumes: .word 0
cepl_datatx_data_committed: .word 0
; ---- language arrays ----
cepl_datatx_array_tx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
