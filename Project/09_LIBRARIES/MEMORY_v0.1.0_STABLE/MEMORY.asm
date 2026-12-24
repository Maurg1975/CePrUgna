cepl_memory_fn_info:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_17
    JMP cepl_memory_dynmem_info_missing_15
cepl_memory_dynmem_magic2_17:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_17_ok
    JMP cepl_memory_dynmem_info_missing_15
cepl_memory_dynmem_magic2_17_ok:
    MOV A1,#ABI_MEM_GET_INFO
    LEA A2,cepl_memory_abi_after_18
    JMP A1
cepl_memory_abi_after_18:
    LEA A0,cepl_memory_data_mem_major
    MOV [A0],R0
    LEA A0,cepl_memory_data_mem_minor
    MOV [A0],R1
    LEA A0,cepl_memory_data_mem_features
    MOV [A0],R2
    LEA A0,cepl_memory_data_mem_limits
    MOV [A0],R3
    MOV R0,#0
    MOV [A3+4],R0
    JMP cepl_memory_dynmem_info_done_16
cepl_memory_dynmem_info_missing_15:
    MOV A0,#0
    MOV R0,#0
    LEA A1,cepl_memory_data_mem_major
    MOV [A1],R0
    LEA A1,cepl_memory_data_mem_minor
    MOV [A1],R0
    LEA A1,cepl_memory_data_mem_features
    MOV [A1],R0
    LEA A1,cepl_memory_data_mem_limits
    MOV [A1],R0
    MOV R2,#0xFFFF
    MOV [A3+4],R2
cepl_memory_dynmem_info_done_16:
    MOV R0,[A3+4]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV R0,[A3+4]
cepl_memory_fn_info_return_0:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_memory_fn_status:
    LEA A0,cepl_memory_data_last_status
    MOV R0,[A0]
cepl_memory_fn_status_return_1:
    RET A2
cepl_memory_fn_major:
    LEA A0,cepl_memory_data_mem_major
    MOV R0,[A0]
cepl_memory_fn_major_return_2:
    RET A2
cepl_memory_fn_minor:
    LEA A0,cepl_memory_data_mem_minor
    MOV R0,[A0]
cepl_memory_fn_minor_return_3:
    RET A2
cepl_memory_fn_features:
    LEA A0,cepl_memory_data_mem_features
    MOV R0,[A0]
cepl_memory_fn_features_return_4:
    RET A2
cepl_memory_fn_limits:
    LEA A0,cepl_memory_data_mem_limits
    MOV R0,[A0]
cepl_memory_fn_limits_return_5:
    RET A2
cepl_memory_fn_alloc:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_21
    JMP cepl_memory_dynmem_alloc_missing_19
cepl_memory_dynmem_magic2_21:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_21_ok
    JMP cepl_memory_dynmem_alloc_missing_19
cepl_memory_dynmem_magic2_21_ok:
    MOV R0,[A3+4]
    MOV A1,#ABI_MEM_ALLOC
    LEA A2,cepl_memory_abi_after_22
    JMP A1
cepl_memory_abi_after_22:
    MOV R3,R2
    JZ R2,cepl_memory_dynmem_result_ok_23
    MOV A0,#0
cepl_memory_dynmem_result_ok_23:
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV [A3+12],R3
    JMP cepl_memory_dynmem_alloc_done_20
cepl_memory_dynmem_alloc_missing_19:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV R2,#0xFFFF
    MOV [A3+12],R2
cepl_memory_dynmem_alloc_done_20:
    MOV R0,[A3+12]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_memory_fn_alloc_return_6:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_memory_fn_mark:
    ADD A3,#-12
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_26
    JMP cepl_memory_dynmem_mark_missing_24
cepl_memory_dynmem_magic2_26:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_26_ok
    JMP cepl_memory_dynmem_mark_missing_24
cepl_memory_dynmem_magic2_26_ok:
    MOV A1,#ABI_MEM_MARK
    LEA A2,cepl_memory_abi_after_27
    JMP A1
cepl_memory_abi_after_27:
    MOV R3,R2
    JZ R2,cepl_memory_dynmem_result_ok_28
    MOV A0,#0
