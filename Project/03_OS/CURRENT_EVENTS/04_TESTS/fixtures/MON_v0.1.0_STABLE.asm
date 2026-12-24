; CePrUgna MON v0.1.0 RC4
; External interactive monitor for OS Shell 0.9.2 / Module Format 5.
; Namespace MON, command RUN. Hexadecimal numeric syntax by default.

.equ ABI_PUTC,     0x000100A0
.equ ABI_WRITE,    0x000100A4
.equ ABI_PARSE32,  0x000100B8
.equ ABI_PRINT16,  0x000100AC
.equ ABI_PRINT32,  0x000100BC
.equ ABI_READLINE, 0x000100CC

.org 0x00000000
module_base:
    .word 0x5043,0x354D
    .word 5
    .word 1
    .word module_descs-module_base
    .word module_name-module_base
    .word module_end-module_base
    .word 0
    .word 6
    .word 0x00CF
    .word 0,1,0

module_descs:
    .word name_run-module_base,cmd_run-module_base,0,0,sig_run-module_base

cmd_run:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,mon_main
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; MON REPL
; ---------------------------------------------------------------------------
mon_main:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,msg_banner
    CALL A2,puts
mon_loop:
    LEA A0,msg_prompt
    CALL A2,puts
    LEA A0,line_buf
    MOV R0,#160
    CALL A2,readline
    JZ R2,mon_line_ok
    LEA A0,msg_input_err
    CALL A2,puts
    JMP mon_loop
mon_line_ok:
    LEA A0,line_buf
    CALL A2,tokenize
    LEA A0,tok_count
    MOV R0,[A0]
    JZ R0,mon_loop

    ; ? / HELP
    LEA A0,line_buf
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,#63
    SUB R0,R1
    JZ R0,cmd_help
    LEA A0,line_buf
    LEA A1,s_help
    CALL A2,streq
    JZ R0,mon_chk_m
    JMP cmd_help
mon_chk_m:
    LEA A0,line_buf
    LEA A1,s_m
    CALL A2,streq
    JZ R0,mon_chk_mem
    JMP cmd_mem
mon_chk_mem:
    LEA A0,line_buf
    LEA A1,s_mem
    CALL A2,streq
    JZ R0,mon_chk_d
    JMP cmd_mem
mon_chk_d:
    LEA A0,line_buf
    LEA A1,s_d
    CALL A2,streq
    JZ R0,mon_chk_dis
    JMP cmd_dis
mon_chk_dis:
    LEA A0,line_buf
    LEA A1,s_dis
    CALL A2,streq
    JZ R0,mon_chk_h
    JMP cmd_dis
mon_chk_h:
    LEA A0,line_buf
    LEA A1,s_h
    CALL A2,streq
    JZ R0,mon_chk_hunt
    JMP cmd_hunt
mon_chk_hunt:
    LEA A0,line_buf
    LEA A1,s_hunt
    CALL A2,streq
    JZ R0,mon_chk_c
    JMP cmd_hunt
mon_chk_c:
    LEA A0,line_buf
    LEA A1,s_c
    CALL A2,streq
    JZ R0,mon_chk_cmp
    JMP cmd_cmp
mon_chk_cmp:
    LEA A0,line_buf
    LEA A1,s_cmp
    CALL A2,streq
    JZ R0,mon_chk_i
    JMP cmd_cmp
mon_chk_i:
    LEA A0,line_buf
    LEA A1,s_i
    CALL A2,streq
    JZ R0,mon_chk_in
    JMP cmd_in
mon_chk_in:
    LEA A0,line_buf
    LEA A1,s_in
    CALL A2,streq
    JZ R0,mon_chk_o
    JMP cmd_in
mon_chk_o:
    LEA A0,line_buf
    LEA A1,s_o
    CALL A2,streq
    JZ R0,mon_chk_out
    JMP cmd_out
mon_chk_out:
    LEA A0,line_buf
    LEA A1,s_out
    CALL A2,streq
    JZ R0,mon_chk_g
    JMP cmd_out
mon_chk_g:
    LEA A0,line_buf
    LEA A1,s_g
    CALL A2,streq
    JZ R0,mon_chk_go
    JMP cmd_go
mon_chk_go:
    LEA A0,line_buf
    LEA A1,s_go
    CALL A2,streq
    JZ R0,mon_chk_x
    JMP cmd_go
mon_chk_x:
    LEA A0,line_buf
    LEA A1,s_x
    CALL A2,streq
    JZ R0,mon_chk_exit
    JMP mon_exit
mon_chk_exit:
    LEA A0,line_buf
    LEA A1,s_exit
    CALL A2,streq
    JZ R0,mon_unknown
    JMP mon_exit
mon_unknown:
    LEA A0,msg_unknown
    CALL A2,puts
    JMP mon_loop
mon_exit:
    LEA A0,msg_exit
    CALL A2,puts
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; HELP
; ---------------------------------------------------------------------------
cmd_help:
    LEA A0,msg_help
    CALL A2,puts
    JMP mon_loop

; ---------------------------------------------------------------------------
; M / MEM <addr> [len] -- len in bytes, default 0x40
; ---------------------------------------------------------------------------
cmd_mem:
    CALL A2,require_2_or_3_tokens
    JZ R0,cmd_mem_bad
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_mem_addr_ok
    JMP cmd_bad_number
cmd_mem_addr_ok:
    LEA A1,work_addr
    MOV [A1],A0
    MOV R0,#0x40
    LEA A1,work_len
    MOV [A1],R0
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cmd_mem_have_len
    JMP cmd_mem_show
cmd_mem_have_len:
    MOV R0,#2
    CALL A2,get_token
    CALL A2,parse_hex16
    JZ R2,cmd_mem_len_ok
    JMP cmd_bad_number
cmd_mem_len_ok:
    LEA A1,work_len
    MOV [A1],R0
cmd_mem_show:
    LEA A1,work_len
    MOV R0,[A1]
    JZ R0,cmd_mem_done
cmd_mem_row:
    LEA A1,work_addr
    MOV A0,[A1]
    CALL A2,print_hex32
    LEA A0,msg_colon
    CALL A2,puts
    MOV R0,#0
    LEA A1,line_count
    MOV [A1],R0
cmd_mem_byte_loop:
    LEA A1,work_len
    MOV R0,[A1]
    JZ R0,cmd_mem_row_done
    LEA A1,line_count
    MOV R0,[A1]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cmd_mem_row_done
    LEA A1,work_addr
    MOV A0,[A1]
    CALL A2,load_u8
    LEA A1,tmp_byte
    MOV [A1],R0
    CALL A2,print_hex8
    MOV R0,#32
    CALL A2,putc

    ; ASCII side column: printable 0x20..0x7E, '.' otherwise.
    LEA A1,tmp_byte
    MOV R0,[A1]
    MOV R1,#0x20
    LT R0,R1
    JZ R0,cmd_mem_ascii_check_hi
    MOV R0,#46
    JMP cmd_mem_ascii_store
cmd_mem_ascii_check_hi:
    LEA A1,tmp_byte
    MOV R0,[A1]
    MOV R1,#0x7F
    LT R0,R1
    JZ R0,cmd_mem_ascii_dot
    LEA A1,tmp_byte
    MOV R0,[A1]
    JMP cmd_mem_ascii_store
cmd_mem_ascii_dot:
    MOV R0,#46
cmd_mem_ascii_store:
    LEA A1,tmp_byte
    MOV [A1],R0
    LEA A1,line_count
    MOV R1,[A1]
    LEA A0,line_bytes
    ADD A0,R1
    LEA A1,tmp_byte
    MOV R0,[A1]
    CALL A2,store_u8

    LEA A1,line_count
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    LEA A1,work_addr
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A1,work_len
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    JMP cmd_mem_byte_loop

