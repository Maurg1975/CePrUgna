cepl_build_fn_reset:
    MOV A0,#0
    LEA A1,cepl_build_data_project_id
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_build_data_source_mode
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_build_data_use_catalog
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_build_data_product
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_build_data_attached
    MOV [A1],R0
cepl_build_fn_reset_return_0:
    RET A2
cepl_build_fn_project:
    ADD A3,#-8
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,cepl_build_data_project_id
    MOV [A1],A0
cepl_build_fn_project_return_1:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_build_fn_mode:
    ADD A3,#-4
    MOV [A3],R0
    LEA A0,cepl_build_array_build_tx
    MOV R0,[A3]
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
    LEA A0,cepl_build_array_build_tx
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_build_data_source_mode
    MOV [A1],R0
cepl_build_fn_mode_return_2:
    ADD A3,#4
    RET A2
cepl_build_fn_catalog:
    ADD A3,#-4
    MOV [A3],R0
    LEA A0,cepl_build_array_build_tx
    MOV R0,[A3]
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
    LEA A0,cepl_build_array_build_tx
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_build_data_use_catalog
    MOV [A1],R0
cepl_build_fn_catalog_return_3:
    ADD A3,#4
    RET A2
cepl_build_fn_output:
    ADD A3,#-4
    MOV [A3],R0
    LEA A0,cepl_build_array_build_tx
    MOV R0,[A3]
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
    LEA A0,cepl_build_array_build_tx
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_build_data_product
    MOV [A1],R0
cepl_build_fn_output_return_4:
    ADD A3,#4
    RET A2
cepl_build_fn_attach:
    ADD A3,#-16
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
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_build_u32_eq_zero_16
    MOV R0,#0
    JMP cepl_build_u32_eq_done_17
cepl_build_u32_eq_zero_16:
    MOV R0,#1
cepl_build_u32_eq_done_17:
    JZ R0,cepl_build_if_end_15
    MOV R0,#1
    JMP cepl_build_fn_attach_return_5
cepl_build_if_end_15:
cepl_build_while_begin_18:
    MOV R0,[A3+8]
    LEA A1,cepl_build_data_attached
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_build_while_end_19
    LEA A0,cepl_build_array_lib_ids
    MOV R1,[A3+8]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#12
    MOV [A0],A1
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,[A3+12]
    MOV R3,[A3+14]
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_build_u32_eq_zero_21
    MOV R0,#0
    JMP cepl_build_u32_eq_done_22
cepl_build_u32_eq_zero_21:
    MOV R0,#1
cepl_build_u32_eq_done_22:
    JZ R0,cepl_build_if_end_20
    MOV R0,#2
    JMP cepl_build_fn_attach_return_5
cepl_build_if_end_20:
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_build_while_begin_18
cepl_build_while_end_19:
    LEA A0,cepl_build_data_attached
    MOV R0,[A0]
    MOV R1,#60
    SUB R0,R1
    JZ R0,cepl_build_eq_true_24
    JMP cepl_build_if_end_23
cepl_build_eq_true_24:
    MOV R0,#3
    JMP cepl_build_fn_attach_return_5
cepl_build_if_end_23:
    LEA A0,cepl_build_array_lib_ids
    LEA A1,cepl_build_data_attached
    MOV R1,[A1]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_build_data_attached
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,#0
cepl_build_fn_attach_return_5:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_build_fn_pop:
    LEA A0,cepl_build_data_attached
    MOV R0,[A0]
    JZ R0,cepl_build_if_end_25
    LEA A0,cepl_build_data_attached
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
cepl_build_if_end_25:
cepl_build_fn_pop_return_6:
    RET A2
cepl_build_fn_count:
    LEA A0,cepl_build_data_attached
    MOV R0,[A0]
cepl_build_fn_count_return_7:
    RET A2
cepl_build_fn_last_lib:
    ADD A3,#-8
    MOV R0,#0
    MOV [A3],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    LEA A0,cepl_build_data_attached
    MOV R0,[A0]
    JZ R0,cepl_build_if_end_26
    LEA A0,cepl_build_data_attached
    MOV R0,[A0]
    MOV [A3],R0
    MOV A0,A3
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,cepl_build_array_lib_ids
    MOV R1,[A3]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#4
    MOV [A0],A1
cepl_build_if_end_26:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
cepl_build_fn_last_lib_return_8:
    ADD A3,#8
    RET A2
