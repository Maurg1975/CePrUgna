cepl_terminal_fn_save_input:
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
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_event_bounded_35
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    MOV R2,#1
    JMP cepl_terminal_event_done_36
cepl_terminal_event_bounded_35:
    LEA A0,cepl_terminal_array_input_frame
    MOV A1,#ABI_EVENT_NEXT
    LEA A2,cepl_terminal_abi_after_37
    JMP A1
cepl_terminal_abi_after_37:
cepl_terminal_event_done_36:
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R3
    MOV [A3+16],R2
    MOV R0,[A3+16]
    JZ R0,cepl_terminal_if_end_38
    MOV R0,[A3+16]
    JMP cepl_terminal_fn_save_input_return_0
cepl_terminal_if_end_38:
    MOV R0,[A3+4]
    JZ R0,cepl_terminal_eq_zero_true_40
    JMP cepl_terminal_if_end_39
cepl_terminal_eq_zero_true_40:
    MOV R0,#259
    JMP cepl_terminal_fn_save_input_return_0
cepl_terminal_if_end_39:
    MOV R0,#2
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_41
    MOV R0,#259
    JMP cepl_terminal_fn_save_input_return_0
cepl_terminal_if_end_41:
    LEA A0,cepl_terminal_data_write_pos
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#3
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    MOV R1,[A3+12]
    ADD R0,R1
    MOV [A0],R0
    MOV R0,#2048
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_42
    MOV R0,#259
    JMP cepl_terminal_fn_save_input_return_0
cepl_terminal_if_end_42:
    LEA A0,cepl_terminal_array_saved_input
    LEA A1,cepl_terminal_data_write_pos
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A3+4]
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
    LEA A0,cepl_terminal_data_write_pos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_terminal_array_saved_input
    LEA A1,cepl_terminal_data_write_pos
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A3+8]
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
    LEA A0,cepl_terminal_data_write_pos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_terminal_array_saved_input
    LEA A1,cepl_terminal_data_write_pos
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A3+12]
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
    LEA A0,cepl_terminal_data_write_pos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
cepl_terminal_while_begin_43:
    MOV R0,[A3+20]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_44
    LEA A0,cepl_terminal_array_input_frame
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    LEA A0,cepl_terminal_array_saved_input
    LEA A1,cepl_terminal_data_write_pos
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A3+28]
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
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_terminal_data_write_pos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_43
cepl_terminal_while_end_44:
    MOV R0,#0
cepl_terminal_fn_save_input_return_0:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_terminal_fn_poll_ui:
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
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    LEA A0,cepl_terminal_data_read_pos
    MOV R0,[A0]
    LEA A1,cepl_terminal_data_write_pos
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_46
    JMP cepl_terminal_if_end_45
cepl_terminal_eq_true_46:
    MOV R0,#256
    JMP cepl_terminal_fn_poll_ui_return_1
cepl_terminal_if_end_45:
    LEA A0,cepl_terminal_data_read_pos
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
    LEA A0,cepl_terminal_array_saved_input
    MOV R1,[A3+16]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV [A3+20],R0
    MOV R0,[A3+8]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_47
    MOV R0,#257
    JMP cepl_terminal_fn_poll_ui_return_1
cepl_terminal_if_end_47:
    LEA A0,cepl_terminal_array_saved_input
    LEA A1,cepl_terminal_data_read_pos
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV R0,[A3+24]
    LEA A1,cepl_terminal_data_input_ep
    MOV [A1],R0
    LEA A0,cepl_terminal_data_read_pos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_terminal_array_saved_input
    LEA A1,cepl_terminal_data_read_pos
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV R0,[A3+24]
    LEA A1,cepl_terminal_data_input_op
    MOV [A1],R0
    LEA A0,cepl_terminal_data_read_pos
    MOV R0,[A0]
    ADD R0,#2
    MOV [A0],R0
cepl_terminal_while_begin_48:
    MOV R0,[A3+12]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_49
    LEA A0,cepl_terminal_array_saved_input
    LEA A1,cepl_terminal_data_read_pos
    MOV R1,[A1]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+24]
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
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A0,cepl_terminal_data_read_pos
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_48
cepl_terminal_while_end_49:
    MOV R0,[A3+20]
cepl_terminal_fn_poll_ui_return_1:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_terminal_fn_ui_endpoint:
    LEA A0,cepl_terminal_data_input_ep
    MOV R0,[A0]
cepl_terminal_fn_ui_endpoint_return_2:
    RET A2
cepl_terminal_fn_ui_opcode:
    LEA A0,cepl_terminal_data_input_op
    MOV R0,[A0]
cepl_terminal_fn_ui_opcode_return_3:
    RET A2
cepl_terminal_fn_forget:
    MOV R0,#0
    LEA A1,cepl_terminal_data_read_pos
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_write_pos
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_ready
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_cols
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_rows
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_model
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_colors
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_palette
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_active
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_cap_count
    MOV [A1],R0
cepl_terminal_fn_forget_return_4:
    RET A2
cepl_terminal_fn_pack16:
    ADD A3,#-24
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_terminal_local_fill_50:
    JZ R1,cepl_terminal_local_fill_done_51
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_terminal_local_fill_50
cepl_terminal_local_fill_done_51:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A3+4]
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#8
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,[A3]
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+20]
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
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+20]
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
cepl_terminal_fn_pack16_return_5:
    ADD A3,#24
    RET A2
cepl_terminal_fn_pack8:
    ADD A3,#-20
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_terminal_local_fill_52:
    JZ R1,cepl_terminal_local_fill_done_53
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_terminal_local_fill_52
cepl_terminal_local_fill_done_53:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A3+4]
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#8
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3]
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
cepl_terminal_fn_pack8_return_6:
    ADD A3,#20
    RET A2