cmd_mem_row_done:
    ; Pad the hex area to eight bytes so the ASCII column stays aligned.
    LEA A1,line_count
    MOV R0,[A1]
    LEA A1,loop_idx
    MOV [A1],R0
cmd_mem_pad_loop:
    LEA A1,loop_idx
    MOV R0,[A1]
    MOV R1,#8
    SUB R0,R1
    JZ R0,cmd_mem_ascii_begin
    MOV R0,#32
    CALL A2,putc
    MOV R0,#32
    CALL A2,putc
    MOV R0,#32
    CALL A2,putc
    LEA A1,loop_idx
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    JMP cmd_mem_pad_loop
cmd_mem_ascii_begin:
    MOV R0,#32
    CALL A2,putc
    MOV R0,#0
    LEA A1,loop_idx
    MOV [A1],R0
cmd_mem_ascii_loop:
    LEA A1,loop_idx
    MOV R1,[A1]
    LEA A1,line_count
    MOV R0,[A1]
    SUB R0,R1
    JZ R0,cmd_mem_ascii_done
    LEA A0,line_bytes
    ADD A0,R1
    CALL A2,load_u8
    CALL A2,putc
    LEA A1,loop_idx
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    JMP cmd_mem_ascii_loop
cmd_mem_ascii_done:
    CALL A2,nl
    LEA A1,work_len
    MOV R0,[A1]
    JZ R0,cmd_mem_done
    JMP cmd_mem_row
cmd_mem_done:
    JMP mon_loop
cmd_mem_bad:
    LEA A0,msg_syn_mem
    CALL A2,puts
    JMP mon_loop

; ---------------------------------------------------------------------------
; D / DIS <addr> [count] -- count is number of instructions, default 0x10
; ---------------------------------------------------------------------------
cmd_dis:
    CALL A2,require_2_or_3_tokens
    JZ R0,cmd_dis_bad
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_dis_addr_ok
    JMP cmd_bad_number
cmd_dis_addr_ok:
    LEA A1,work_addr
    MOV [A1],A0
    MOV R0,#0x10
    LEA A1,work_len
    MOV [A1],R0
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cmd_dis_parse_count
    JMP cmd_dis_loop
cmd_dis_parse_count:
    MOV R0,#2
    CALL A2,get_token
    CALL A2,parse_hex16
    JZ R2,cmd_dis_count_ok
    JMP cmd_bad_number
cmd_dis_count_ok:
    LEA A1,work_len
    MOV [A1],R0
cmd_dis_loop:
    LEA A1,work_len
    MOV R0,[A1]
    JZ R0,cmd_dis_done
    LEA A1,work_addr
    MOV A0,[A1]
    CALL A2,dis_one
    ; R0 = instruction length
    LEA A1,work_addr
    MOV A0,[A1]
    ADD A0,R0
    MOV [A1],A0
    LEA A1,work_len
    MOV R1,[A1]
    ADD R1,#-1
    MOV [A1],R1
    JMP cmd_dis_loop
cmd_dis_done:
    JMP mon_loop
cmd_dis_bad:
    LEA A0,msg_syn_dis
    CALL A2,puts
    JMP mon_loop

; ---------------------------------------------------------------------------
; H / HUNT <addr> <len> <byte...>  (pattern max 16 bytes)
; ---------------------------------------------------------------------------
cmd_hunt:
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#4
    LT R0,R1
    JZ R0,cmd_hunt_count_ge4
    LEA A0,msg_syn_hunt
    CALL A2,puts
    JMP mon_loop
cmd_hunt_count_ge4:
    LEA A1,tok_count
    MOV R0,[A1]
    ADD R0,#-3
    MOV R1,#17
    LT R0,R1
    JZ R0,cmd_hunt_too_many
    LEA A1,pattern_len
    MOV [A1],R0
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_hunt_addr_ok
    JMP cmd_bad_number
cmd_hunt_addr_ok:
    LEA A1,work_addr
    MOV [A1],A0
    MOV R0,#2
    CALL A2,get_token
    CALL A2,parse_hex16
    JZ R2,cmd_hunt_len_ok
    JMP cmd_bad_number
cmd_hunt_len_ok:
    LEA A1,work_len
    MOV [A1],R0
    MOV R0,#0
    LEA A1,loop_idx
    MOV [A1],R0
cmd_hunt_parse_pat:
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A1,pattern_len
    MOV R0,[A1]
    MOV R1,R3
    SUB R0,R1
    JZ R0,cmd_hunt_search_start
    MOV R0,R3
    ADD R0,#3
    CALL A2,get_token
    CALL A2,parse_hex8
    JZ R2,cmd_hunt_pat_ok
    JMP cmd_bad_number
cmd_hunt_pat_ok:
    LEA A1,tmp_byte
    MOV [A1],R0
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A0,pattern_buf
    ADD A0,R3
    LEA A1,tmp_byte
    MOV R0,[A1]
    CALL A2,store_u8
    LEA A1,loop_idx
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    JMP cmd_hunt_parse_pat
cmd_hunt_too_many:
    LEA A0,msg_pat_long
    CALL A2,puts
    JMP mon_loop
cmd_hunt_search_start:
    MOV R0,#0
    LEA A1,match_count
    MOV [A1],R0
    LEA A1,work_len
    MOV R0,[A1]
    LEA A1,pattern_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cmd_hunt_search
    JMP cmd_hunt_done
cmd_hunt_search:
    MOV R0,#0
    LEA A1,loop_idx
    MOV [A1],R0
cmd_hunt_cmp_pat:
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A1,pattern_len
    MOV R0,[A1]
    MOV R1,R3
    SUB R0,R1
    JZ R0,cmd_hunt_match
    LEA A1,work_addr
    MOV A0,[A1]
    ADD A0,R3
    CALL A2,load_u8
    LEA A1,tmp_byte
    MOV [A1],R0
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A0,pattern_buf
    ADD A0,R3
    CALL A2,load_u8
    LEA A1,tmp_byte
    MOV R1,[A1]
    SUB R1,R0
    JZ R1,cmd_hunt_pat_next
    JMP cmd_hunt_advance
cmd_hunt_pat_next:
    LEA A1,loop_idx
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    JMP cmd_hunt_cmp_pat
cmd_hunt_match:
    LEA A1,work_addr
    MOV A0,[A1]
    CALL A2,print_hex32
    CALL A2,nl
    LEA A1,match_count
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
cmd_hunt_advance:
    LEA A1,work_len
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    LEA A1,pattern_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cmd_hunt_advance_addr
    JMP cmd_hunt_done
cmd_hunt_advance_addr:
    LEA A1,work_addr
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    JMP cmd_hunt_search
cmd_hunt_done:
    LEA A1,match_count
    MOV R0,[A1]
    JZ R0,cmd_hunt_none
    LEA A0,msg_matches
    CALL A2,puts
    LEA A1,match_count
    MOV R0,[A1]
    CALL A2,print_hex16
    CALL A2,nl
    JMP mon_loop
cmd_hunt_none:
    LEA A0,msg_none
    CALL A2,puts
    JMP mon_loop

; ---------------------------------------------------------------------------
; C / CMP <addr1> <addr2> <len>
; ---------------------------------------------------------------------------
cmd_cmp:
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#4
    SUB R0,R1
    JZ R0,cmd_cmp_args
    LEA A0,msg_syn_cmp
    CALL A2,puts
    JMP mon_loop
cmd_cmp_args:
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_cmp_a_ok
    JMP cmd_bad_number
cmd_cmp_a_ok:
    LEA A1,work_addr
    MOV [A1],A0
    MOV R0,#2
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_cmp_b_ok
    JMP cmd_bad_number
cmd_cmp_b_ok:
    LEA A1,work_addr2
    MOV [A1],A0
    MOV R0,#3
    CALL A2,get_token
    CALL A2,parse_hex16
    JZ R2,cmd_cmp_len_ok
    JMP cmd_bad_number
