cepl_raster_fn_query:
    ADD A3,#-28
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#0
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
    MOV R0,#0
    LEA A1,cepl_raster_data_cap_w
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_raster_data_cap_h
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_raster_data_cap_formats
    MOV [A1],R0
    MOV R0,#6
    MOV R1,#7
    MOV R2,#0
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_raster_endpoint_bounded_14
    MOV R0,#0
    MOV R2,#1
    JMP cepl_raster_endpoint_done_15
cepl_raster_endpoint_bounded_14:
    LEA A0,cepl_raster_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_raster_abi_after_16
    JMP A1
cepl_raster_abi_after_16:
cepl_raster_endpoint_done_15:
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_raster_if_end_17
    MOV R0,[A3+4]
    JMP cepl_raster_fn_query_return_0
cepl_raster_if_end_17:
    MOV R0,#6
    MOV R1,#8
    MOV R2,#6
    MOV R3,#6
    LT R3,R2
    JZ R3,cepl_raster_endpoint_bounded_18
    MOV R0,#0
    MOV R2,#1
    JMP cepl_raster_endpoint_done_19
cepl_raster_endpoint_bounded_18:
    LEA A0,cepl_raster_array_rx
    MOV A1,#ABI_EP_RECV
    LEA A2,cepl_raster_abi_after_20
    JMP A1
cepl_raster_abi_after_20:
cepl_raster_endpoint_done_19:
    MOV [A3+8],R0
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_raster_if_end_21
    MOV R0,[A3+4]
    JMP cepl_raster_fn_query_return_0
cepl_raster_if_end_21:
    MOV R0,[A3+8]
    MOV R1,#6
    SUB R0,R1
    JZ R0,cepl_raster_if_end_22
    MOV R0,#257
    JMP cepl_raster_fn_query_return_0
cepl_raster_if_end_22:
    LEA A0,cepl_raster_array_rx
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+16],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV R0,[A3+16]
    JZ R0,cepl_raster_eq_zero_true_24
    JMP cepl_raster_if_end_23
cepl_raster_eq_zero_true_24:
    MOV R0,#257
    JMP cepl_raster_fn_query_return_0
cepl_raster_if_end_23:
    MOV R0,[A3+20]
    JZ R0,cepl_raster_eq_zero_true_26
    JMP cepl_raster_if_end_25
cepl_raster_eq_zero_true_26:
    MOV R0,#257
    JMP cepl_raster_fn_query_return_0
cepl_raster_if_end_25:
    MOV R0,[A3+24]
    JZ R0,cepl_raster_eq_zero_true_28
    JMP cepl_raster_if_end_27
cepl_raster_eq_zero_true_28:
    MOV R0,#257
    JMP cepl_raster_fn_query_return_0
cepl_raster_if_end_27:
    MOV R0,#7
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_raster_if_end_29
    MOV R0,#257
    JMP cepl_raster_fn_query_return_0
cepl_raster_if_end_29:
    MOV R0,[A3+16]
    LEA A1,cepl_raster_data_cap_w
    MOV [A1],R0
    MOV R0,[A3+20]
    LEA A1,cepl_raster_data_cap_h
    MOV [A1],R0
    MOV R0,[A3+24]
    LEA A1,cepl_raster_data_cap_formats
    MOV [A1],R0
    MOV R0,#0
cepl_raster_fn_query_return_0:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_raster_fn_width:
    LEA A0,cepl_raster_data_cap_w
    MOV R0,[A0]
cepl_raster_fn_width_return_1:
    RET A2
cepl_raster_fn_height:
    LEA A0,cepl_raster_data_cap_h
    MOV R0,[A0]
cepl_raster_fn_height_return_2:
    RET A2
cepl_raster_fn_formats:
    LEA A0,cepl_raster_data_cap_formats
    MOV R0,[A0]
cepl_raster_fn_formats_return_3:
    RET A2