cepl_memory_dynmem_result_ok_28:
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV [A3+8],R3
    JMP cepl_memory_dynmem_mark_done_25
cepl_memory_dynmem_mark_missing_24:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV R2,#0xFFFF
    MOV [A3+8],R2
cepl_memory_dynmem_mark_done_25:
    MOV R0,[A3+8]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
cepl_memory_fn_mark_return_7:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_memory_fn_release:
    ADD A3,#-12
    MOV [A3],A2
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+8],R0
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_31
    JMP cepl_memory_dynmem_release_missing_29
cepl_memory_dynmem_magic2_31:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_31_ok
    JMP cepl_memory_dynmem_release_missing_29
cepl_memory_dynmem_magic2_31_ok:
    MOV A1,#ABI_MEM_RELEASE
    LEA A2,cepl_memory_abi_after_32
    JMP A1
cepl_memory_abi_after_32:
    MOV R3,R2
    JZ R2,cepl_memory_dynmem_result_ok_33
    MOV A0,#0
cepl_memory_dynmem_result_ok_33:
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV [A3+8],R3
    JMP cepl_memory_dynmem_release_done_30
cepl_memory_dynmem_release_missing_29:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV R0,#0
    MOV R2,#0xFFFF
    MOV [A3+8],R2
cepl_memory_dynmem_release_done_30:
    MOV R0,[A3+8]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV R0,[A3+8]
cepl_memory_fn_release_return_8:
    MOV A2,[A3]
    ADD A3,#12
    RET A2
cepl_memory_fn_reset:
    ADD A3,#-8
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_36
    JMP cepl_memory_dynmem_reset_missing_34
cepl_memory_dynmem_magic2_36:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_36_ok
    JMP cepl_memory_dynmem_reset_missing_34
cepl_memory_dynmem_magic2_36_ok:
    MOV A1,#ABI_MEM_RESET
    LEA A2,cepl_memory_abi_after_37
    JMP A1
cepl_memory_abi_after_37:
    MOV [A3+4],R2
    JMP cepl_memory_dynmem_reset_done_35
cepl_memory_dynmem_reset_missing_34:
    MOV A0,#0
    MOV R0,#0
    MOV R2,#0xFFFF
    MOV [A3+4],R2
cepl_memory_dynmem_reset_done_35:
    MOV R0,[A3+4]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV R0,[A3+4]
cepl_memory_fn_reset_return_9:
    MOV A2,[A3]
    ADD A3,#8
    RET A2
cepl_memory_fn_pool_create:
    ADD A3,#-24
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+8],R1
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+20],R0
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_41
    JMP cepl_memory_dynmem_pc_missing_38
cepl_memory_dynmem_magic2_41:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_41_ok
    JMP cepl_memory_dynmem_pc_missing_38
cepl_memory_dynmem_magic2_41_ok:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV A1,#ABI_POOL_CREATE
    LEA A2,cepl_memory_abi_after_42
    JMP A1
cepl_memory_abi_after_42:
    MOV R3,R2
    JZ R2,cepl_memory_dynmem_pc_ok_40
    MOV R0,#0
    MOV A0,#0
cepl_memory_dynmem_pc_ok_40:
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV [A3+12],R0
    MOV [A3+20],R3
    JMP cepl_memory_dynmem_pc_done_39
cepl_memory_dynmem_pc_missing_38:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#16
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    MOV R2,#0xFFFF
    MOV [A3+20],R2
cepl_memory_dynmem_pc_done_39:
    MOV R0,[A3+20]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#16
    MOV A0,[A1]
    LEA A1,cepl_memory_data_last_pool_base
    MOV [A1],A0
    MOV R0,[A3+20]
    JZ R0,cepl_memory_if_end_43
    MOV R0,#65535
    JMP cepl_memory_fn_pool_create_return_10
cepl_memory_if_end_43:
    MOV R0,[A3+12]
cepl_memory_fn_pool_create_return_10:
    MOV A2,[A3]
    ADD A3,#24
    RET A2
cepl_memory_fn_pool_base:
    LEA A1,cepl_memory_data_last_pool_base
    MOV A0,[A1]
cepl_memory_fn_pool_base_return_11:
    RET A2
