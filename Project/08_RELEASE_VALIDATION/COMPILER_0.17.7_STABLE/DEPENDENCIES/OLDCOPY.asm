cepl_oldcopy_fn_copy:
    ADD A3,#-16
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    MOV A2,A3
    ADD A2,#8
    MOV [A2],A1
    MOV [A3+12],R0
    MOV R3,[A3+12]
    JZ R3,cepl_oldcopy_copy_empty_1
    ADD A3,#-8
    MOV A1,A3
    ADD A1,#12
    MOV A0,[A1]
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#16
    MOV A1,[A0]
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A1
    MOV A0,[A3]
    MOV A2,A3
    ADD A2,#4
    MOV A1,[A2]
    MOV R0,[A3+2]
    MOV R1,[A3+6]
    MOV R2,R0
    SUB R2,R1
    JZ R2,cepl_oldcopy_copy_cmp_done_2_low
    LT R0,R1
    MOV R2,R0
    JMP cepl_oldcopy_copy_cmp_done_2
cepl_oldcopy_copy_cmp_done_2_low:
    MOV R0,[A3]
    MOV R1,[A3+4]
    LT R0,R1
    MOV R2,R0
cepl_oldcopy_copy_cmp_done_2:
    ADD A3,#8
    JZ R2,cepl_oldcopy_copy_back_4
cepl_oldcopy_copy_forward_3:
cepl_oldcopy_copy_floop_5:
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
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JZ R3,cepl_oldcopy_copy_done_7
    JMP cepl_oldcopy_copy_floop_5
cepl_oldcopy_copy_back_4:
    MOV R2,R3
    ADD R2,#-1
    MOV R0,R2
    MOV R1,#0x8000
    LT R0,R1
    JZ R0,cepl_oldcopy_addr_u16_low_8
    ADD A0,R2
    JMP cepl_oldcopy_addr_u16_done_9
cepl_oldcopy_addr_u16_low_8:
    ADD R2,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R2
cepl_oldcopy_addr_u16_done_9:
    MOV R2,R3
    ADD R2,#-1
    MOV R0,R2
    MOV R1,#0x8000
    LT R0,R1
    JZ R0,cepl_oldcopy_addr_u16_low_10
    ADD A1,R2
    JMP cepl_oldcopy_addr_u16_done_11
cepl_oldcopy_addr_u16_low_10:
    ADD R2,#-32768
    ADD A1,#16384
    ADD A1,#16384
    ADD A1,R2
cepl_oldcopy_addr_u16_done_11:
cepl_oldcopy_copy_bloop_6:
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
    ADD R3,#-1
    JZ R3,cepl_oldcopy_copy_done_7
    ADD A0,#-1
    ADD A1,#-1
    JMP cepl_oldcopy_copy_bloop_6
cepl_oldcopy_copy_empty_1:
cepl_oldcopy_copy_done_7:
cepl_oldcopy_fn_copy_return_0:
    MOV A2,[A3]
    ADD A3,#16
    RET A2