cepl_raster_fn_pack16:
    ADD A3,#-24
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_raster_local_fill_30:
    JZ R1,cepl_raster_local_fill_done_31
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_raster_local_fill_30
cepl_raster_local_fill_done_31:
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
    LEA A0,cepl_raster_array_tx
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
    LEA A0,cepl_raster_array_tx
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
cepl_raster_fn_pack16_return_4:
    ADD A3,#24
    RET A2
cepl_raster_fn_pack8:
    ADD A3,#-20
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV R2,#0
cepl_raster_local_fill_32:
    JZ R1,cepl_raster_local_fill_done_33
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_raster_local_fill_32
cepl_raster_local_fill_done_33:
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
    LEA A0,cepl_raster_array_tx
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
cepl_raster_fn_pack8_return_5:
    ADD A3,#20
    RET A2
cepl_raster_fn_pack_rgb:
    ADD A3,#-28
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A0
    MOV A0,A3
    ADD A0,#12
    MOV R1,#1
    MOV A1,#0
cepl_raster_local_fill_34:
    JZ R1,cepl_raster_local_fill_done_35
    MOV [A0],A1
    ADD A0,#4
    ADD R1,#-1
    JMP cepl_raster_local_fill_34
cepl_raster_local_fill_done_35:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
    MOV R0,#0
    MOV [A3+24],R0
    MOV R0,#65535
    MOV R1,#255
    MOV R2,[A3+8]
    MOV R3,[A3+10]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_raster_u32_lt_heq_37
    LT R1,R3
    MOV R0,R1
    JMP cepl_raster_u32_lt_done_38
cepl_raster_u32_lt_heq_37:
    MOV R2,[A3+8]
    MOV R3,[A3+10]
    LT R0,R2
cepl_raster_u32_lt_done_38:
    JZ R0,cepl_raster_if_end_36
    MOV R0,#256
    JMP cepl_raster_fn_pack_rgb_return_6
cepl_raster_if_end_36:
    MOV A0,A3
    ADD A0,#12
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#12
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A0,A3
    ADD A0,#12
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    LEA A0,cepl_raster_array_tx
    MOV R1,[A3+24]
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
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    LEA A0,cepl_raster_array_tx
    MOV R1,[A3+24]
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
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+20],R0
    LEA A0,cepl_raster_array_tx
    MOV R1,[A3+24]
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
    MOV R0,#0
cepl_raster_fn_pack_rgb_return_6:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_raster_fn_check_point:
    ADD A3,#-8
    MOV [A3],R0
    MOV [A3+4],R1
    LEA A0,cepl_raster_data_cap_w
    MOV R0,[A0]
    JZ R0,cepl_raster_eq_zero_true_40
    JMP cepl_raster_if_end_39
cepl_raster_eq_zero_true_40:
    MOV R0,#258
    JMP cepl_raster_fn_check_point_return_7
cepl_raster_if_end_39:
    MOV R0,[A3]
    LEA A1,cepl_raster_data_cap_w
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_raster_if_end_41
    MOV R0,[A3+4]
    LEA A1,cepl_raster_data_cap_h
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cepl_raster_if_end_42
    MOV R0,#0
    JMP cepl_raster_fn_check_point_return_7
cepl_raster_if_end_42:
cepl_raster_if_end_41:
    MOV R0,#259
cepl_raster_fn_check_point_return_7:
    ADD A3,#8
    RET A2
cepl_raster_fn_copy_bytes:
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
    MOV R0,#0
    MOV [A3+24],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
    MOV R0,[A3+4]
    MOV [A3+20],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#28
    MOV [A1],A0
cepl_raster_while_begin_43:
    MOV R0,[A3+16]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_raster_while_end_44
    MOV A1,A3
    ADD A1,#28
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    LEA A0,cepl_raster_array_tx
    MOV R1,[A3+20]
    ADD A0,R1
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
    ADD A1,#28
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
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
    JMP cepl_raster_while_begin_43