cmd_cmp_len_ok:
    LEA A1,work_len
    MOV [A1],R0
    MOV R0,#0
    LEA A1,match_count
    MOV [A1],R0
cmd_cmp_loop:
    LEA A1,work_len
    MOV R0,[A1]
    JZ R0,cmd_cmp_done
    LEA A1,work_addr
    MOV A0,[A1]
    CALL A2,load_u8
    MOV R3,R0
    LEA A1,work_addr2
    MOV A0,[A1]
    CALL A2,load_u8
    LEA A1,tmp_byte
    MOV [A1],R0
    MOV R2,R3
    SUB R2,R0
    JZ R2,cmd_cmp_next
    ; Show both addresses: ranges need not share the same base.
    LEA A1,work_addr
    MOV A0,[A1]
    CALL A2,print_hex32
    LEA A0,msg_colon
    CALL A2,puts
    MOV R0,R3
    CALL A2,print_hex8
    LEA A0,msg_ne
    CALL A2,puts
    LEA A1,work_addr2
    MOV A0,[A1]
    CALL A2,print_hex32
    LEA A0,msg_colon
    CALL A2,puts
    LEA A1,tmp_byte
    MOV R0,[A1]
    CALL A2,print_hex8
    CALL A2,nl
    LEA A1,match_count
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
cmd_cmp_next:
    LEA A1,work_addr
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A1,work_addr2
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A1,work_len
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    JMP cmd_cmp_loop
cmd_cmp_done:
    LEA A1,match_count
    MOV R0,[A1]
    JZ R0,cmd_cmp_identical
    LEA A0,msg_differences
    CALL A2,puts
    LEA A1,match_count
    MOV R0,[A1]
    CALL A2,print_hex16
    CALL A2,nl
    JMP mon_loop
cmd_cmp_identical:
    LEA A0,msg_identical
    CALL A2,puts
    JMP mon_loop

; ---------------------------------------------------------------------------
; O / OUT <addr> <len>
; Text block format:
; BEGIN AAAAAAAA LLLL
; AAAAAAAA SSSS BB BB ...    (8 data bytes max, SSSS=sum of data bytes)
; END SSSS                   (sum of all data bytes)
; ---------------------------------------------------------------------------
cmd_out:
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cmd_out_args
    LEA A0,msg_syn_out
    CALL A2,puts
    JMP mon_loop
cmd_out_args:
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_out_addr_ok
    JMP cmd_bad_number
cmd_out_addr_ok:
    LEA A1,work_addr
    MOV [A1],A0
    LEA A1,start_addr
    MOV [A1],A0
    MOV R0,#2
    CALL A2,get_token
    CALL A2,parse_hex16
    JZ R2,cmd_out_len_ok
    JMP cmd_bad_number
cmd_out_len_ok:
    LEA A1,work_len
    MOV [A1],R0
    LEA A1,start_len
    MOV [A1],R0
    MOV R0,#0
    LEA A1,global_sum
    MOV [A1],R0
    LEA A0,msg_begin
    CALL A2,puts
    LEA A1,start_addr
    MOV A0,[A1]
    CALL A2,print_hex32
    MOV R0,#32
    CALL A2,putc
    LEA A1,start_len
    MOV R0,[A1]
    CALL A2,print_hex16
    CALL A2,nl
cmd_out_row:
    LEA A1,work_len
    MOV R0,[A1]
    JZ R0,cmd_out_end
    LEA A1,work_addr
    MOV A0,[A1]
    CALL A2,print_hex32
    MOV R0,#32
    CALL A2,putc
    MOV R0,#0
    LEA A1,line_sum
    MOV [A1],R0
    MOV R0,#0
    LEA A1,line_count
    MOV [A1],R0
    ; first collect up to 8 bytes in line_buf8 and sums
cmd_out_collect:
    LEA A1,work_len
    MOV R0,[A1]
    JZ R0,cmd_out_collected
    LEA A1,line_count
    MOV R1,[A1]
    MOV R0,R1
    MOV R2,#8
    SUB R0,R2
    JZ R0,cmd_out_collected
    LEA A1,work_addr
    MOV A0,[A1]
    ADD A0,R1
    CALL A2,load_u8
    LEA A1,tmp_byte
    MOV [A1],R0
    LEA A1,line_count
    MOV R1,[A1]
    LEA A0,line_bytes
    ADD A0,R1
    LEA A1,tmp_byte
    MOV R0,[A1]
    CALL A2,store_u8
    LEA A1,tmp_byte
    MOV R2,[A1]
    LEA A1,line_sum
    MOV R0,[A1]
    ADD R0,R2
    MOV [A1],R0
    LEA A1,global_sum
    MOV R0,[A1]
    ADD R0,R2
    MOV [A1],R0
    LEA A1,line_count
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    LEA A1,work_len
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    JMP cmd_out_collect
cmd_out_collected:
    LEA A1,line_sum
    MOV R0,[A1]
    CALL A2,print_hex16
    MOV R0,#0
    LEA A1,loop_idx
    MOV [A1],R0
cmd_out_print_bytes:
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A1,line_count
    MOV R0,[A1]
    MOV R1,R3
    SUB R0,R1
    JZ R0,cmd_out_row_done
    MOV R0,#32
    CALL A2,putc
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A0,line_bytes
    ADD A0,R3
    CALL A2,load_u8
    CALL A2,print_hex8
    LEA A1,loop_idx
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    JMP cmd_out_print_bytes
cmd_out_row_done:
    CALL A2,nl
    LEA A1,work_addr
    MOV A0,[A1]
    LEA A1,line_count
    MOV R0,[A1]
    ADD A0,R0
    LEA A1,work_addr
    MOV [A1],A0
    JMP cmd_out_row
cmd_out_end:
    LEA A0,msg_end
    CALL A2,puts
    LEA A1,global_sum
    MOV R0,[A1]
    CALL A2,print_hex16
    CALL A2,nl
    JMP mon_loop

; ---------------------------------------------------------------------------
; I / IN -- bulk verified input generated by OUT.
; Writes only after each individual data line checksum is valid.
; ---------------------------------------------------------------------------
cmd_in:
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#1
    SUB R0,R1
    JZ R0,cmd_in_start
    LEA A0,msg_syn_in
    CALL A2,puts
    JMP mon_loop
cmd_in_start:
    LEA A0,msg_in_ready
    CALL A2,puts
    ; Read BEGIN line.
    LEA A0,line_buf
    MOV R0,#160
    CALL A2,readline
    JZ R2,cmd_in_begin_line
    JMP cmd_in_ioerr
cmd_in_begin_line:
    LEA A0,line_buf
    CALL A2,tokenize
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#3
    SUB R0,R1
    JZ R0,cmd_in_begin_count_ok
    JMP cmd_in_format
cmd_in_begin_count_ok:
    LEA A0,line_buf
    LEA A1,s_begin
    CALL A2,streq
    JZ R0,cmd_in_format
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_in_begin_addr_ok
    JMP cmd_in_format
cmd_in_begin_addr_ok:
    LEA A1,work_addr
    MOV [A1],A0
    MOV R0,#2
    CALL A2,get_token
    CALL A2,parse_hex16
    JZ R2,cmd_in_begin_len_ok
    JMP cmd_in_format
cmd_in_begin_len_ok:
    LEA A1,work_len
    MOV [A1],R0
    MOV R0,#0
    LEA A1,global_sum
    MOV [A1],R0
cmd_in_next_line:
    LEA A0,line_buf
    MOV R0,#160
    CALL A2,readline
    JZ R2,cmd_in_line_ok
    JMP cmd_in_ioerr
cmd_in_line_ok:
    LEA A0,line_buf
    CALL A2,tokenize
    LEA A1,tok_count
    MOV R0,[A1]
    JZ R0,cmd_in_next_line
    LEA A0,line_buf
    LEA A1,s_end
    CALL A2,streq
    JZ R0,cmd_in_data_line
    ; END checksum
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cmd_in_end_count_ok
    JMP cmd_in_format