cepl_terminal_fn_copy_tx:
    ADD A3,#-32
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
cepl_terminal_while_begin_54:
    MOV R0,[A3+16]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_55
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+20]
    ADD A0,R1
    MOV R0,[A3+28]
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
    ADD A0,#16
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    JMP cepl_terminal_while_begin_54
cepl_terminal_while_end_55:
cepl_terminal_fn_copy_tx_return_7:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_terminal_fn_request_caps:
    ADD A3,#-96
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
    MOV R0,#0
    MOV [A3+52],R0
    MOV R0,#0
    MOV [A3+56],R0
    MOV R0,#0
    MOV [A3+60],R0
    MOV R0,#0
    MOV [A3+64],R0
    MOV R0,#0
    MOV [A3+68],R0
    MOV R0,#0
    MOV [A3+72],R0
    MOV R0,#0
    MOV [A3+76],R0
    MOV R0,#0
    MOV [A3+80],R0
    MOV R0,#0
    MOV [A3+84],R0
    MOV R0,#0
    MOV [A3+88],R0
    MOV R0,#0
    MOV [A3+92],R0
    MOV R0,#3
    MOV R1,#10
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_56
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_57
cepl_terminal_endpoint_bounded_56:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_58
    JMP A1
cepl_terminal_abi_after_58:
cepl_terminal_endpoint_done_57:
    MOV [A3+8],R2
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_59
    MOV R0,[A3+8]
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_59:
    MOV R0,#3
    MOV R1,#11
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_60
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_61
cepl_terminal_endpoint_bounded_60:
    LEA A0,cepl_terminal_array_rx
    MOV A1,#ABI_EP_RECV
    LEA A2,cepl_terminal_abi_after_62
    JMP A1
cepl_terminal_abi_after_62:
cepl_terminal_endpoint_done_61:
    MOV [A3+12],R0
    MOV [A3+8],R2
    MOV R0,[A3+4]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_64
    JMP cepl_terminal_if_end_63
cepl_terminal_eq_true_64:
cepl_terminal_while_begin_65:
    MOV R0,[A3+8]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_67
    JMP cepl_terminal_while_end_66
cepl_terminal_eq_true_67:
    CALL A2,cepl_terminal_fn_save_input
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_68
    MOV R0,[A3+8]
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_68:
    MOV R0,#3
    MOV R1,#11
    MOV R2,#255
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_69
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_70
cepl_terminal_endpoint_bounded_69:
    LEA A0,cepl_terminal_array_rx
    MOV A1,#ABI_EP_RECV
    LEA A2,cepl_terminal_abi_after_71
    JMP A1
cepl_terminal_abi_after_71:
cepl_terminal_endpoint_done_70:
    MOV [A3+12],R0
    MOV [A3+8],R2
    JMP cepl_terminal_while_begin_65
cepl_terminal_while_end_66:
cepl_terminal_if_end_63:
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_72
    MOV R0,[A3+8]
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_72:
    MOV R0,[A3+12]
    MOV R1,#12
    LT R0,R1
    JZ R0,cepl_terminal_if_end_73
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_73:
    LEA A0,cepl_terminal_array_rx
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#5
    MOV R0,[A0]
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#7
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#9
    MOV R0,[A0]
    MOV [A3+44],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#11
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+48],R0
    MOV R0,[A3+24]
    JZ R0,cepl_terminal_eq_zero_true_75
    JMP cepl_terminal_if_end_74
cepl_terminal_eq_zero_true_75:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_74:
    MOV R0,[A3+28]
    JZ R0,cepl_terminal_eq_zero_true_77
    JMP cepl_terminal_if_end_76
cepl_terminal_eq_zero_true_77:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_76:
    MOV R0,#3
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_78
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_78:
    MOV R0,[A3+32]
    JZ R0,cepl_terminal_eq_zero_true_81
    JMP cepl_terminal_if_else_79
cepl_terminal_eq_zero_true_81:
    MOV R0,[A3+36]
    JZ R0,cepl_terminal_if_end_82
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_82:
    MOV R0,[A3+40]
    JZ R0,cepl_terminal_if_end_83
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_83:
    JMP cepl_terminal_if_end_80
cepl_terminal_if_else_79:
    MOV R0,[A3+36]
    JZ R0,cepl_terminal_eq_zero_true_85
    JMP cepl_terminal_if_end_84
cepl_terminal_eq_zero_true_85:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_84:
    MOV R0,[A3+40]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_86
    MOV R0,[A3+36]
    MOV R1,#16
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_87
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_87:
    MOV R0,[A3+40]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_88
    MOV R0,[A3+40]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_89
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_89:
cepl_terminal_if_end_88:
cepl_terminal_if_end_86:
cepl_terminal_if_end_80:
    MOV R0,#34
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_90
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_90:
    MOV R0,[A3+48]
    MOV [A3+52],R0
    MOV A0,A3
    ADD A0,#52
    MOV R0,[A0]
    MOV R1,R0
    MOV R0,#0
    ADD R0,R1
    ADD R1,R1
    ADD R0,R1
    ADD R1,R1
    ADD R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#52
    MOV R0,[A0]
    ADD R0,#12
    MOV [A0],R0
    MOV R0,[A3+12]
    MOV R1,[A3+52]
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_91
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_91:
    MOV R0,[A3+48]
    JZ R0,cepl_terminal_eq_zero_true_93
    JMP cepl_terminal_if_end_92
cepl_terminal_eq_zero_true_93:
    MOV R0,[A3+44]
    JZ R0,cepl_terminal_if_end_94
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_94:
    MOV R0,#1
    MOV [A3+88],R0