cepl_raster_while_end_44:
cepl_raster_fn_copy_bytes_return_8:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_raster_fn_clear:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    LEA A0,cepl_raster_data_cap_w
    MOV R0,[A0]
    JZ R0,cepl_raster_eq_zero_true_46
    JMP cepl_raster_if_end_45
cepl_raster_eq_zero_true_46:
    MOV R0,#258
    JMP cepl_raster_fn_clear_return_9
cepl_raster_if_end_45:
    MOV R0,#0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_raster_fn_pack_rgb
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_raster_if_end_47
    MOV R0,[A3+8]
    JMP cepl_raster_fn_clear_return_9
cepl_raster_if_end_47:
    MOV R0,#6
    MOV R1,#3
    MOV R2,#3
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_raster_endpoint_bounded_48
    MOV R0,#0
    MOV R2,#1
    JMP cepl_raster_endpoint_done_49
cepl_raster_endpoint_bounded_48:
    LEA A0,cepl_raster_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_raster_abi_after_50
    JMP A1
cepl_raster_abi_after_50:
cepl_raster_endpoint_done_49:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_raster_fn_clear_return_9:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_raster_fn_plot:
    ADD A3,#-20
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    CALL A2,cepl_raster_fn_check_point
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_raster_if_end_51
    MOV R0,[A3+16]
    JMP cepl_raster_fn_plot_return_10
cepl_raster_if_end_51:
    MOV R0,#4
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_raster_fn_pack_rgb
    MOV [A3+16],R0
    MOV R0,[A3+16]
    JZ R0,cepl_raster_if_end_52
    MOV R0,[A3+16]
    JMP cepl_raster_fn_plot_return_10
cepl_raster_if_end_52:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#2
    MOV R1,[A3+8]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#6
    MOV R1,#5
    MOV R2,#7
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_raster_endpoint_bounded_53
    MOV R0,#0
    MOV R2,#1
    JMP cepl_raster_endpoint_done_54
cepl_raster_endpoint_bounded_53:
    LEA A0,cepl_raster_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_raster_abi_after_55
    JMP A1
cepl_raster_abi_after_55:
cepl_raster_endpoint_done_54:
    MOV [A3+16],R2
    MOV R0,[A3+16]
cepl_raster_fn_plot_return_10:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_raster_fn_span:
    ADD A3,#-28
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
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    CALL A2,cepl_raster_fn_check_point
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_raster_if_end_56
    MOV R0,[A3+20]
    JMP cepl_raster_fn_span_return_11
cepl_raster_if_end_56:
    MOV R0,[A3+12]
    JZ R0,cepl_raster_eq_zero_true_58
    JMP cepl_raster_if_end_57
cepl_raster_eq_zero_true_58:
    MOV R0,#259
    JMP cepl_raster_fn_span_return_11
cepl_raster_if_end_57:
    LEA A0,cepl_raster_data_cap_w
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    MOV R1,[A3+4]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+24]
    MOV R1,[A3+12]
    LT R0,R1
    JZ R0,cepl_raster_if_end_59
    MOV R0,#259
    JMP cepl_raster_fn_span_return_11
cepl_raster_if_end_59:
    MOV R0,#6
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    CALL A2,cepl_raster_fn_pack_rgb
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_raster_if_end_60
    MOV R0,[A3+20]
    JMP cepl_raster_fn_span_return_11
cepl_raster_if_end_60:
    MOV R0,#0
    MOV R1,[A3+4]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#2
    MOV R1,[A3+8]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#4
    MOV R1,[A3+12]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#6
    MOV R1,#6
    MOV R2,#9
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_raster_endpoint_bounded_61
    MOV R0,#0
    MOV R2,#1
    JMP cepl_raster_endpoint_done_62