cepl_memory_fn_pool_get:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_46
    JMP cepl_memory_dynmem_pg_missing_44
cepl_memory_dynmem_magic2_46:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_46_ok
    JMP cepl_memory_dynmem_pg_missing_44
cepl_memory_dynmem_magic2_46_ok:
    MOV R0,[A3+4]
    MOV A1,#ABI_POOL_GET
    LEA A2,cepl_memory_abi_after_47
    JMP A1
cepl_memory_abi_after_47:
    MOV R3,R2
    JZ R2,cepl_memory_dynmem_result_ok_48
    MOV A0,#0
cepl_memory_dynmem_result_ok_48:
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV [A3+12],R3
    JMP cepl_memory_dynmem_pg_done_45
cepl_memory_dynmem_pg_missing_44:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV R2,#0xFFFF
    MOV [A3+12],R2
cepl_memory_dynmem_pg_done_45:
    MOV R0,[A3+12]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
cepl_memory_fn_pool_get_return_12:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
cepl_memory_fn_pool_free:
    ADD A3,#-20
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
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_51
    JMP cepl_memory_dynmem_pf_missing_49
cepl_memory_dynmem_magic2_51:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_51_ok
    JMP cepl_memory_dynmem_pf_missing_49
cepl_memory_dynmem_magic2_51_ok:
    MOV R0,[A3+4]
    MOV A1,A3
    ADD A1,#8
    MOV A0,[A1]
    MOV A1,#ABI_POOL_FREE
    LEA A2,cepl_memory_abi_after_52
    JMP A1
cepl_memory_abi_after_52:
    MOV R3,R2
    JZ R2,cepl_memory_dynmem_result_ok_53
    MOV A0,#0
cepl_memory_dynmem_result_ok_53:
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV [A3+16],R3
    JMP cepl_memory_dynmem_pf_done_50
cepl_memory_dynmem_pf_missing_49:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#12
    MOV [A1],A0
    MOV R0,#0
    MOV R2,#0xFFFF
    MOV [A3+16],R2
cepl_memory_dynmem_pf_done_50:
    MOV R0,[A3+16]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV R0,[A3+16]
cepl_memory_fn_pool_free_return_13:
    MOV A2,[A3]
    ADD A3,#20
    RET A2
cepl_memory_fn_pool_destroy:
    ADD A3,#-16
    MOV [A3],A2
    MOV [A3+4],R0
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV [A3+12],R0
    MOV A0,#MEMABI_MAGIC_ADDR
    MOV R0,[A0]
    MOV R1,#0x4D44
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_56
    JMP cepl_memory_dynmem_pd_missing_54
cepl_memory_dynmem_magic2_56:
    MOV R0,[A0+2]
    MOV R1,#0x3141
    SUB R0,R1
    JZ R0,cepl_memory_dynmem_magic2_56_ok
    JMP cepl_memory_dynmem_pd_missing_54
cepl_memory_dynmem_magic2_56_ok:
    MOV R0,[A3+4]
    MOV A1,#ABI_POOL_DESTROY
    LEA A2,cepl_memory_abi_after_57
    JMP A1
cepl_memory_abi_after_57:
    MOV R3,R2
    JZ R2,cepl_memory_dynmem_result_ok_58
    MOV A0,#0
cepl_memory_dynmem_result_ok_58:
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV [A3+12],R3
    JMP cepl_memory_dynmem_pd_done_55
cepl_memory_dynmem_pd_missing_54:
    MOV A0,#0
    MOV A1,A3
    ADD A1,#8
    MOV [A1],A0
    MOV R0,#0
    MOV R2,#0xFFFF
    MOV [A3+12],R2
cepl_memory_dynmem_pd_done_55:
    MOV R0,[A3+12]
    LEA A1,cepl_memory_data_last_status
    MOV [A1],R0
    MOV R0,[A3+12]
cepl_memory_fn_pool_destroy_return_14:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
; ---- language scalar data ----
cepl_memory_data_last_status: .word 0
cepl_memory_data_last_pool_base: .word 0,0
cepl_memory_data_mem_major: .word 0
cepl_memory_data_mem_minor: .word 0
cepl_memory_data_mem_features: .word 0
cepl_memory_data_mem_limits: .word 0