cmd_in_end_count_ok:
    LEA A1,work_len
    MOV R0,[A1]
    JZ R0,cmd_in_end_len_ok
    LEA A0,msg_in_short
    CALL A2,puts
    LEA A1,work_len
    MOV R0,[A1]
    CALL A2,print_hex16
    CALL A2,nl
    JMP mon_loop
cmd_in_end_len_ok:
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex16
    JZ R2,cmd_in_end_sum_ok
    JMP cmd_in_format
cmd_in_end_sum_ok:
    LEA A1,line_expected_sum
    MOV [A1],R0
    LEA A1,global_sum
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cmd_in_success
    LEA A0,msg_global_sum
    CALL A2,puts
    LEA A1,global_sum
    MOV R0,[A1]
    CALL A2,print_hex16
    LEA A0,msg_ne
    CALL A2,puts
    LEA A1,line_expected_sum
    MOV R0,[A1]
    CALL A2,print_hex16
    CALL A2,nl
    JMP mon_loop
cmd_in_success:
    LEA A0,msg_in_ok
    CALL A2,puts
    JMP mon_loop
cmd_in_data_line:
    ; Need at least addr, sum, one byte.
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#3
    LT R0,R1
    JZ R0,cmd_in_data_count_ok
    JMP cmd_in_format
cmd_in_data_count_ok:
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex16
    JZ R2,cmd_in_line_sum_parsed
    JMP cmd_in_format
cmd_in_line_sum_parsed:
    LEA A1,line_expected_sum
    MOV [A1],R0
    ; address token
    MOV R0,#0
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_in_addr_parsed
    JMP cmd_in_format
cmd_in_addr_parsed:
    ; Require exact contiguous address.
    LEA A1,tmp32
    MOV [A1],A0
    LEA A1,work_addr
    MOV A1,[A1]
    ; compare 32-bit through scratch words
    LEA A0,tmp32
    MOV R0,[A0]
    LEA A0,work_addr
    MOV R1,[A0]
    SUB R0,R1
    JZ R0,cmd_in_addr_lo_ok
    JMP cmd_in_address_err
cmd_in_addr_lo_ok:
    LEA A0,tmp32
    MOV R0,[A0+2]
    LEA A0,work_addr
    MOV R1,[A0+2]
    SUB R0,R1
    JZ R0,cmd_in_addr_ok
    JMP cmd_in_address_err
cmd_in_addr_ok:
    MOV R0,#0
    LEA A1,line_sum
    MOV [A1],R0
    LEA A1,tok_count
    MOV R0,[A1]
    ADD R0,#-2
    LEA A1,line_count
    MOV [A1],R0
    MOV R1,#9
    LT R0,R1
    JZ R0,cmd_in_format
    JMP cmd_in_byte_count_ok
cmd_in_byte_count_ok:
    MOV R0,#0
    LEA A1,loop_idx
    MOV [A1],R0
cmd_in_parse_bytes:
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A1,line_count
    MOV R0,[A1]
    MOV R1,R3
    SUB R0,R1
    JZ R0,cmd_in_verify_line
    MOV R0,R3
    ADD R0,#2
    CALL A2,get_token
    CALL A2,parse_hex8
    JZ R2,cmd_in_byte_ok
    JMP cmd_in_format
cmd_in_byte_ok:
    LEA A1,tmp_byte
    MOV [A1],R0
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A0,line_bytes
    ADD A0,R3
    LEA A1,tmp_byte
    MOV R0,[A1]
    CALL A2,store_u8
    LEA A1,tmp_byte
    MOV R2,[A1]
    LEA A1,line_sum
    MOV R0,[A1]
    ADD R0,R2
    MOV [A1],R0
    LEA A1,loop_idx
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    JMP cmd_in_parse_bytes
cmd_in_verify_line:
    LEA A1,line_sum
    MOV R0,[A1]
    LEA A1,line_expected_sum
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,cmd_in_check_remaining
    LEA A0,msg_line_sum
    CALL A2,puts
    LEA A1,line_sum
    MOV R0,[A1]
    CALL A2,print_hex16
    LEA A0,msg_ne
    CALL A2,puts
    LEA A1,line_expected_sum
    MOV R0,[A1]
    CALL A2,print_hex16
    CALL A2,nl
    JMP mon_loop
cmd_in_check_remaining:
    LEA A1,work_len
    MOV R0,[A1]
    LEA A1,line_count
    MOV R1,[A1]
    LT R0,R1
    JZ R0,cmd_in_write_line
    LEA A0,msg_in_long
    CALL A2,puts
    LEA A1,line_count
    MOV R0,[A1]
    CALL A2,print_hex16
    LEA A0,msg_gt
    CALL A2,puts
    LEA A1,work_len
    MOV R0,[A1]
    CALL A2,print_hex16
    CALL A2,nl
    JMP mon_loop
cmd_in_write_line:
    MOV R0,#0
    LEA A1,loop_idx
    MOV [A1],R0
cmd_in_write_bytes:
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A1,line_count
    MOV R0,[A1]
    MOV R1,R3
    SUB R0,R1
    JZ R0,cmd_in_line_written
    LEA A0,line_bytes
    ADD A0,R3
    CALL A2,load_u8
    LEA A1,tmp_byte
    MOV [A1],R0
    LEA A1,loop_idx
    MOV R3,[A1]
    LEA A1,work_addr
    MOV A0,[A1]
    ADD A0,R3
    LEA A1,tmp_byte
    MOV R0,[A1]
    CALL A2,store_u8
    LEA A1,tmp_byte
    MOV R2,[A1]
    LEA A1,global_sum
    MOV R0,[A1]
    ADD R0,R2
    MOV [A1],R0
    LEA A1,loop_idx
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    JMP cmd_in_write_bytes
cmd_in_line_written:
    LEA A1,work_addr
    MOV A0,[A1]
    LEA A1,line_count
    MOV R0,[A1]
    ADD A0,R0
    LEA A1,work_addr
    MOV [A1],A0
    LEA A1,work_len
    MOV R0,[A1]
    LEA A1,line_count
    MOV R1,[A1]
    SUB R0,R1
    LEA A1,work_len
    MOV [A1],R0
    JMP cmd_in_next_line
cmd_in_format:
    LEA A0,msg_in_format
    CALL A2,puts
    JMP mon_loop
cmd_in_address_err:
    LEA A0,msg_in_address
    CALL A2,puts
    LEA A0,tmp32
    MOV A0,[A0]
    CALL A2,print_hex32
    LEA A0,msg_ne
    CALL A2,puts
    LEA A0,work_addr
    MOV A0,[A0]
    CALL A2,print_hex32
    CALL A2,nl
    JMP mon_loop
cmd_in_ioerr:
    LEA A0,msg_input_err
    CALL A2,puts
    JMP mon_loop

; ---------------------------------------------------------------------------
; G / GO <addr>. Enter with A2 as return link; RET A2 returns to MON.
; ---------------------------------------------------------------------------
cmd_go:
    LEA A1,tok_count
    MOV R0,[A1]
    MOV R1,#2
    SUB R0,R1
    JZ R0,cmd_go_arg
    LEA A0,msg_syn_go
    CALL A2,puts
    JMP mon_loop
cmd_go_arg:
    MOV R0,#1
    CALL A2,get_token
    CALL A2,parse_hex32
    JZ R2,cmd_go_exec
    JMP cmd_bad_number
cmd_go_exec:
    LEA A2,cmd_go_return
    JMP A0
cmd_go_return:
    JMP mon_loop

cmd_bad_number:
    LEA A0,msg_bad_number
    CALL A2,puts
    JMP mon_loop