cepl_raster_endpoint_bounded_61:
    LEA A0,cepl_raster_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_raster_abi_after_63
    JMP A1
cepl_raster_abi_after_63:
cepl_raster_endpoint_done_62:
    MOV [A3+20],R2
    MOV R0,[A3+20]
cepl_raster_fn_span_return_11:
    MOV A2,[A3]
    ADD A3,#28
    RET A2
cepl_raster_fn_pixels:
    ADD A3,#-44
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A1
    MOV [A3+16],R1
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
    MOV R0,#0
    MOV [A3+36],R0
    MOV R0,#0
    MOV [A3+40],R0
    LEA A0,cepl_raster_data_cap_w
    MOV R0,[A0]
    JZ R0,cepl_raster_eq_zero_true_65
    JMP cepl_raster_if_end_64
cepl_raster_eq_zero_true_65:
    MOV R0,#258
    JMP cepl_raster_fn_pixels_return_12
cepl_raster_if_end_64:
    MOV R0,[A3+8]
    JZ R0,cepl_raster_eq_zero_true_67
    JMP cepl_raster_if_end_66
cepl_raster_eq_zero_true_67:
    MOV R0,#260
    JMP cepl_raster_fn_pixels_return_12
cepl_raster_if_end_66:
    MOV R0,#62
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_raster_if_end_68
    MOV R0,#260
    JMP cepl_raster_fn_pixels_return_12
cepl_raster_if_end_68:
    MOV R0,[A3+8]
    MOV [A3+24],R0
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,R0
    ADD R0,R0
    MOV [A0],R0
    MOV R0,[A3+16]
    MOV R1,[A3+24]
    LT R0,R1
    JZ R0,cepl_raster_if_end_69
    MOV R0,#260
    JMP cepl_raster_fn_pixels_return_12
cepl_raster_if_end_69:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_raster_u32_eq_zero_71
    MOV R0,#0
    JMP cepl_raster_u32_eq_done_72
cepl_raster_u32_eq_zero_71:
    MOV R0,#1
cepl_raster_u32_eq_done_72:
    JZ R0,cepl_raster_if_end_70
    MOV R0,#262
    JMP cepl_raster_fn_pixels_return_12
cepl_raster_if_end_70:
    MOV R0,#1
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_raster_fn_pack_rgb
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_raster_if_end_73
    MOV R0,[A3+20]
    JMP cepl_raster_fn_pixels_return_12
cepl_raster_if_end_73:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV A1,A3
    ADD A1,#32
    MOV [A1],A0
cepl_raster_while_begin_74:
    MOV R0,[A3+28]
    MOV R1,[A3+8]
    LT R0,R1
    JZ R0,cepl_raster_while_end_75
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+36],R0
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV R0,[A3+36]
    MOV R1,[A3+40]
    CALL A2,cepl_raster_fn_check_point
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_raster_if_end_76
    MOV R0,[A3+20]
    JMP cepl_raster_fn_pixels_return_12
cepl_raster_if_end_76:
    MOV A1,A3
    ADD A1,#32
    MOV A0,[A1]
    ADD A0,#4
    MOV [A1],A0
    MOV A0,A3
    ADD A0,#28
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP cepl_raster_while_begin_74
cepl_raster_while_end_75:
    MOV R0,#0
    MOV R1,[A3+8]
    CALL A2,cepl_raster_fn_pack8
    MOV R0,#4
    MOV R1,[A3+24]
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_raster_fn_copy_bytes
    MOV A0,A3
    ADD A0,#24
    MOV R0,[A0]
    ADD R0,#4
    MOV [A0],R0
    MOV R0,#6
    MOV R1,#9
    MOV R2,[A3+24]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_raster_endpoint_bounded_77
    MOV R0,#0
    MOV R2,#1
    JMP cepl_raster_endpoint_done_78
cepl_raster_endpoint_bounded_77:
    LEA A0,cepl_raster_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_raster_abi_after_79
    JMP A1