cepl_build_fn_last_kind:
    LEA A0,cepl_build_data_result_kind
    MOV R0,[A0]
cepl_build_fn_last_kind_return_9:
    RET A2
cepl_build_fn_compile:
    ADD A3,#-64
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
    MOV R0,#0
    MOV [A3+48],R0
    MOV R0,#1
    MOV [A3+52],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#60
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_build_data_result_kind
    MOV [A1],R0
    MOV A0,#0
    LEA A1,cepl_build_data_build_output
    MOV [A1],A0
    MOV A0,#0
    LEA A1,cepl_build_data_build_bytes
    MOV [A1],A0
    MOV R0,#0
    LEA A1,cepl_build_data_build_remote_status
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_build_data_build_message_size
    MOV [A1],R0
    LEA A0,cepl_build_array_build_message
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
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_build_u32_eq_zero_28
    MOV R0,#0
    JMP cepl_build_u32_eq_done_29
cepl_build_u32_eq_zero_28:
    MOV R0,#1
cepl_build_u32_eq_done_29:
    JZ R0,cepl_build_if_end_27
    MOV R0,#1
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_27:
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    JZ R0,cepl_build_eq_zero_true_31
    JMP cepl_build_if_end_30
cepl_build_eq_zero_true_31:
    MOV R0,#1
    LEA A1,cepl_build_data_build_seq
    MOV [A1],R0
cepl_build_if_end_30:
    LEA A0,cepl_build_array_build_tx
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    LEA A1,cepl_build_data_build_seq
    MOV R0,[A1]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#2
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#6
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,cepl_build_data_project_id
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    LEA A0,cepl_build_array_build_tx
    ADD A0,#10
    LEA A1,cepl_build_data_source_mode
    MOV R0,[A1]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_build_array_build_tx
    ADD A0,#11
    LEA A1,cepl_build_data_use_catalog
    MOV R0,[A1]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_build_array_build_tx
    ADD A0,#12
    LEA A1,cepl_build_data_product
    MOV R0,[A1]
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    NAND R1,R1
    NAND R0,R0
    NAND R1,R0
    MOV [A0],R1
    NAND R0,R0
    LEA A0,cepl_build_array_build_tx
    ADD A0,#13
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
    MOV R0,#14
    MOV [A3+40],R0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#14
    MOV [A1],A0
cepl_build_while_begin_32:
    MOV R0,[A3+36]
    LEA A1,cepl_build_data_attached
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_build_while_end_33
    LEA A0,cepl_build_array_lib_ids
    MOV R1,[A3+36]
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    MOV A1,[A0]
    MOV A0,A3
    ADD A0,#60
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#64
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#4
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#36
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_build_while_begin_32
cepl_build_while_end_33:
    MOV R0,#11
    MOV R1,#4
    MOV R2,[A3+40]
    MOV R3,#254
    LT R3,R2
    JZ R3,cepl_build_event_bounded_34
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_35
cepl_build_event_bounded_34:
    LEA A0,cepl_build_array_build_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_build_abi_after_36
    JMP A1
cepl_build_abi_after_36:
cepl_build_event_done_35:
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_37
    MOV R0,#7
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_37:
cepl_build_while_begin_38:
    MOV R0,[A3+52]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_build_eq_true_40
    JMP cepl_build_while_end_39
cepl_build_eq_true_40:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_build_event_bounded_41
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_42
cepl_build_event_bounded_41:
    LEA A0,cepl_build_array_build_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_build_abi_after_43
    JMP A1
cepl_build_abi_after_43:
cepl_build_event_done_42:
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R3
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_44
    MOV R0,#7
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_44:
    MOV R0,[A3+8]
    JZ R0,cepl_build_eq_zero_true_46
    JMP cepl_build_if_end_45
cepl_build_eq_zero_true_46:
    MOV R0,[A3+12]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_build_eq_true_48
    JMP cepl_build_if_end_47
cepl_build_eq_true_48:
    MOV R0,#7
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_47:
cepl_build_if_end_45:
    MOV R0,[A3+8]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_build_eq_true_50
    JMP cepl_build_if_end_49
cepl_build_eq_true_50:
    MOV R0,[A3+12]
    MOV R1,#128
    SUB R0,R1
    JZ R0,cepl_build_eq_true_52
    JMP cepl_build_if_end_51
