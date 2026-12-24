cepl_vector_fn_query:
    ADD A3,#-32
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
    MOV [A3+28],R0
    MOV R0,#0
    LEA A1,cepl_vector_data_cap_items
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_vector_data_cap_x
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_vector_data_cap_y
    MOV [A1],R0
    MOV R0,#0
    LEA A1,cepl_vector_data_cap_flags
    MOV [A1],R0
    MOV R0,#5
    MOV R1,#9
    MOV R2,#0
    MOV R3,#4
    LT R3,R2
    JZ R3,cepl_vector_endpoint_bounded_13
    MOV R0,#0
    MOV R2,#1
    JMP cepl_vector_endpoint_done_14
cepl_vector_endpoint_bounded_13:
    LEA A0,cepl_vector_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_vector_abi_after_15
    JMP A1
cepl_vector_abi_after_15:
cepl_vector_endpoint_done_14:
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_vector_if_end_16
    MOV R0,[A3+4]
    JMP cepl_vector_fn_query_return_0
cepl_vector_if_end_16:
    MOV R0,#5
    MOV R1,#10
    MOV R2,#8
    MOV R3,#8
    LT R3,R2
    JZ R3,cepl_vector_endpoint_bounded_17
    MOV R0,#0
    MOV R2,#1
    JMP cepl_vector_endpoint_done_18
cepl_vector_endpoint_bounded_17:
    LEA A0,cepl_vector_array_rx
    MOV A1,#ABI_EP_RECV
    LEA A2,cepl_vector_abi_after_19
    JMP A1
cepl_vector_abi_after_19:
cepl_vector_endpoint_done_18:
    MOV [A3+8],R0
    MOV [A3+4],R2
    MOV R0,[A3+4]
    JZ R0,cepl_vector_if_end_20
    MOV R0,[A3+4]
    JMP cepl_vector_fn_query_return_0
cepl_vector_if_end_20:
    MOV R0,[A3+8]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cepl_vector_if_end_21
    MOV R0,#257
    JMP cepl_vector_fn_query_return_0
cepl_vector_if_end_21:
    LEA A0,cepl_vector_array_rx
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
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#6
    MOV R0,[A0]
    MOV [A3+28],R0
    MOV R0,[A3+16]
    MOV R1,#256
    LT R0,R1
    JZ R0,cepl_vector_if_end_22
    MOV R0,#257
    JMP cepl_vector_fn_query_return_0
cepl_vector_if_end_22:
    MOV R0,[A3+20]
    JZ R0,cepl_vector_eq_zero_true_24
    JMP cepl_vector_if_end_23
cepl_vector_eq_zero_true_24:
    MOV R0,#257
    JMP cepl_vector_fn_query_return_0
cepl_vector_if_end_23:
    MOV R0,[A3+24]
    JZ R0,cepl_vector_eq_zero_true_26
    JMP cepl_vector_if_end_25
cepl_vector_eq_zero_true_26:
    MOV R0,#257
    JMP cepl_vector_fn_query_return_0
cepl_vector_if_end_25:
    MOV R0,[A3+16]
    LEA A1,cepl_vector_data_cap_items
    MOV [A1],R0
    MOV R0,[A3+20]
    LEA A1,cepl_vector_data_cap_x
    MOV [A1],R0
    MOV R0,[A3+24]
    LEA A1,cepl_vector_data_cap_y
    MOV [A1],R0
    MOV R0,[A3+28]
    LEA A1,cepl_vector_data_cap_flags
    MOV [A1],R0
    MOV R0,#0
cepl_vector_fn_query_return_0:
    MOV A2,[A3]
    ADD A3,#32
    RET A2
cepl_vector_fn_maxitems:
    LEA A0,cepl_vector_data_cap_items
    MOV R0,[A0]
cepl_vector_fn_maxitems_return_1:
    RET A2
cepl_vector_fn_aspectx:
    LEA A0,cepl_vector_data_cap_x
    MOV R0,[A0]
cepl_vector_fn_aspectx_return_2:
    RET A2
cepl_vector_fn_aspecty:
    LEA A0,cepl_vector_data_cap_y
    MOV R0,[A0]
cepl_vector_fn_aspecty_return_3:
    RET A2
cepl_vector_fn_flags:
    LEA A0,cepl_vector_data_cap_flags
    MOV R0,[A0]
cepl_vector_fn_flags_return_4:
    RET A2
cepl_vector_fn_pack_rgb:
    ADD A3,#-20
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A0,A3
    ADD A0,#8
    MOV R1,#1
    MOV A1,#0
cepl_vector_local_fill_27:
    JZ R1,cepl_vector_local_fill_done_28
    MOV [A0],A1
    ADD A0,#4
    ADD R1,#-1
    JMP cepl_vector_local_fill_27
cepl_vector_local_fill_done_28:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV R0,#65535
    MOV R1,#255
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    MOV R2,R1
    SUB R2,R3
    JZ R2,cepl_vector_u32_lt_heq_30
    LT R1,R3
    MOV R0,R1
    JMP cepl_vector_u32_lt_done_31
cepl_vector_u32_lt_heq_30:
    MOV R2,[A3+4]
    MOV R3,[A3+6]
    LT R0,R2
cepl_vector_u32_lt_done_31:
    JZ R0,cepl_vector_if_end_29
    MOV R0,#256
    JMP cepl_vector_fn_pack_rgb_return_5
cepl_vector_if_end_29:
    MOV A0,A3
    ADD A0,#8
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#8
    MOV A1,[A0]
    MOV A0,[A3]
    ADD A3,#4
    MOV [A0],A1
    MOV A0,A3
    ADD A0,#8
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_vector_array_tx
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
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_vector_array_tx
    ADD A0,#1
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
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_vector_array_tx
    ADD A0,#2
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
    MOV R0,#0