cepl_raster_abi_after_79:
cepl_raster_endpoint_done_78:
    MOV [A3+20],R2
    MOV R0,[A3+20]
cepl_raster_fn_pixels_return_12:
    MOV A2,[A3]
    ADD A3,#44
    RET A2
cepl_raster_fn_blit:
    ADD A3,#-56
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV [A3+8],R0
    MOV A2,A3
    ADD A2,#12
    MOV [A2],A1
    MOV [A3+16],R1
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
    MOV R0,#0
    MOV [A3+52],R0
    LEA A0,cepl_raster_data_cap_w
    MOV R0,[A0]
    JZ R0,cepl_raster_eq_zero_true_81
    JMP cepl_raster_if_end_80
cepl_raster_eq_zero_true_81:
    MOV R0,#258
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_80:
    MOV R0,[A3+4]
    MOV R1,[A3+6]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_raster_u32_eq_zero_83
    MOV R0,#0
    JMP cepl_raster_u32_eq_done_84
cepl_raster_u32_eq_zero_83:
    MOV R0,#1
cepl_raster_u32_eq_done_84:
    JZ R0,cepl_raster_if_end_82
    MOV R0,#262
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_82:
    MOV R0,[A3+12]
    MOV R1,[A3+14]
    MOV R2,#0
    MOV R3,#0
    SUB R0,R2
    SUB R1,R3
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    JZ R0,cepl_raster_u32_eq_zero_86
    MOV R0,#0
    JMP cepl_raster_u32_eq_done_87
cepl_raster_u32_eq_zero_86:
    MOV R0,#1
cepl_raster_u32_eq_done_87:
    JZ R0,cepl_raster_if_end_85
    MOV R0,#262
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_85:
    MOV R0,[A3+8]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cepl_raster_eq_true_90
    JMP cepl_raster_if_else_88
cepl_raster_eq_true_90:
    MOV R0,#1
    MOV [A3+48],R0
    MOV R0,#246
    MOV [A3+52],R0
    JMP cepl_raster_if_end_89
cepl_raster_if_else_88:
    MOV R0,[A3+8]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cepl_raster_eq_true_93
    JMP cepl_raster_if_else_91
cepl_raster_eq_true_93:
    MOV R0,#2
    MOV [A3+48],R0
    MOV R0,#123
    MOV [A3+52],R0
    JMP cepl_raster_if_end_92
cepl_raster_if_else_91:
    MOV R0,[A3+8]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cepl_raster_eq_true_96
    JMP cepl_raster_if_else_94
cepl_raster_eq_true_96:
    MOV R0,#4
    MOV [A3+48],R0
    MOV R0,#82
    MOV [A3+52],R0
    JMP cepl_raster_if_end_95
cepl_raster_if_else_94:
    MOV R0,#261
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_95:
cepl_raster_if_end_92:
cepl_raster_if_end_89:
    MOV A0,A3
    ADD A0,#48
    MOV R0,[A0]
    LEA A1,cepl_raster_data_cap_formats
    MOV R1,[A1]
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    MOV R0,[A3+48]
    JZ R0,cepl_raster_eq_zero_true_98
    JMP cepl_raster_if_end_97
cepl_raster_eq_zero_true_98:
    MOV R0,#261
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_97:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0]
    MOV [A3+24],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#4
    MOV R0,[A0]
    MOV [A3+32],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV [A3+36],R0
    MOV R0,[A3+24]
    MOV R1,[A3+28]
    CALL A2,cepl_raster_fn_check_point
    MOV [A3+20],R0
    MOV R0,[A3+20]
    JZ R0,cepl_raster_if_end_99
    MOV R0,[A3+20]
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_99:
    MOV R0,[A3+32]
    JZ R0,cepl_raster_eq_zero_true_101
    JMP cepl_raster_if_end_100