cepl_terminal_if_end_92:
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#12
    MOV [A1],A0
cepl_terminal_while_begin_95:
    MOV R0,[A3+56]
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_96
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+64],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+72],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+76],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+80],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+84],R0
    MOV R0,[A3+64]
    JZ R0,cepl_terminal_eq_zero_true_98
    JMP cepl_terminal_if_end_97
cepl_terminal_eq_zero_true_98:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_97:
    MOV R0,[A3+72]
    JZ R0,cepl_terminal_eq_zero_true_100
    JMP cepl_terminal_if_end_99
cepl_terminal_eq_zero_true_100:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_99:
    MOV R0,[A3+76]
    JZ R0,cepl_terminal_eq_zero_true_102
    JMP cepl_terminal_if_end_101
cepl_terminal_eq_zero_true_102:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_101:
    MOV R0,[A3+80]
    JZ R0,cepl_terminal_eq_zero_true_104
    JMP cepl_terminal_if_end_103
cepl_terminal_eq_zero_true_104:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_103:
    MOV R0,#256
    MOV R1,[A3+80]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_105
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_105:
    MOV R0,#1
    MOV R1,[A3+84]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_106
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_106:
    MOV R0,[A3+84]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_108
    JMP cepl_terminal_if_end_107
cepl_terminal_eq_true_108:
    MOV R0,#8
    MOV R1,[A3+72]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_109
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_109:
cepl_terminal_if_end_107:
    MOV R0,[A3+64]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_111
    JMP cepl_terminal_if_end_110
cepl_terminal_eq_true_111:
    MOV R0,[A3+72]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_112
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_112:
    MOV R0,[A3+76]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_113
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_113:
    MOV R0,[A3+80]
    MOV R1,#256
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_114
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_114:
    MOV R0,[A3+84]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_115
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_115:
cepl_terminal_if_end_110:
    LEA A0,cepl_terminal_array_rx
    ADD A0,#12
    MOV A1,A3
    ADD A1,#20
    MOV [A1],A0
    MOV R2,#0
cepl_terminal_count_begin_116:
    MOV R0,R2
    MOV R1,[A3+56]
    LT R0,R1
    JZ R0,cepl_terminal_count_end_117
    MOV [A3+60],R2
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+68],R0
    MOV R0,[A3+64]
    MOV R1,[A3+68]
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_119
    JMP cepl_terminal_if_end_118
cepl_terminal_eq_true_119:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_118:
    MOV A1,A3
    ADD A1,#20
    MOV A0,[A1]
    ADD A0,#7
    MOV [A1],A0
    MOV R2,[A3+60]
    ADD R2,#1
    JMP cepl_terminal_count_begin_116
cepl_terminal_count_end_117:
    MOV [A3+60],R2
    MOV R0,[A3+64]
    MOV R1,[A3+44]
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_121
    JMP cepl_terminal_if_end_120
cepl_terminal_eq_true_121:
    MOV R0,#1
    MOV [A3+88],R0
cepl_terminal_if_end_120:
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#7
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#56
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_95
cepl_terminal_while_end_96:
    MOV R0,[A3+88]
    JZ R0,cepl_terminal_eq_zero_true_123
    JMP cepl_terminal_if_end_122
cepl_terminal_eq_zero_true_123:
    MOV R0,#257
    JMP cepl_terminal_fn_request_caps_return_8
cepl_terminal_if_end_122:
    MOV R0,#0
    MOV [A3+56],R0
cepl_terminal_while_begin_124:
    MOV R0,[A3+56]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_125
    LEA A0,cepl_terminal_array_rx
    MOV R1,[A3+56]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+92],R0
    LEA A0,cepl_terminal_array_caps
    MOV R1,[A3+56]
    ADD A0,R1
    MOV R0,[A3+92]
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
    ADD A0,#56
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_124
cepl_terminal_while_end_125:
    MOV R0,[A3+24]
    LEA A1,cepl_terminal_data_cap_cols
    MOV [A1],R0
    MOV R0,[A3+28]
    LEA A1,cepl_terminal_data_cap_rows
    MOV [A1],R0
    MOV R0,[A3+32]
    LEA A1,cepl_terminal_data_cap_model
    MOV [A1],R0
    MOV R0,[A3+36]
    LEA A1,cepl_terminal_data_cap_colors
    MOV [A1],R0
    MOV R0,[A3+40]
    LEA A1,cepl_terminal_data_cap_palette
    MOV [A1],R0
    MOV R0,[A3+44]
    LEA A1,cepl_terminal_data_cap_active
    MOV [A1],R0
    MOV R0,[A3+48]
    LEA A1,cepl_terminal_data_cap_count
    MOV [A1],R0
    MOV R0,#1
    LEA A1,cepl_terminal_data_ready
    MOV [A1],R0
    MOV R0,#0
cepl_terminal_fn_request_caps_return_8:
    MOV A2,[A3]
    ADD A3,#96
    RET A2
cepl_terminal_fn_query:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    CALL A2,cepl_terminal_fn_request_caps
    MOV [A3+4],R0
    MOV R0,[A3+4]
cepl_terminal_fn_query_return_9:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_terminal_fn_query_ui:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_terminal_data_read_pos
    MOV R0,[A0]
    LEA A1,cepl_terminal_data_write_pos
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_126
    MOV R0,#259
    JMP cepl_terminal_fn_query_ui_return_10
cepl_terminal_if_end_126:
    MOV R0,#0
    LEA A1,cepl_terminal_data_read_pos
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_terminal_data_write_pos
    MOV [A1],R0
    MOV R0,#1
    CALL A2,cepl_terminal_fn_request_caps
    MOV [A3+4],R0
    MOV R0,[A3+4]
    JZ R0,cepl_terminal_if_end_127
    MOV R0,#0
    LEA A1,cepl_terminal_data_write_pos
    MOV [A1],R0