; ---------------------------------------------------------------------------
; DISASSEMBLER. Input A0=address. Output R0=instruction length.
; Full ISA3 primary decode. The raw field shows the complete 1/3/5-byte
; encoding. PC-relative JZ/CALL/JMP/LEA keep the encoded signed 16-bit
; displacement and also show the calculated absolute 32-bit destination.
; ---------------------------------------------------------------------------
dis_one:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,dis_addr
    MOV [A1],A0
    CALL A2,print_hex32
    LEA A0,msg_colon
    CALL A2,puts
    LEA A1,dis_addr
    MOV A0,[A1]
    CALL A2,load_u8
    MOV R3,R0                  ; opcode byte
    LEA A1,dis_opcode
    MOV [A1],R0
    ; Print the complete encoded instruction (1/3/5 bytes) in a fixed
    ; five-byte field, then decode the mnemonic.
    CALL A2,dis_print_raw
    LEA A1,dis_opcode
    MOV R3,[A1]
    ; op = byte >> 4 in R0
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    ; dispatch 0..F
    MOV R1,#0
    SUB R0,R1
    JZ R0,dis_mov_rr
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#1
    SUB R0,R1
    JZ R0,dis_add_rr
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#2
    SUB R0,R1
    JZ R0,dis_sub_rr
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#3
    SUB R0,R1
    JZ R0,dis_nand_rr
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#4
    SUB R0,R1
    JZ R0,dis_lt_rr
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#5
    SUB R0,R1
    JZ R0,dis_misc
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#6
    SUB R0,R1
    JZ R0,dis_ld16
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#7
    SUB R0,R1
    JZ R0,dis_st16
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#8
    SUB R0,R1
    JZ R0,dis_mov_aa
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#9
    SUB R0,R1
    JZ R0,dis_adda_r
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#10
    SUB R0,R1
    JZ R0,dis_ld16_bd
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#11
    SUB R0,R1
    JZ R0,dis_st16_bd
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#12
    SUB R0,R1
    JZ R0,dis_ld32
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#13
    SUB R0,R1
    JZ R0,dis_st32
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#14
    SUB R0,R1
    JZ R0,dis_branch
    JMP dis_sys

; Helpers derive A field (bits3:2) or B field (bits1:0) from saved opcode R3.
dis_mov_rr:
    LEA A0,m_mov
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_field_r_b
    MOV R0,#1
    JMP dis_done
dis_add_rr:
    LEA A0,m_add
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_field_r_b
    MOV R0,#1
    JMP dis_done
dis_sub_rr:
    LEA A0,m_sub
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_field_r_b
    MOV R0,#1
    JMP dis_done
dis_nand_rr:
    LEA A0,m_nand
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_field_r_b
    MOV R0,#1
    JMP dis_done
dis_lt_rr:
    LEA A0,m_lt
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_field_r_b
    MOV R0,#1
    JMP dis_done
dis_misc:
    MOV R0,R3
    MOV R1,#3
    NAND R0,R1
    NAND R0,R0
    JZ R0,dis_shr
    MOV R1,#1
    SUB R0,R1
    JZ R0,dis_add_imm
    MOV R0,R3
    MOV R1,#3
    NAND R0,R1
    NAND R0,R0
    MOV R1,#2
    SUB R0,R1
    JZ R0,dis_mov_imm16
    ; bb=3 MOV A,[+disp]
    LEA A0,m_mov
    CALL A2,puts
    CALL A2,print_field_a_a
    LEA A0,msg_comma_rel
    CALL A2,puts
    CALL A2,print_imm16
    LEA A0,msg_rbr
    CALL A2,puts
    MOV R0,#3
    JMP dis_done
dis_shr:
    LEA A0,m_shr
    CALL A2,puts
    CALL A2,print_field_r_a
    MOV R0,#1
    JMP dis_done
dis_add_imm:
    LEA A0,m_add
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma_hash
    CALL A2,puts
    CALL A2,print_imm16
    MOV R0,#3
    JMP dis_done
dis_mov_imm16:
    LEA A0,m_mov
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma_hash
    CALL A2,puts
    CALL A2,print_imm16
    MOV R0,#3
    JMP dis_done
dis_ld16:
    LEA A0,m_mov
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma_lbr_a
    CALL A2,puts
    CALL A2,print_field_num_b
    LEA A0,msg_rbr
    CALL A2,puts
    MOV R0,#1
    JMP dis_done
dis_st16:
    LEA A0,m_mov_lbr_a
    CALL A2,puts
    CALL A2,print_field_num_a
    LEA A0,msg_rbr_comma
    CALL A2,puts
    CALL A2,print_field_r_b
    MOV R0,#1
    JMP dis_done
dis_mov_aa:
    LEA A0,m_mov
    CALL A2,puts
    CALL A2,print_field_a_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_field_a_b
    MOV R0,#1
    JMP dis_done
dis_adda_r:
    LEA A0,m_add
    CALL A2,puts
    CALL A2,print_field_a_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_field_r_b
    MOV R0,#1
    JMP dis_done
dis_ld16_bd:
    LEA A0,m_mov
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma_lbr_a
    CALL A2,puts
    CALL A2,print_field_num_b
    LEA A0,msg_plus
    CALL A2,puts
    CALL A2,print_imm16
    LEA A0,msg_rbr
    CALL A2,puts
    MOV R0,#3
    JMP dis_done
dis_st16_bd:
    LEA A0,m_mov_lbr_a
    CALL A2,puts
    CALL A2,print_field_num_a
    LEA A0,msg_plus
    CALL A2,puts
    CALL A2,print_imm16
    LEA A0,msg_rbr_comma
    CALL A2,puts
    CALL A2,print_field_r_b
    MOV R0,#3
    JMP dis_done
dis_ld32:
    LEA A0,m_mov
    CALL A2,puts
    CALL A2,print_field_a_a
    LEA A0,msg_comma_lbr_a
    CALL A2,puts
    CALL A2,print_field_num_b
    LEA A0,msg_rbr
    CALL A2,puts
    MOV R0,#1
    JMP dis_done
dis_st32:
    LEA A0,m_mov_lbr_a
    CALL A2,puts
    CALL A2,print_field_num_a
    LEA A0,msg_rbr_comma
    CALL A2,puts
    CALL A2,print_field_a_b
    MOV R0,#1
    JMP dis_done
dis_branch:
    MOV R0,R3
    MOV R1,#3
    NAND R0,R1
    NAND R0,R0
    JZ R0,dis_jz
    MOV R1,#1
    SUB R0,R1
    JZ R0,dis_call
    MOV R0,R3
    MOV R1,#3
    NAND R0,R1
    NAND R0,R0
    MOV R1,#2
    SUB R0,R1
    JZ R0,dis_lea
    LEA A0,m_mov_rel
    CALL A2,puts
    CALL A2,print_imm16
    LEA A0,msg_rbr_comma
    CALL A2,puts
    CALL A2,print_field_a_a
    MOV R0,#3
    JMP dis_done
dis_jz:
    LEA A0,m_jz
    CALL A2,puts
    CALL A2,print_field_r_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_imm16
    CALL A2,dis_print_rel_target
    MOV R0,#3
    JMP dis_done
dis_call:
    LEA A0,m_call
    CALL A2,puts
    CALL A2,print_field_a_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_imm16
    CALL A2,dis_print_rel_target
    MOV R0,#3
    JMP dis_done
dis_lea:
    LEA A0,m_lea
    CALL A2,puts
    CALL A2,print_field_a_a
    LEA A0,msg_comma
    CALL A2,puts
    CALL A2,print_imm16
    CALL A2,dis_print_rel_target
    MOV R0,#3
    JMP dis_done