cepl_raster_eq_zero_true_101:
    MOV R0,#259
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_100:
    MOV R0,[A3+36]
    JZ R0,cepl_raster_eq_zero_true_103
    JMP cepl_raster_if_end_102
cepl_raster_eq_zero_true_103:
    MOV R0,#259
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_102:
    LEA A0,cepl_raster_data_cap_w
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    MOV R1,[A3+24]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_raster_if_end_104
    MOV R0,#259
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_104:
    LEA A0,cepl_raster_data_cap_h
    MOV R0,[A0]
    MOV [A3+40],R0
    MOV A0,A3
    ADD A0,#40
    MOV R0,[A0]
    MOV R1,[A3+28]
    SUB R0,R1
    MOV [A0],R0
    MOV R0,[A3+40]
    MOV R1,[A3+36]
    LT R0,R1
    JZ R0,cepl_raster_if_end_105
    MOV R0,#259
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_105:
    MOV R0,[A3+52]
    MOV R1,[A3+32]
    LT R0,R1
    JZ R0,cepl_raster_if_end_106
    MOV R0,#260
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_106:
    MOV R0,[A3+52]
    MOV R1,[A3+36]
    LT R0,R1
    JZ R0,cepl_raster_if_end_107
    MOV R0,#260
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_107:
    MOV R0,[A3+32]
    MOV [A3+44],R0
    MOV R0,[A3+44]
    MOV R1,[A3+36]
    MOV A1,#ABI_MUL
    LEA A2,cepl_raster_abi_after_108
    JMP A1
cepl_raster_abi_after_108:
    MOV [A3+44],R0
    MOV R0,[A3+52]
    MOV R1,[A3+44]
    LT R0,R1
    JZ R0,cepl_raster_if_end_109
    MOV R0,#260
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_109:
    MOV R0,[A3+44]
    MOV R1,[A3+8]
    MOV A1,#ABI_MUL
    LEA A2,cepl_raster_abi_after_110
    JMP A1
cepl_raster_abi_after_110:
    MOV [A3+44],R0
    MOV R0,[A3+16]
    MOV R1,[A3+44]
    SUB R0,R1
    JZ R0,cepl_raster_if_end_111
    MOV R0,#260
    JMP cepl_raster_fn_blit_return_13
cepl_raster_if_end_111:
    MOV R0,#0
    MOV R1,[A3+24]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#2
    MOV R1,[A3+28]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#4
    MOV R1,[A3+32]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#6
    MOV R1,[A3+36]
    CALL A2,cepl_raster_fn_pack16
    MOV R0,#8
    MOV R1,[A3+8]
    CALL A2,cepl_raster_fn_pack8
    MOV R0,#9
    MOV R1,[A3+44]
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    CALL A2,cepl_raster_fn_copy_bytes
    MOV A0,A3
    ADD A0,#44
    MOV R0,[A0]
    ADD R0,#9
    MOV [A0],R0
    MOV R0,#6
    MOV R1,#4
    MOV R2,[A3+44]
    MOV R3,#255
    LT R3,R2
    JZ R3,cepl_raster_endpoint_bounded_112
    MOV R0,#0
    MOV R2,#1
    JMP cepl_raster_endpoint_done_113
cepl_raster_endpoint_bounded_112:
    LEA A0,cepl_raster_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_raster_abi_after_114
    JMP A1
cepl_raster_abi_after_114:
cepl_raster_endpoint_done_113:
    MOV [A3+20],R2
    MOV R0,[A3+20]
cepl_raster_fn_blit_return_13:
    MOV A2,[A3]
    ADD A3,#56
    RET A2
; ---- language scalar data ----
cepl_raster_data_cap_w: .word 0
cepl_raster_data_cap_h: .word 0
cepl_raster_data_cap_formats: .word 0
; ---- language arrays ----
cepl_raster_array_tx: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
cepl_raster_array_rx: .byte 0,0,0,0,0,0