cepl_terminal_if_end_127:
    MOV R0,[A3+4]
cepl_terminal_fn_query_ui_return_10:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_terminal_fn_find:
    ADD A3,#-20
    MOV [A3],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#12
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    LEA A0,cepl_terminal_array_caps
    ADD A0,#12
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
cepl_terminal_while_begin_128:
    MOV R0,[A3+8]
    LEA A1,cepl_terminal_data_cap_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_129
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,[A3]
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_131
    JMP cepl_terminal_if_end_130
cepl_terminal_eq_true_131:
    MOV R0,[A3+12]
    JMP cepl_terminal_fn_find_return_11
cepl_terminal_if_end_130:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#7
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#12
    MOV R0,[A0]
    ADD R0,#7
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_128
cepl_terminal_while_end_129:
    MOV R0,#65535
cepl_terminal_fn_find_return_11:
    ADD A3,#20
    RET A2
cepl_terminal_fn_describe:
    ADD A3,#-32
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV [A3+12],R1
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
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_133
    JMP cepl_terminal_if_end_132
cepl_terminal_eq_zero_true_133:
    MOV R0,#258
    JMP cepl_terminal_fn_describe_return_12
cepl_terminal_if_end_132:
    MOV R0,[A3+4]
    LEA A1,cepl_terminal_data_cap_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_134
    JMP cepl_terminal_if_end_135
cepl_terminal_if_else_134:
    MOV R0,#261
    JMP cepl_terminal_fn_describe_return_12
cepl_terminal_if_end_135:
    MOV R0,[A3+12]
    MOV R1,#10
    LT R0,R1
    JZ R0,cepl_terminal_if_end_136
    MOV R0,#260
    JMP cepl_terminal_fn_describe_return_12
cepl_terminal_if_end_136:
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_terminal_u32_eq_zero_138
    MOV R0,#0
    JMP cepl_terminal_u32_eq_done_139
cepl_terminal_u32_eq_zero_138:
    MOV R0,#1
cepl_terminal_u32_eq_done_139:
    JZ R0,cepl_terminal_if_end_137
    MOV R0,#262
    JMP cepl_terminal_fn_describe_return_12
cepl_terminal_if_end_137:
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    MOV R1,R0
    MOV R0,#0
    ADD R0,R1
    ADD R1,R1
    ADD R0,R1
    ADD R1,R1
    ADD R0,R1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#20
    MOV R0,[A0]
    ADD R0,#12
    MOV [A0],R0
    LEA A0,cepl_terminal_array_caps
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R1,[A3+20]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_terminal_addr_u16_low_140
    ADD A0,R1
    JMP cepl_terminal_addr_u16_done_141
cepl_terminal_addr_u16_low_140:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_terminal_addr_u16_done_141:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    ADD A0,#8
    MOV R0,[A3+24]
    MOV [A0],R0
    MOV R0,#0
cepl_terminal_fn_describe_return_12:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_terminal_fn_columns:
    LEA A0,cepl_terminal_data_cap_cols
    MOV R0,[A0]
cepl_terminal_fn_columns_return_13:
    RET A2
cepl_terminal_fn_rows:
    LEA A0,cepl_terminal_data_cap_rows
    MOV R0,[A0]
cepl_terminal_fn_rows_return_14:
    RET A2
cepl_terminal_fn_colormodel:
    LEA A0,cepl_terminal_data_cap_model
    MOV R0,[A0]
cepl_terminal_fn_colormodel_return_15:
    RET A2
cepl_terminal_fn_colorcount:
    LEA A0,cepl_terminal_data_cap_colors
    MOV R0,[A0]
cepl_terminal_fn_colorcount_return_16:
    RET A2
cepl_terminal_fn_palette:
    LEA A0,cepl_terminal_data_cap_palette
    MOV R0,[A0]
cepl_terminal_fn_palette_return_17:
    RET A2
cepl_terminal_fn_active:
    LEA A0,cepl_terminal_data_cap_active
    MOV R0,[A0]
cepl_terminal_fn_active_return_18:
    RET A2
cepl_terminal_fn_charsets:
    LEA A0,cepl_terminal_data_cap_count
    MOV R0,[A0]
cepl_terminal_fn_charsets_return_19:
    RET A2
cepl_terminal_fn_clear:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_143
    JMP cepl_terminal_if_end_142
cepl_terminal_eq_zero_true_143:
    MOV R0,#258
    JMP cepl_terminal_fn_clear_return_20
cepl_terminal_if_end_142:
    MOV R0,#3
    MOV R1,#8
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_144
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_145
cepl_terminal_endpoint_bounded_144:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_146
    JMP A1
cepl_terminal_abi_after_146:
cepl_terminal_endpoint_done_145:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_terminal_fn_clear_return_20:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_terminal_fn_clearline:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_148
    JMP cepl_terminal_if_end_147
cepl_terminal_eq_zero_true_148:
    MOV R0,#258
    JMP cepl_terminal_fn_clearline_return_21
cepl_terminal_if_end_147:
    MOV R0,#3
    MOV R1,#9
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_149
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_150
cepl_terminal_endpoint_bounded_149:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_151
    JMP A1
cepl_terminal_abi_after_151:
cepl_terminal_endpoint_done_150:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_terminal_fn_clearline_return_21:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_terminal_fn_cursor:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_153
    JMP cepl_terminal_if_end_152
cepl_terminal_eq_zero_true_153:
    MOV R0,#258
    JMP cepl_terminal_fn_cursor_return_22