cepl_vector_fn_pack_rgb_return_5:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_vector_fn_pack_xy:
    ADD A3,#-20
    MOV [A3],R0
    MOV [A3+4],R1
    MOV A0,A3
    ADD A0,#8
    MOV R1,#2
    MOV R2,#0
cepl_vector_local_fill_32:
    JZ R1,cepl_vector_local_fill_done_33
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JMP cepl_vector_local_fill_32
cepl_vector_local_fill_done_33:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+16],R0
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A3]
    MOV [A0],R0
    MOV A0,A3
    ADD A0,#8
    ADD A0,#2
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
    LEA A0,cepl_vector_array_tx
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
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_vector_array_tx
    ADD A0,#1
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
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#2
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_vector_array_tx
    ADD A0,#2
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
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    ADD A0,#3
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+16],R0
    LEA A0,cepl_vector_array_tx
    ADD A0,#3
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
cepl_vector_fn_pack_xy_return_6:
    ADD A3,#20
    RET A2
cepl_vector_fn_clear:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_vector_fn_pack_rgb
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_vector_if_end_34
    MOV R0,[A3+8]
    JMP cepl_vector_fn_clear_return_7
cepl_vector_if_end_34:
    MOV R0,#5
    MOV R1,#3
    MOV R2,#3
    MOV R3,#4
    LT R3,R2
    JZ R3,cepl_vector_endpoint_bounded_35
    MOV R0,#0
    MOV R2,#1
    JMP cepl_vector_endpoint_done_36
cepl_vector_endpoint_bounded_35:
    LEA A0,cepl_vector_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_vector_abi_after_37
    JMP A1
cepl_vector_abi_after_37:
cepl_vector_endpoint_done_36:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_vector_fn_clear_return_7:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_vector_fn_begin:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#5
    MOV R1,#11
    MOV R2,#0
    MOV R3,#4
    LT R3,R2
    JZ R3,cepl_vector_endpoint_bounded_38
    MOV R0,#0
    MOV R2,#1
    JMP cepl_vector_endpoint_done_39
cepl_vector_endpoint_bounded_38:
    LEA A0,cepl_vector_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_vector_abi_after_40
    JMP A1
cepl_vector_abi_after_40:
cepl_vector_endpoint_done_39:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_vector_fn_begin_return_8:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_vector_fn_color:
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,cepl_vector_fn_pack_rgb
    MOV [A3+8],R0
    MOV R0,[A3+8]
    JZ R0,cepl_vector_if_end_41
    MOV R0,[A3+8]
    JMP cepl_vector_fn_color_return_9
cepl_vector_if_end_41:
    MOV R0,#5
    MOV R1,#4
    MOV R2,#3
    MOV R3,#4
    LT R3,R2
    JZ R3,cepl_vector_endpoint_bounded_42
    MOV R0,#0
    MOV R2,#1
    JMP cepl_vector_endpoint_done_43
cepl_vector_endpoint_bounded_42:
    LEA A0,cepl_vector_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_vector_abi_after_44
    JMP A1
cepl_vector_abi_after_44:
cepl_vector_endpoint_done_43:
    MOV [A3+8],R2
    MOV R0,[A3+8]
cepl_vector_fn_color_return_9:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_vector_fn_move:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    CALL A2,cepl_vector_fn_pack_xy
    MOV R0,#5
    MOV R1,#5
    MOV R2,#4
    MOV R3,#4
    LT R3,R2
    JZ R3,cepl_vector_endpoint_bounded_45
    MOV R0,#0
    MOV R2,#1
    JMP cepl_vector_endpoint_done_46
cepl_vector_endpoint_bounded_45:
    LEA A0,cepl_vector_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_vector_abi_after_47
    JMP A1
cepl_vector_abi_after_47:
cepl_vector_endpoint_done_46:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_vector_fn_move_return_10:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_vector_fn_line:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    CALL A2,cepl_vector_fn_pack_xy
    MOV R0,#5
    MOV R1,#6
    MOV R2,#4
    MOV R3,#4
    LT R3,R2
    JZ R3,cepl_vector_endpoint_bounded_48
    MOV R0,#0
    MOV R2,#1
    JMP cepl_vector_endpoint_done_49
cepl_vector_endpoint_bounded_48:
    LEA A0,cepl_vector_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_vector_abi_after_50
    JMP A1
cepl_vector_abi_after_50:
cepl_vector_endpoint_done_49:
    MOV [A3+12],R2
    MOV R0,[A3+12]
cepl_vector_fn_line_return_11:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_vector_fn_end_scene:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV R0,#5
    MOV R1,#12
    MOV R2,#0
    MOV R3,#4
    LT R3,R2
    JZ R3,cepl_vector_endpoint_bounded_51
    MOV R0,#0
    MOV R2,#1
    JMP cepl_vector_endpoint_done_52
cepl_vector_endpoint_bounded_51:
    LEA A0,cepl_vector_array_tx
    MOV A1,#ABI_EP_SEND
    LEA A2,cepl_vector_abi_after_53
    JMP A1
cepl_vector_abi_after_53:
cepl_vector_endpoint_done_52:
    MOV [A3+4],R2
    MOV R0,[A3+4]
cepl_vector_fn_end_scene_return_12:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
; ---- language scalar data ----
cepl_vector_data_cap_items: .word 0
cepl_vector_data_cap_x: .word 0
cepl_vector_data_cap_y: .word 0
cepl_vector_data_cap_flags: .word 0
; ---- language arrays ----
cepl_vector_array_tx: .byte 0,0,0,0
cepl_vector_array_rx: .byte 0,0,0,0,0,0,0,0