cepl_build_eq_true_52:
    MOV R0,[A3+16]
    MOV R1,#13
    LT R0,R1
    JZ R0,cepl_build_if_end_53
    MOV R0,#7
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_53:
    LEA A0,cepl_build_array_build_events
    MOV A1,A3
    ADD A1,#56
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+24]
    LEA A1,cepl_build_data_build_seq
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_build_eq_true_55
    JMP cepl_build_if_end_54
cepl_build_eq_true_55:
    LEA A0,cepl_build_array_build_events
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+48]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_build_if_end_56
    MOV R0,#6
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_56:
    LEA A0,cepl_build_array_build_events
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    LEA A1,cepl_build_data_build_remote_status
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#4
    MOV A1,[A0]
    LEA A0,cepl_build_data_build_output
    MOV [A0],A1
    MOV A1,A3
    ADD A1,#56
    MOV A0,[A1]
    ADD A0,#8
    MOV A1,[A0]
    LEA A0,cepl_build_data_build_bytes
    MOV [A0],A1
    MOV R0,[A3+16]
    MOV R1,#14
    LT R0,R1
    JZ R0,cepl_build_if_end_57
    MOV R0,#7
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_57:
    LEA A0,cepl_build_array_build_events
    ADD A0,#12
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A1,cepl_build_data_result_kind
    MOV [A1],R0
    LEA A0,cepl_build_array_build_events
    ADD A0,#13
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV R0,#160
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_build_if_end_58
    MOV R0,#7
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_58:
    MOV R0,[A3+32]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    ADD R0,#14
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+16]
    SUB R0,R1
    JZ R0,cepl_build_if_end_59
    MOV R0,#7
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_59:
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#14
    MOV [A3+44],R0
cepl_build_while_begin_60:
    MOV R0,[A3+36]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_build_while_end_61
    LEA A0,cepl_build_array_build_events
    MOV R1,[A3+44]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    LEA A0,cepl_build_array_build_message
    MOV R1,[A3+36]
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
    ADD A0,#36
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_build_while_begin_60
cepl_build_while_end_61:
    LEA A0,cepl_build_array_build_message
    MOV R1,[A3+36]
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
    MOV R0,[A3+32]
    LEA A1,cepl_build_data_build_message_size
    MOV [A1],R0
    MOV R0,[A3+28]
    JZ R0,cepl_build_if_end_62
    MOV R0,[A3+28]
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_62:
    LEA A0,cepl_build_data_build_output
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_build_u32_eq_zero_64
    MOV R0,#0
    JMP cepl_build_u32_eq_done_65
cepl_build_u32_eq_zero_64:
    MOV R0,#1
cepl_build_u32_eq_done_65:
    JZ R0,cepl_build_if_end_63
    MOV R0,#7
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_63:
    MOV R0,#0
    JMP cepl_build_fn_compile_return_10
cepl_build_if_end_54:
cepl_build_if_end_51:
cepl_build_if_end_49:
    JMP cepl_build_while_begin_38
cepl_build_while_end_39:
    MOV R0,#7
cepl_build_fn_compile_return_10:
    MOV A2,[A3]
    ADD A3,#64
    RET A2
cepl_build_fn_last_id:
    LEA A1,cepl_build_data_build_output
    MOV A0,[A1]
cepl_build_fn_last_id_return_11:
    RET A2
cepl_build_fn_last_size:
    LEA A1,cepl_build_data_build_bytes
    MOV A0,[A1]
cepl_build_fn_last_size_return_12:
    RET A2
cepl_build_fn_print_diag:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cepl_build_data_build_message_size
    MOV R0,[A0]
    JZ R0,cepl_build_if_end_66
    LEA A0,cepl_build_array_build_message
    MOV A1,#ABI_WRITE
    LEA A2,cepl_build_abi_after_67
    JMP A1
cepl_build_abi_after_67:
    MOV R0,#0x000A
    MOV A1,#ABI_PUTC
    LEA A2,cepl_build_abi_after_68
    JMP A1
cepl_build_abi_after_68:
cepl_build_if_end_66:
cepl_build_fn_print_diag_return_13:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
cepl_build_fn_queue_load:
    ADD A3,#-40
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#36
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
    JZ R0,cepl_build_u32_eq_zero_70
    MOV R0,#0
    JMP cepl_build_u32_eq_done_71
cepl_build_u32_eq_zero_70:
    MOV R0,#1
cepl_build_u32_eq_done_71:
    JZ R0,cepl_build_if_end_69
    MOV R0,#1
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_69:
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_build_data_build_seq
    MOV R0,[A0]
    JZ R0,cepl_build_eq_zero_true_73
    JMP cepl_build_if_end_72