cepl_terminal_if_end_152:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#2
    MOV R1,[A3+8]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#2
    MOV R2,#4
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_154
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_155
cepl_terminal_endpoint_bounded_154:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_156
    JMP A1
cepl_terminal_abi_after_156:
cepl_terminal_endpoint_done_155:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_terminal_fn_cursor_return_22:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_up:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_158
    JMP cepl_terminal_if_end_157
cepl_terminal_eq_zero_true_158:
    MOV R0,#258
    JMP cepl_terminal_fn_up_return_23
cepl_terminal_if_end_157:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#3
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_159
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_160
cepl_terminal_endpoint_bounded_159:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_161
    JMP A1
cepl_terminal_abi_after_161:
cepl_terminal_endpoint_done_160:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_up_return_23:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_down:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_163
    JMP cepl_terminal_if_end_162
cepl_terminal_eq_zero_true_163:
    MOV R0,#258
    JMP cepl_terminal_fn_down_return_24
cepl_terminal_if_end_162:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#4
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_164
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_165
cepl_terminal_endpoint_bounded_164:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_166
    JMP A1
cepl_terminal_abi_after_166:
cepl_terminal_endpoint_done_165:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_down_return_24:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_left:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_168
    JMP cepl_terminal_if_end_167
cepl_terminal_eq_zero_true_168:
    MOV R0,#258
    JMP cepl_terminal_fn_left_return_25
cepl_terminal_if_end_167:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#5
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_169
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_170
cepl_terminal_endpoint_bounded_169:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_171
    JMP A1
cepl_terminal_abi_after_171:
cepl_terminal_endpoint_done_170:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_left_return_25:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_right:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_173
    JMP cepl_terminal_if_end_172
cepl_terminal_eq_zero_true_173:
    MOV R0,#258
    JMP cepl_terminal_fn_right_return_26
cepl_terminal_if_end_172:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#6
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_174
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_175
cepl_terminal_endpoint_bounded_174:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_176
    JMP A1
cepl_terminal_abi_after_176:
cepl_terminal_endpoint_done_175:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_right_return_26:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_visible:
    ADD A3,#-12
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_178
    JMP cepl_terminal_if_end_177
cepl_terminal_eq_zero_true_178:
    MOV R0,#258
    JMP cepl_terminal_fn_visible_return_27
cepl_terminal_if_end_177:
    MOV R0,#1
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_179
    MOV R0,#259
    JMP cepl_terminal_fn_visible_return_27
cepl_terminal_if_end_179:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack8
    MOV R0,#3
    MOV R1,#7
    MOV R2,#1
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_180
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_181
cepl_terminal_endpoint_bounded_180:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_182
    JMP A1
cepl_terminal_abi_after_182:
cepl_terminal_endpoint_done_181:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_terminal_fn_visible_return_27:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_terminal_fn_colors:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_184
    JMP cepl_terminal_if_end_183
cepl_terminal_eq_zero_true_184:
    MOV R0,#258
    JMP cepl_terminal_fn_colors_return_28
cepl_terminal_if_end_183:
    LEA A0,cepl_terminal_data_cap_model
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_186
    JMP cepl_terminal_if_end_185
cepl_terminal_eq_zero_true_186:
    MOV R0,#261
    JMP cepl_terminal_fn_colors_return_28
cepl_terminal_if_end_185:
    MOV R0,[A3+4]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_187
    MOV R0,[A3+4]
    LEA A1,cepl_terminal_data_cap_colors
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_188
    JMP cepl_terminal_if_end_189
cepl_terminal_if_else_188:
    MOV R0,#256
    JMP cepl_terminal_fn_colors_return_28
cepl_terminal_if_end_189:
cepl_terminal_if_end_187:
    MOV R0,[A3+8]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_190
    MOV R0,[A3+8]
    LEA A1,cepl_terminal_data_cap_colors
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_191
    JMP cepl_terminal_if_end_192
cepl_terminal_if_else_191:
    MOV R0,#256
    JMP cepl_terminal_fn_colors_return_28
cepl_terminal_if_end_192:
cepl_terminal_if_end_190:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#2
    MOV R1,[A3+8]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#12
    MOV R2,#4
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_193
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_194
cepl_terminal_endpoint_bounded_193:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_195
    JMP A1
cepl_terminal_abi_after_195:
cepl_terminal_endpoint_done_194:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_terminal_fn_colors_return_28:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_charset:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_197
    JMP cepl_terminal_if_end_196
cepl_terminal_eq_zero_true_197:
    MOV R0,#258
    JMP cepl_terminal_fn_charset_return_29
cepl_terminal_if_end_196:
    MOV R0,[A3+4]
    CALL A2,cepl_terminal_fn_find
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_199
    JMP cepl_terminal_if_end_198
cepl_terminal_eq_true_199:
    MOV R0,#261
    JMP cepl_terminal_fn_charset_return_29
cepl_terminal_if_end_198:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#3
    MOV R1,#13
    MOV R2,#2
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_200
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_201
cepl_terminal_endpoint_bounded_200:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_202
    JMP A1
cepl_terminal_abi_after_202:
cepl_terminal_endpoint_done_201:
    MOV [A3+8],R2
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_eq_zero_true_204
    JMP cepl_terminal_if_end_203
cepl_terminal_eq_zero_true_204:
    MOV R0,[A3+4]
    LEA A1,cepl_terminal_data_cap_active
    MOV [A1],R0
cepl_terminal_if_end_203:
    MOV R0,[A3+8]
cepl_terminal_fn_charset_return_29:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_check_utf8:
    ADD A3,#-36
    MOV [A3],R0
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#128
    MOV [A3+20],R0
    MOV R0,#191
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
cepl_terminal_while_begin_205:
    MOV R0,[A3+4]
    MOV R1,[A3]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_206
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+8],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R0,[A3+8]
    MOV R1,#128
    LT R0,R1
    JZ R0,cepl_terminal_if_else_207
    MOV R0,[A3+8]
    MOV R1,#32
    LT R0,R1
    JZ R0,cepl_terminal_if_end_209
    MOV R0,[A3+8]
    MOV R1,#10
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_210
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_30
cepl_terminal_if_end_210:
cepl_terminal_if_end_209:
    MOV R0,[A3+8]
    MOV R1,#127
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_212
    JMP cepl_terminal_if_end_211
cepl_terminal_eq_true_212:
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_30
cepl_terminal_if_end_211:
    JMP cepl_terminal_if_end_208
cepl_terminal_if_else_207:
    MOV R0,#128
    MOV [A3+20],R0
    MOV R0,#191
    MOV [A3+24],R0
    MOV R0,[A3+8]
    MOV R1,#194
    LT R0,R1
    JZ R0,cepl_terminal_if_end_213
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_30
cepl_terminal_if_end_213:
    MOV R0,[A3+8]
    MOV R1,#224
    LT R0,R1
    JZ R0,cepl_terminal_if_else_214
    MOV R0,#1
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#194
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_217
    JMP cepl_terminal_if_end_216
cepl_terminal_eq_true_217:
    MOV R0,#160
    MOV [A3+20],R0
cepl_terminal_if_end_216:
    JMP cepl_terminal_if_end_215
cepl_terminal_if_else_214:
    MOV R0,[A3+8]
    MOV R1,#240
    LT R0,R1
    JZ R0,cepl_terminal_if_else_218
    MOV R0,#2
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#224
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_221
    JMP cepl_terminal_if_end_220
cepl_terminal_eq_true_221:
    MOV R0,#160
    MOV [A3+20],R0
cepl_terminal_if_end_220:
    MOV R0,[A3+8]
    MOV R1,#237
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_223
    JMP cepl_terminal_if_end_222
cepl_terminal_eq_true_223:
    MOV R0,#159
    MOV [A3+24],R0
cepl_terminal_if_end_222:
    JMP cepl_terminal_if_end_219
cepl_terminal_if_else_218:
    MOV R0,#244
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_224
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_30
cepl_terminal_if_end_224:
    MOV R0,#3
    MOV [A3+16],R0
    MOV R0,[A3+8]
    MOV R1,#240
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_226
    JMP cepl_terminal_if_end_225
cepl_terminal_eq_true_226:
    MOV R0,#144
    MOV [A3+20],R0
cepl_terminal_if_end_225:
    MOV R0,[A3+8]
    MOV R1,#244
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_228
    JMP cepl_terminal_if_end_227
cepl_terminal_eq_true_228:
    MOV R0,#143
    MOV [A3+24],R0
cepl_terminal_if_end_227:
cepl_terminal_if_end_219:
cepl_terminal_if_end_215:
    MOV R0,[A3]
    MOV [A3+32],R0
    MOV A0,A3
    ADD A0,#32
    MOV R0,[A0]
    MOV R1,[A3+4]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+32]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_229
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_30
cepl_terminal_if_end_229:
    MOV R0,#0
    MOV [A3+28],R0
cepl_terminal_while_begin_230:
    MOV R0,[A3+28]
    MOV R1,[A3+16]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_231
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+4]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+12],R0
    MOV R0,[A3+12]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_232
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_30
cepl_terminal_if_end_232:
    MOV R0,[A3+24]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_233
    MOV R0,#263
    JMP cepl_terminal_fn_check_utf8_return_30
cepl_terminal_if_end_233:
    MOV R0,#128
    MOV [A3+20],R0
    MOV R0,#191
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#4
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_230
cepl_terminal_while_end_231:
cepl_terminal_if_end_208:
    JMP cepl_terminal_while_begin_205
cepl_terminal_while_end_206:
    MOV R0,#0
cepl_terminal_fn_check_utf8_return_30:
    ADD A3,#36
    RET A2
cepl_terminal_fn_utf8:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_235
    JMP cepl_terminal_if_end_234
cepl_terminal_eq_zero_true_235:
    MOV R0,#258
    JMP cepl_terminal_fn_utf8_return_31
cepl_terminal_if_end_234:
    MOV R0,#255
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_236
    MOV R0,#260
    JMP cepl_terminal_fn_utf8_return_31
cepl_terminal_if_end_236:
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_237
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_terminal_u32_eq_zero_239
    MOV R0,#0
    JMP cepl_terminal_u32_eq_done_240
cepl_terminal_u32_eq_zero_239:
    MOV R0,#1
cepl_terminal_u32_eq_done_240:
    JZ R0,cepl_terminal_if_end_238
    MOV R0,#262
    JMP cepl_terminal_fn_utf8_return_31
cepl_terminal_if_end_238:
cepl_terminal_if_end_237:
    MOV R0,#0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_terminal_fn_copy_tx
    MOV R0,[A3+8]
    CALL A2,cepl_terminal_fn_check_utf8
    MOV [A3+12],R0
    MOV R0,[A3+12]
    JZ R0,cepl_terminal_if_end_241
    MOV R0,[A3+12]
    JMP cepl_terminal_fn_utf8_return_31
cepl_terminal_if_end_241:
    MOV R0,#3
    MOV R1,#1
    MOV R2,[A3+8]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_242
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_243
cepl_terminal_endpoint_bounded_242:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_244
    JMP A1
cepl_terminal_abi_after_244:
cepl_terminal_endpoint_done_243:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_terminal_fn_utf8_return_31:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_write_text:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV R0,#0
    MOV [A3+12],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_246
    JMP cepl_terminal_if_end_245