dis_sys:
    MOV R0,R3
    MOV R1,#0x00F0
    SUB R0,R1
    JZ R0,dis_iret
    MOV R0,R3
    MOV R1,#0x00F1
    SUB R0,R1
    JZ R0,dis_jmp_rel
    ; F4..F7 JMP A
    MOV R0,R3
    MOV R1,#0x00F4
    LT R0,R1
    JZ R0,dis_sys_ge_f4
    JMP dis_ill
dis_sys_ge_f4:
    MOV R0,R3
    MOV R1,#0x00F8
    LT R0,R1
    JZ R0,dis_sys_ge_f8
    ; F4..F7 JMP A0..A3
    LEA A0,m_jmp
    CALL A2,puts
    CALL A2,print_field_a_b
    MOV R0,#1
    JMP dis_done
dis_sys_ge_f8:
    MOV R0,R3
    MOV R1,#0x00FC
    LT R0,R1
    JZ R0,dis_adda_imm
    ; F8..FB LDA32
    LEA A0,m_mov
    CALL A2,puts
    CALL A2,print_field_a_b
    LEA A0,msg_comma_hash
    CALL A2,puts
    CALL A2,print_imm32
    MOV R0,#5
    JMP dis_done
dis_adda_imm:
    LEA A0,m_add
    CALL A2,puts
    CALL A2,print_field_a_b
    LEA A0,msg_comma_hash
    CALL A2,puts
    CALL A2,print_imm16
    MOV R0,#3
    JMP dis_done
dis_iret:
    LEA A0,m_iret
    CALL A2,puts
    MOV R0,#1
    JMP dis_done
dis_jmp_rel:
    LEA A0,m_jmp
    CALL A2,puts
    CALL A2,print_imm16
    CALL A2,dis_print_rel_target
    MOV R0,#3
    JMP dis_done
dis_ill:
    LEA A0,m_byte
    CALL A2,puts
    MOV R0,R3
    CALL A2,print_hex8
    LEA A0,m_ill
    CALL A2,puts
    MOV R0,#1
dis_done:
    LEA A1,dis_len
    MOV [A1],R0
    CALL A2,nl
    LEA A1,dis_len
    MOV R0,[A1]
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Return the encoded length (1, 3 or 5 bytes) for opcode R3 in R0.
; Invalid/reserved one-byte SYS opcodes are treated as one byte, matching dis_ill.
dis_calc_len:
    MOV R0,R3
    MOV R1,#0x0050
    LT R0,R1
    JZ R0,dis_len_ge50
    MOV R0,#1
    RET A2
dis_len_ge50:
    MOV R0,R3
    MOV R1,#0x0060
    LT R0,R1
    JZ R0,dis_len_ge60
    ; 0x50..0x5F: low field 0 is SHR (1 byte), the other forms are 3 bytes.
    MOV R0,R3
    MOV R1,#3
    NAND R0,R1
    NAND R0,R0
    JZ R0,dis_len_one
    MOV R0,#3
    RET A2
dis_len_ge60:
    MOV R0,R3
    MOV R1,#0x00A0
    LT R0,R1
    JZ R0,dis_len_gea0
    MOV R0,#1
    RET A2
dis_len_gea0:
    MOV R0,R3
    MOV R1,#0x00C0
    LT R0,R1
    JZ R0,dis_len_gec0
    MOV R0,#3
    RET A2
dis_len_gec0:
    MOV R0,R3
    MOV R1,#0x00E0
    LT R0,R1
    JZ R0,dis_len_gee0
    MOV R0,#1
    RET A2
dis_len_gee0:
    MOV R0,R3
    MOV R1,#0x00F0
    LT R0,R1
    JZ R0,dis_len_sys
    MOV R0,#3
    RET A2
dis_len_sys:
    MOV R0,R3
    MOV R1,#0x00F1
    SUB R0,R1
    JZ R0,dis_len_three
    MOV R0,R3
    MOV R1,#0x00F8
    LT R0,R1
    JZ R0,dis_len_sys_ge_f8
    MOV R0,#1
    RET A2
dis_len_sys_ge_f8:
    MOV R0,R3
    MOV R1,#0x00FC
    LT R0,R1
    JZ R0,dis_len_three
    MOV R0,#5
    RET A2
dis_len_three:
    MOV R0,#3
    RET A2
dis_len_one:
    MOV R0,#1
    RET A2

; Print the complete encoded instruction in a fixed five-byte field.
; Example: "56 01 00        " or "2D              ".
dis_print_raw:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,dis_opcode
    MOV R3,[A1]
    CALL A2,dis_calc_len
    LEA A1,dis_raw_len
    MOV [A1],R0
    MOV R0,#0
    LEA A1,dis_raw_idx
    MOV [A1],R0
dis_raw_loop:
    LEA A1,dis_raw_idx
    MOV R0,[A1]
    MOV R1,#5
    LT R0,R1
    JZ R0,dis_raw_done
    ; Is this slot inside the actual encoded instruction?
    LEA A1,dis_raw_idx
    MOV R0,[A1]
    LEA A1,dis_raw_len
    MOV R1,[A1]
    LT R0,R1
    JZ R0,dis_raw_blank
    ; Print byte at dis_addr + index.
    LEA A1,dis_addr
    MOV A0,[A1]
    LEA A1,dis_raw_idx
    MOV R0,[A1]
    ADD A0,R0
    CALL A2,load_u8
    CALL A2,print_hex8
    JMP dis_raw_space
dis_raw_blank:
    MOV R0,#32
    CALL A2,putc
    MOV R0,#32
    CALL A2,putc
dis_raw_space:
    MOV R0,#32
    CALL A2,putc
    LEA A1,dis_raw_idx
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    JMP dis_raw_loop
dis_raw_done:
    ; One additional separator before the mnemonic.
    MOV R0,#32
    CALL A2,putc
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Print the absolute 32-bit target/effective address corresponding to the
; signed 16-bit PC-relative displacement encoded at dis_addr+1.
; CePrUgna relative addressing is based on the instruction start address.
dis_print_rel_target:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,dis_addr
    MOV A0,[A1]
    MOV A1,A0
    ADD A1,#1
    MOV R0,[A1]
    ADD A0,R0
    LEA A1,dis_target
    MOV [A1],A0
    LEA A0,msg_arrow
    CALL A2,puts
    LEA A1,dis_target
    MOV A0,[A1]
    CALL A2,print_hex32
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; disassembler field printers. Opcode byte remains in R3 while dis_one is active.
print_field_num_a:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,dis_opcode
    MOV R0,[A0]
    SHR R0
    SHR R0
    MOV R1,#3
    NAND R0,R1
    NAND R0,R0
    ADD R0,#48
    CALL A2,putc
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_field_num_b:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,dis_opcode
    MOV R0,[A0]
    MOV R1,#3
    NAND R0,R1
    NAND R0,R0
    ADD R0,#48
    CALL A2,putc
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_field_r_a:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#82
    CALL A2,putc
    CALL A2,print_field_num_a
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_field_r_b:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#82
    CALL A2,putc
    CALL A2,print_field_num_b
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_field_a_a:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#65
    CALL A2,putc
    CALL A2,print_field_num_a
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_field_a_b:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#65
    CALL A2,putc
    CALL A2,print_field_num_b
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_imm16:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,dis_addr
    MOV A0,[A1]
    ADD A0,#1
    MOV R0,[A0]
    CALL A2,print_hex16
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_imm32:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,dis_addr
    MOV A0,[A1]
    ADD A0,#1
    MOV A0,[A0]
    CALL A2,print_hex32
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; Generic parser/helpers
; ---------------------------------------------------------------------------
require_2_or_3_tokens:
    LEA A0,tok_count
    MOV R0,[A0]
    MOV R1,#2
    SUB R0,R1
    JZ R0,req_ok
    LEA A0,tok_count
    MOV R0,[A0]
    MOV R1,#3
    SUB R0,R1
    JZ R0,req_ok
    MOV R0,#0
    RET A2
req_ok:
    MOV R0,#1
    RET A2