cepl_build_eq_zero_true_73:
    MOV R0,#1
    LEA A1,cepl_build_data_build_seq
    MOV [A1],R0
cepl_build_if_end_72:
    LEA A0,cepl_build_array_build_tx
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    LEA A1,cepl_build_data_build_seq
    MOV R0,[A1]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    ADD A0,#2
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV R0,#11
    MOV R1,#2
    MOV R2,#6
    MOV R3,#254
    LT R3,R2
    JZ R3,cepl_build_event_bounded_74
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_75
cepl_build_event_bounded_74:
    LEA A0,cepl_build_array_build_tx
    MOV A1,#ABI_EVENT_SEND
    LEA A2,cepl_build_abi_after_76
    JMP A1
cepl_build_abi_after_76:
cepl_build_event_done_75:
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_77
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_77:
cepl_build_while_begin_78:
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_build_event_bounded_80
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_build_event_done_81
cepl_build_event_bounded_80:
    LEA A0,cepl_build_array_build_events
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_build_abi_after_82
    JMP A1
cepl_build_abi_after_82:
cepl_build_event_done_81:
    MOV [A3+8],R0
    MOV [A3+12],R1
    MOV [A3+16],R3
    MOV [A3+20],R2
    MOV R0,[A3+20]
    JZ R0,cepl_build_if_end_83
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_83:
    MOV R0,[A3+8]
    JZ R0,cepl_build_eq_zero_true_85
    JMP cepl_build_if_end_84
cepl_build_eq_zero_true_85:
    MOV R0,[A3+12]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_build_eq_true_87
    JMP cepl_build_if_end_86
cepl_build_eq_true_87:
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_86:
cepl_build_if_end_84:
    MOV R0,[A3+8]
    MOV R1,#11
    SUB R0,R1
    JZ R0,cepl_build_eq_true_89
    JMP cepl_build_if_end_88
cepl_build_eq_true_89:
    MOV R0,[A3+12]
    MOV R1,#128
    SUB R0,R1
    JZ R0,cepl_build_eq_true_91
    JMP cepl_build_if_end_90
cepl_build_eq_true_91:
    MOV R0,[A3+16]
    MOV R1,#2
    LT R0,R1
    JZ R0,cepl_build_if_end_92
    MOV R0,#6
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_92:
    LEA A0,cepl_build_array_build_events
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+24]
    LEA A1,cepl_build_data_build_seq
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_build_eq_true_94
    JMP cepl_build_if_end_93
cepl_build_eq_true_94:
    MOV R0,#6
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_93:
cepl_build_if_end_90:
    MOV R0,[A3+12]
    MOV R1,#129
    SUB R0,R1
    JZ R0,cepl_build_eq_true_96
    JMP cepl_build_if_end_95
cepl_build_eq_true_96:
    MOV R0,[A3+16]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cepl_build_if_end_97
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_97:
    LEA A0,cepl_build_array_build_events
    MOV A1,A3
    ADD A1,#36
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#36
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+24]
    LEA A1,cepl_build_data_build_seq
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_build_eq_true_99
    JMP cepl_build_if_end_98
cepl_build_eq_true_99:
    LEA A0,cepl_build_array_build_events
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_build_if_end_100
    MOV R0,#7
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_100:
    LEA A0,cepl_build_array_build_events
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV R0,[A3+32]
    JMP cepl_build_fn_queue_load_return_14
cepl_build_if_end_98:
cepl_build_if_end_95:
cepl_build_if_end_88:
    JMP cepl_build_while_begin_78
cepl_build_while_end_79:
    MOV R0,#7
cepl_build_fn_queue_load_return_14:
    MOV A2,[A3]
    ADD A3,#40
    RET A2
; ---- language scalar data ----
cepl_build_data_build_seq: .word 0
cepl_build_data_build_output: .word 0,0
cepl_build_data_build_bytes: .word 0,0
cepl_build_data_build_remote_status: .word 0
cepl_build_data_build_message_size: .word 0
cepl_build_data_project_id: .word 0,0
cepl_build_data_source_mode: .word 0
cepl_build_data_use_catalog: .word 1
cepl_build_data_product: .word 0
cepl_build_data_result_kind: .word 0
cepl_build_data_attached: .word 0
; ---- language arrays ----
cepl_build_array_build_tx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_build_array_build_events: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_build_array_build_message: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_build_array_lib_ids: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