cepl_terminal_eq_zero_true_246:
    MOV R0,#258
    JMP cepl_terminal_fn_write_text_return_32
cepl_terminal_if_end_245:
    LEA A0,cepl_terminal_array_textbuf
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    MOV R3,#256
    JZ R3,cepl_terminal_text_copy_trunc_250
cepl_terminal_text_copy_247:
    MOV R2,R3
    ADD R2,#-1
    JZ R2,cepl_terminal_text_copy_last_248
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_terminal_text_copy_fit_249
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
    JMP cepl_terminal_text_copy_247
cepl_terminal_text_copy_last_248:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cepl_terminal_text_copy_fit_249
    JMP cepl_terminal_text_copy_trunc_250
cepl_terminal_text_copy_fit_249:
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
    JMP cepl_terminal_text_copy_done_251
cepl_terminal_text_copy_trunc_250:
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
cepl_terminal_text_copy_done_251:
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_252
    MOV R0,#260
    JMP cepl_terminal_fn_write_text_return_32
cepl_terminal_if_end_252:
    LEA A0,cepl_terminal_array_textbuf
    MOV R0,#0
    MOV R3,#128
cepl_terminal_text_len_pair_255:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R2,R1
    NAND R2,R2
    JZ R2,cepl_terminal_text_len_done_254
    ADD R0,#1
    SUB R1,R2
    JZ R1,cepl_terminal_text_len_done_254
    ADD R0,#1
    ADD A0,#2
    ADD R3,#-1
    JZ R3,cepl_terminal_text_len_253
    JMP cepl_terminal_text_len_pair_255
cepl_terminal_text_len_253:
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    JZ R1,cepl_terminal_text_len_done_254
    ADD R0,#1
    ADD A0,#1
    JMP cepl_terminal_text_len_253
cepl_terminal_text_len_done_254:
    MOV [A3+12],R0
    MOV R0,[A3+12]
    LEA A0,cepl_terminal_array_textbuf
    CALL A2,cepl_terminal_fn_utf8
    MOV [A3+8],R0
    MOV R0,[A3+8]
cepl_terminal_fn_write_text_return_32:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_terminal_fn_native:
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
    MOV A0,#0
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+28],R0
    MOV R0,#0
    MOV [A3+32],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_257
    JMP cepl_terminal_if_end_256
cepl_terminal_eq_zero_true_257:
    MOV R0,#258
    JMP cepl_terminal_fn_native_return_33
cepl_terminal_if_end_256:
    LEA A0,cepl_terminal_data_cap_active
    MOV R0,[A0]
    CALL A2,cepl_terminal_fn_find
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_259
    JMP cepl_terminal_if_end_258
cepl_terminal_eq_true_259:
    MOV R0,#261
    JMP cepl_terminal_fn_native_return_33
cepl_terminal_if_end_258:
    MOV R0,#255
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_260
    MOV R0,#260
    JMP cepl_terminal_fn_native_return_33
cepl_terminal_if_end_260:
    MOV R0,[A3+8]
    JZ R0,cepl_terminal_if_end_261
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_terminal_u32_eq_zero_263
    MOV R0,#0
    JMP cepl_terminal_u32_eq_done_264
cepl_terminal_u32_eq_zero_263:
    MOV R0,#1
cepl_terminal_u32_eq_done_264:
    JZ R0,cepl_terminal_if_end_262
    MOV R0,#262
    JMP cepl_terminal_fn_native_return_33
cepl_terminal_if_end_262:
cepl_terminal_if_end_261:
    LEA A0,cepl_terminal_array_caps
    MOV A1,A3
    ADD A1,#24
    MOV [A1],A0
    MOV R1,[A3+16]
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_terminal_addr_u16_low_265
    ADD A0,R1
    JMP cepl_terminal_addr_u16_done_266
cepl_terminal_addr_u16_low_265:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_terminal_addr_u16_done_266:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#24
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV R0,#0
    MOV R1,[A3+8]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_terminal_fn_copy_tx
cepl_terminal_while_begin_267:
    MOV R0,[A3+28]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_268
    LEA A0,cepl_terminal_array_tx
    MOV R1,[A3+28]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+32],R0
    MOV R0,[A3+32]
    MOV R1,[A3+20]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_269
    JMP cepl_terminal_if_end_270
cepl_terminal_if_else_269:
    MOV R0,#264
    JMP cepl_terminal_fn_native_return_33
cepl_terminal_if_end_270:
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_267
cepl_terminal_while_end_268:
    MOV R0,#3
    MOV R1,#14
    MOV R2,[A3+8]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_271
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_272
cepl_terminal_endpoint_bounded_271:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_273
    JMP A1
cepl_terminal_abi_after_273:
cepl_terminal_endpoint_done_272:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_terminal_fn_native_return_33:
    MOV A2,[A3]
    ADD A3,#36
    RET A2
cepl_terminal_fn_glyphs:
    ADD A3,#-76
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV [A3+12],R2
    MOV A2,A3
    ADD A2,#16
    MOV [A2],A0
    MOV [A3+20],R3
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#0
    MOV [A3+28],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#0
    MOV [A3+40],R0
    MOV R0,#0
    MOV [A3+44],R0
    MOV R0,#0
    MOV [A3+48],R0
    MOV R0,#0
    MOV [A3+52],R0
    MOV R0,#0
    MOV [A3+56],R0
    MOV R0,#0
    MOV [A3+60],R0
    MOV R0,#0
    MOV [A3+64],R0
    MOV R0,#0
    MOV [A3+68],R0
    MOV R0,#0
    MOV [A3+72],R0
    LEA A0,cepl_terminal_data_ready
    MOV R0,[A0]
    JZ R0,cepl_terminal_eq_zero_true_275
    JMP cepl_terminal_if_end_274