; R0=index -> A0 token pointer.
get_token:
    LEA A0,tok_ptrs
    ADD A0,R0
    ADD A0,R0
    ADD A0,R0
    ADD A0,R0
    MOV A0,[A0]
    RET A2

; Tokenize line_buf in place. SPACE/TAB separators. Command matching is case-insensitive.
tokenize:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,scan_ptr
    MOV [A1],A0
    MOV R0,#0
    LEA A1,tok_count
    MOV [A1],R0
    MOV R2,#0                  ; in-token flag
tok_loop:
    LEA A1,scan_ptr
    MOV A0,[A1]
    CALL A2,load_u8
    JZ R0,tok_done
    MOV R1,R0
    MOV R3,#32
    SUB R1,R3
    JZ R1,tok_space
    MOV R1,R0
    MOV R3,#9
    SUB R1,R3
    JZ R1,tok_space
    JZ R2,tok_start
    JMP tok_advance
tok_start:
    LEA A1,tok_count
    MOV R1,[A1]
    MOV R0,R1
    MOV R3,#24
    LT R0,R3
    JZ R0,tok_toomany
    LEA A0,tok_ptrs
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    ADD A0,R1
    LEA A1,scan_ptr
    MOV A1,[A1]
    MOV [A0],A1
    LEA A0,tok_count
    ADD R1,#1
    MOV [A0],R1
    MOV R2,#1
    JMP tok_advance
tok_space:
    JZ R2,tok_advance
    LEA A0,scan_ptr
    MOV A0,[A0]
    MOV R0,#0
    CALL A2,store_u8
    MOV R2,#0
tok_advance:
    LEA A1,scan_ptr
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    JMP tok_loop
tok_toomany:
    MOV R2,#1
    JMP tok_advance
tok_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; A0/A1 NUL strings, exact case-sensitive (tokens already uppercase). R0=1 equal.
streq:
    ADD A3,#-4
    MOV [A3],A2
    LEA A2,cmp_ptr1
    MOV [A2],A0
    LEA A2,cmp_ptr2
    MOV [A2],A1
streq_loop:
    LEA A2,cmp_ptr1
    MOV A0,[A2]
    CALL A2,load_u8
    CALL A2,toupper_r0
    MOV R2,R0
    LEA A0,cmp_ptr2
    MOV A0,[A0]
    CALL A2,load_u8
    CALL A2,toupper_r0
    MOV R1,R2
    SUB R1,R0
    JZ R1,streq_same
    MOV R0,#0
    JMP streq_done
streq_same:
    JZ R0,streq_yes
    LEA A1,cmp_ptr1
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    LEA A1,cmp_ptr2
    MOV A0,[A1]
    ADD A0,#1
    MOV [A1],A0
    JMP streq_loop
streq_yes:
    MOV R0,#1
streq_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; R0 ASCII byte -> uppercase ASCII for a-z.
toupper_r0:
    MOV R1,R0
    MOV R3,#97
    LT R1,R3
    JZ R1,toupper_ge_a
    RET A2
toupper_ge_a:
    MOV R1,R0
    MOV R3,#123
    LT R1,R3
    JZ R1,toupper_done
    ADD R0,#-32
toupper_done:
    RET A2

; A0 token -> A0 value, R2 status. Explicit hexadecimal.
parse_hex32:
    ADD A3,#-4
    MOV [A3],A2
    MOV R1,#16
    MOV A1,#ABI_PARSE32
    LEA A2,parse_hex32_after
    JMP A1
parse_hex32_after:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; A0 token -> R0 low16, R2 status; rejects >FFFF.
parse_hex16:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,parse_hex32
    JZ R2,parse_hex16_value
    JMP parse_hex16_done
parse_hex16_value:
    LEA A1,tmp32
    MOV [A1],A0
    MOV R1,[A1+2]
    JZ R1,parse_hex16_ok
    MOV R2,#1
    JMP parse_hex16_done
parse_hex16_ok:
    MOV R0,[A1]
    MOV R2,#0
parse_hex16_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; A0 token -> R0 byte, R2 status.
parse_hex8:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,parse_hex16
    JZ R2,parse_hex8_value
    JMP parse_hex8_done
parse_hex8_value:
    MOV R1,R0
    MOV R3,#0x0100
    LT R1,R3
    JZ R1,parse_hex8_bad
    MOV R2,#0
    JMP parse_hex8_done
parse_hex8_bad:
    MOV R2,#1
parse_hex8_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; A0 address -> R0 byte.
load_u8:
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    RET A2

; A0 address, R0 byte -> write low byte preserving following byte.
store_u8:
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1               ; high byte preserved
    MOV R2,R0
    MOV R3,#0x00FF
    NAND R2,R3
    NAND R2,R2               ; low byte
    NAND R1,R1
    NAND R2,R2
    NAND R1,R2               ; OR(high,low)
    MOV [A0],R1
    RET A2

; ---------------------------------------------------------------------------
; Console wrappers
; ---------------------------------------------------------------------------
putc:
    ADD A3,#-4
    MOV [A3],A2
    MOV A1,#ABI_PUTC
    LEA A2,putc_after
    JMP A1
putc_after:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
puts:
    ADD A3,#-4
    MOV [A3],A2
    MOV A1,#ABI_WRITE
    LEA A2,puts_after
    JMP A1
puts_after:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
readline:
    ADD A3,#-4
    MOV [A3],A2
    MOV A1,#ABI_READLINE
    LEA A2,readline_after
    JMP A1
readline_after:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_hex32:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,print_tmp32
    MOV [A1],A0
    MOV R0,[A1+2]
    CALL A2,print_hex16
    LEA A1,print_tmp32
    MOV R0,[A1]
    CALL A2,print_hex16
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print_hex16:
    ADD A3,#-8
    MOV [A3],A2
    MOV [A3+4],R0
    MOV R0,[A3+4]
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#0x000F
    NAND R0,R1
    NAND R0,R0
    CALL A2,print_nibble
    MOV R0,[A3+4]
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#0x000F
    NAND R0,R1
    NAND R0,R0
    CALL A2,print_nibble
    MOV R0,[A3+4]
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#0x000F
    NAND R0,R1
    NAND R0,R0
    CALL A2,print_nibble
    MOV R0,[A3+4]
    MOV R1,#0x000F
    NAND R0,R1
    NAND R0,R0
    CALL A2,print_nibble
    MOV A2,[A3]
    ADD A3,#8
    RET A2
nl:
    ADD A3,#-4
    MOV [A3],A2
    MOV R0,#10
    CALL A2,putc
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; R0 byte -> exactly two uppercase hexadecimal digits.
print_hex8:
    ADD A3,#-8
    MOV [A3],A2
    MOV [A3+4],R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#0x000F
    NAND R0,R1
    NAND R0,R0
    CALL A2,print_nibble
    MOV R0,[A3+4]
    MOV R1,#0x000F
    NAND R0,R1
    NAND R0,R0
    CALL A2,print_nibble
    MOV A2,[A3]
    ADD A3,#8
    RET A2
print_nibble:
    ADD A3,#-4
    MOV [A3],A2
    MOV R1,R0
    MOV R2,#10
    LT R1,R2
    JZ R1,print_nibble_alpha
    ADD R0,#48
    CALL A2,putc
    JMP print_nibble_done
print_nibble_alpha:
    ADD R0,#55
    CALL A2,putc
print_nibble_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; Writable module state
; ---------------------------------------------------------------------------
tok_count: .word 0
tok_ptrs: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
work_addr: .word 0,0
work_addr2: .word 0,0
start_addr: .word 0,0
tmp32: .word 0,0
dis_addr: .word 0,0
dis_opcode: .word 0
dis_len: .word 0
dis_raw_len: .word 0
dis_raw_idx: .word 0
dis_target: .word 0,0
loop_idx: .word 0
tmp_byte: .word 0
print_tmp32: .word 0,0
scan_ptr: .word 0,0
cmp_ptr1: .word 0,0
cmp_ptr2: .word 0,0
work_len: .word 0
start_len: .word 0
pattern_len: .word 0
match_count: .word 0
line_sum: .word 0
line_expected_sum: .word 0
global_sum: .word 0
line_count: .word 0
pattern_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
line_bytes: .byte 0,0,0,0,0,0,0,0
line_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