cepl_terminal_eq_zero_true_275:
    MOV R0,#258
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_274:
    MOV R0,[A3+4]
    CALL A2,cepl_terminal_fn_find
    MOV [A3+28],R0
    MOV R0,[A3+28]
    MOV R1,#65535
    SUB R0,R1
    JZ R0,cepl_terminal_eq_true_277
    JMP cepl_terminal_if_end_276
cepl_terminal_eq_true_277:
    MOV R0,#261
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_276:
    LEA A0,cepl_terminal_array_caps
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
    MOV R1,[A3+28]
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,cepl_terminal_addr_u16_low_278
    ADD A0,R1
    JMP cepl_terminal_addr_u16_done_279
cepl_terminal_addr_u16_low_278:
    ADD R1,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R1
cepl_terminal_addr_u16_done_279:
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+40],R0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+48],R0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+44],R0
    MOV R0,[A3+44]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_280
    MOV R0,#261
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_280:
    MOV R0,[A3+12]
    JZ R0,cepl_terminal_eq_zero_true_282
    JMP cepl_terminal_if_end_281
cepl_terminal_eq_zero_true_282:
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_281:
    MOV R0,#255
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_283
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_283:
    MOV R0,[A3+8]
    MOV R1,[A3+48]
    LT R0,R1
    JZ R0,cepl_terminal_if_else_284
    JMP cepl_terminal_if_end_285
cepl_terminal_if_else_284:
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_285:
    MOV R0,[A3+48]
    MOV [A3+56],R0
    MOV A0,A3
    ADD A0,#56
    MOV R0,[A0]
    MOV R1,[A3+8]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+56]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_286
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_286:
    MOV R0,[A3+12]
    MOV [A3+52],R0
    MOV R0,[A3+52]
    MOV R1,[A3+40]
    MOV A1,#ABI_MUL
    LEA A2,cepl_terminal_abi_after_287
    JMP A1
cepl_terminal_abi_after_287:
    MOV [A3+52],R0
    MOV R0,#251
    MOV R1,[A3+52]
    LT R0,R1
    JZ R0,cepl_terminal_if_end_288
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_288:
    MOV R0,[A3+20]
    MOV R1,[A3+52]
    SUB R0,R1
    JZ R0,cepl_terminal_if_end_289
    MOV R0,#260
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_289:
    MOV R0,[A3+16]
    MOV R1,[A3+18]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_terminal_u32_eq_zero_291
    MOV R0,#0
    JMP cepl_terminal_u32_eq_done_292
cepl_terminal_u32_eq_zero_291:
    MOV R0,#1
cepl_terminal_u32_eq_done_292:
    JZ R0,cepl_terminal_if_end_290
    MOV R0,#262
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_290:
    MOV R0,#255
    MOV [A3+60],R0
cepl_terminal_while_begin_293:
    MOV R0,[A3+64]
    MOV R1,[A3+36]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_294
    MOV A0,A3
    ADD A0,#60
    MOV R0,[A0]
    SHR R0
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#64
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_293
cepl_terminal_while_end_294:
    MOV R0,#0
    MOV [A3+64],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
cepl_terminal_while_begin_295:
    MOV R0,[A3+64]
    MOV R1,[A3+52]
    LT R0,R1
    JZ R0,cepl_terminal_while_end_296
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+68],R0
    MOV R0,[A3+68]
    MOV [A3+72],R0
    MOV A0,A3
    ADD A0,#72
    MOV R0,[A0]
    MOV R1,[A3+60]
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+72]
    JZ R0,cepl_terminal_if_end_297
    MOV R0,#265
    JMP cepl_terminal_fn_glyphs_return_34
cepl_terminal_if_end_297:
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#64
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_terminal_while_begin_295
cepl_terminal_while_end_296:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_terminal_fn_pack16
    MOV R0,#2
    MOV R1,[A3+8]
    CALL A2,cepl_terminal_fn_pack8
    MOV R0,#3
    MOV R1,[A3+12]
    CALL A2,cepl_terminal_fn_pack8
    MOV R0,#4
    MOV R1,[A3+20]
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_terminal_fn_copy_tx
    MOV A0,A3
    ADD A0,#52
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    MOV R0,#3
    MOV R1,#15
    MOV R2,[A3+52]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_terminal_endpoint_bounded_298
    MOV R0,#0
    MOV R2,#1
    JMP cepl_terminal_endpoint_done_299
cepl_terminal_endpoint_bounded_298:
    LEA A0,cepl_terminal_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_terminal_abi_after_300
    JMP A1
cepl_terminal_abi_after_300:
cepl_terminal_endpoint_done_299:
    MOV [A3+24],R2
    MOV R0,[A3+24]
cepl_terminal_fn_glyphs_return_34:
    MOV A2,[A3]
    ADD A3,#76
    RET A2
; ---- language scalar data ----
cepl_terminal_data_ready: .word 0
cepl_terminal_data_cap_cols: .word 0
cepl_terminal_data_cap_rows: .word 0
cepl_terminal_data_cap_model: .word 0
cepl_terminal_data_cap_colors: .word 0
cepl_terminal_data_cap_palette: .word 0
cepl_terminal_data_cap_active: .word 0
cepl_terminal_data_cap_count: .word 0
cepl_terminal_data_write_pos: .word 0
cepl_terminal_data_read_pos: .word 0
cepl_terminal_data_input_ep: .word 0
cepl_terminal_data_input_op: .word 0
; ---- language arrays ----
cepl_terminal_array_tx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_terminal_array_rx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_terminal_array_caps: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_terminal_array_textbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_terminal_array_saved_input: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_terminal_array_input_frame: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