; ---------------------------------------------------------------------------
; Strings
; ---------------------------------------------------------------------------
module_name: .byte 77,79,78,0
name_run: .byte 82,85,78,0
sig_run: .byte 82,85,78,0
s_help: .byte 72,69,76,80,0
s_m: .byte 77,0
s_mem: .byte 77,69,77,0
s_d: .byte 68,0
s_dis: .byte 68,73,83,0
s_h: .byte 72,0
s_hunt: .byte 72,85,78,84,0
s_c: .byte 67,0
s_cmp: .byte 67,77,80,0
s_i: .byte 73,0
s_in: .byte 73,78,0
s_o: .byte 79,0
s_out: .byte 79,85,84,0
s_g: .byte 71,0
s_go: .byte 71,79,0
s_x: .byte 88,0
s_exit: .byte 69,88,73,84,0
s_begin: .byte 66,69,71,73,78,0
s_end: .byte 69,78,68,0

msg_banner: .byte 67,101,80,114,85,103,110,97,32,77,79,78,32,48,46,49,46,48,32,82,67,52,10,72,69,88,32,110,117,109,98,101,114,115,32,98,121,32,100,101,102,97,117,108,116,46,32,63,32,102,111,114,32,104,101,108,112,46,10,0
msg_prompt: .byte 77,79,78,62,32,0
msg_exit: .byte 69,88,73,84,32,77,79,78,10,0
msg_unknown: .byte 69,82,82,32,85,78,75,78,79,87,78,10,0
msg_input_err: .byte 69,82,82,32,73,78,80,85,84,10,0
msg_bad_number: .byte 69,82,82,32,78,85,77,66,69,82,10,0
msg_colon: .byte 58,32,0
msg_comma: .byte 44,0
msg_comma_hash: .byte 44,35,0
msg_comma_lbr_a: .byte 44,91,65,0
msg_comma_rel: .byte 44,91,43,0
msg_rbr: .byte 93,0
msg_rbr_comma: .byte 93,44,0
msg_plus: .byte 43,0
msg_ne: .byte 32,60,62,32,0
msg_gt: .byte 32,62,32,0
msg_arrow: .byte 32,45,62,32,0
msg_matches: .byte 77,65,84,67,72,69,83,32,0
msg_none: .byte 78,79,78,69,10,0
msg_differences: .byte 68,73,70,70,69,82,69,78,67,69,83,32,0
msg_identical: .byte 73,68,69,78,84,73,67,65,76,10,0
msg_pat_long: .byte 69,82,82,32,80,65,84,84,69,82,78,32,77,65,88,32,49,54,32,66,89,84,69,83,10,0
msg_begin: .byte 66,69,71,73,78,32,0
msg_end: .byte 69,78,68,32,0
msg_in_ready: .byte 73,78,32,82,69,65,68,89,10,0
msg_in_ok: .byte 73,78,32,79,75,10,0
msg_in_format: .byte 69,82,82,32,73,78,32,70,79,82,77,65,84,10,0
msg_in_address: .byte 69,82,82,32,73,78,32,65,68,68,82,69,83,83,32,0
msg_line_sum: .byte 69,82,82,32,73,78,32,76,73,78,69,32,67,72,69,67,75,83,85,77,32,0
msg_global_sum: .byte 69,82,82,32,73,78,32,66,76,79,67,75,32,67,72,69,67,75,83,85,77,32,0
msg_in_short: .byte 69,82,82,32,73,78,32,83,72,79,82,84,32,82,69,77,65,73,78,32,0
msg_in_long: .byte 69,82,82,32,73,78,32,68,65,84,65,32,76,69,78,71,84,72,32,0
msg_syn_mem: .byte 85,83,69,58,32,77,32,60,65,68,68,82,62,32,91,76,69,78,93,10,0
msg_syn_dis: .byte 85,83,69,58,32,68,32,60,65,68,68,82,62,32,91,67,79,85,78,84,93,10,0
msg_syn_hunt: .byte 85,83,69,58,32,72,32,60,65,68,68,82,62,32,60,76,69,78,62,32,60,66,89,84,69,46,46,46,62,10,0
msg_syn_cmp: .byte 85,83,69,58,32,67,32,60,65,68,68,82,49,62,32,60,65,68,68,82,50,62,32,60,76,69,78,62,10,0
msg_syn_in: .byte 85,83,69,58,32,73,10,0
msg_syn_out: .byte 85,83,69,58,32,79,32,60,65,68,68,82,62,32,60,76,69,78,62,10,0
msg_syn_go: .byte 85,83,69,58,32,71,32,60,65,68,68,82,62,10,0
msg_help: .byte 67,101,80,114,85,103,110,97,32,77,79,78,10,63,32,32,72,69,76,80,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,104,101,108,112,10,77,32,32,77,69,77,32,60,97,100,100,114,62,32,91,108,101,110,93,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,109,101,109,111,114,121,32,43,32,65,83,67,73,73,59,32,100,101,102,97,117,108,116,32,52,48,10,68,32,32,68,73,83,32,60,97,100,100,114,62,32,91,99,111,117,110,116,93,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,100,105,115,97,115,115,101,109,98,108,101,59,32,100,101,102,97,117,108,116,32,49,48,32,105,110,115,116,114,117,99,116,105,111,110,115,10,72,32,32,72,85,78,84,32,60,97,100,100,114,62,32,60,108,101,110,62,32,60,98,121,116,101,46,46,46,62,32,32,32,32,32,32,102,105,110,100,32,98,121,116,101,32,112,97,116,116,101,114,110,10,67,32,32,67,77,80,32,60,97,100,100,114,49,62,32,60,97,100,100,114,50,62,32,60,108,101,110,62,32,32,32,32,32,32,32,32,99,111,109,112,97,114,101,32,109,101,109,111,114,121,10,73,32,32,73,78,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,105,109,112,111,114,116,32,118,101,114,105,102,105,101,100,32,79,85,84,32,98,108,111,99,107,10,79,32,32,79,85,84,32,60,97,100,100,114,62,32,60,108,101,110,62,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,101,120,112,111,114,116,32,118,101,114,105,102,105,101,100,32,116,101,120,116,10,71,32,32,71,79,32,60,97,100,100,114,62,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,101,120,101,99,117,116,101,59,32,82,69,84,32,65,50,32,114,101,116,117,114,110,115,10,88,32,32,69,88,73,84,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,101,120,105,116,32,77,79,78,10,72,69,88,59,32,97,100,100,114,101,115,115,101,115,32,51,50,45,98,105,116,44,32,108,101,110,103,116,104,115,47,99,111,117,110,116,115,32,49,54,45,98,105,116,10,0

m_mov: .byte 77,79,86,32,0
m_add: .byte 65,68,68,32,0
m_sub: .byte 83,85,66,32,0
m_nand: .byte 78,65,78,68,32,0
m_lt: .byte 76,84,32,0
m_shr: .byte 83,72,82,32,0
m_jz: .byte 74,90,32,0
m_call: .byte 67,65,76,76,32,0
m_lea: .byte 76,69,65,32,0
m_jmp: .byte 74,77,80,32,0
m_iret: .byte 73,82,69,84,0
m_byte: .byte 46,66,89,84,69,32,0
m_ill: .byte 32,59,32,73,76,76,0
m_mov_lbr_a: .byte 77,79,86,32,91,65,0
m_mov_rel: .byte 77,79,86,32,91,43,0

module_end:
