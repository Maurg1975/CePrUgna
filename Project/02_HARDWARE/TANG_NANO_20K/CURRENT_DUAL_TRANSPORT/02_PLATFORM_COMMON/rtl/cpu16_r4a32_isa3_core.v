`timescale 1ns/1ps
`default_nettype none

// CPU16-R4A32 ISA 3.0 EXP RC1 core.
// 16-bit data path (R0-R3), 32-bit address path (A0-A3, PC, EPC).
// Memory data interface remains 16 bits; 32-bit pointer loads/stores are two
// ordered 16-bit little-endian transactions.
module cpu16_r4a32_isa3_core(
    input  wire        clk,
    input  wire        ce,
    input  wire        rst,
    input  wire        irq,

    output wire        mem_req,
    input  wire        mem_ack,
    output reg  [31:0] mem_addr,
    output reg  [1:0]  mem_len,
    output wire        mem_we,
    output reg  [15:0] mem_wdata,
    input  wire [15:0] mem_rdata,

    output reg         fault_ill,
    output reg  [31:0] fault_addr,
    output reg         irq_ack,
    output reg         trap_active,
    output reg  [7:0]  trap_cause,
    output reg  [31:0] trap_epc,
    output reg         trap_enter,
    output reg         fault_lock,

    output wire [31:0] debug_pc,
    output reg         debug_retire,
    output reg  [3:0]  debug_retired_opcode,
    output wire [15:0] debug_r0,
    output wire [15:0] debug_r1,
    output wire [15:0] debug_r2,
    output wire [15:0] debug_r3,
    output wire [31:0] debug_a0,
    output wire [31:0] debug_a1,
    output wire [31:0] debug_a2,
    output wire [31:0] debug_a3
);
    localparam [3:0]
        OP_MOV_RR  = 4'h0,
        OP_ADD_RR  = 4'h1,
        OP_SUB     = 4'h2,
        OP_NAND    = 4'h3,
        OP_LT      = 4'h4,
        OP_R_MISC  = 4'h5,
        OP_LD16    = 4'h6,
        OP_ST16    = 4'h7,
        OP_MOV_AA  = 4'h8,
        OP_ADDA_R  = 4'h9,
        OP_LD16_BD = 4'hA,
        OP_ST16_BD = 4'hB,
        OP_LD32    = 4'hC,
        OP_ST32    = 4'hD,
        OP_BRANCH  = 4'hE,
        OP_SYS     = 4'hF;

    localparam [7:0] ENC_JMP_REL = 8'hF1;
    localparam [7:0] ENC_IRET    = 8'hF0;

    localparam [31:0] VECTOR_ILL = 32'h00000020;
    localparam [31:0] VECTOR_IRQ = 32'h00000040;
    localparam [7:0] CAUSE_NONE = 8'h00;
    localparam [7:0] CAUSE_ILL  = 8'h01;
    localparam [7:0] CAUSE_IRQ  = 8'h02;

    localparam [4:0]
        S_FETCH_REQ    = 5'd0,
        S_FETCH_GET    = 5'd1,
        S_DECODE       = 5'd2,
        S_RR_EXEC      = 5'd3,
        S_EXT16_REQ    = 5'd4,
        S_EXT16_GET    = 5'd5,
        S_IMM32_LO_REQ = 5'd6,
        S_IMM32_LO_GET = 5'd7,
        S_IMM32_HI_REQ = 5'd8,
        S_IMM32_HI_GET = 5'd9,
        S_LD16_REQ     = 5'd10,
        S_LD16_GET     = 5'd11,
        S_ST16_REQ     = 5'd12,
        S_LD32_LO_REQ  = 5'd13,
        S_LD32_LO_GET  = 5'd14,
        S_LD32_HI_REQ  = 5'd15,
        S_LD32_HI_GET  = 5'd16,
        S_ST32_LO_REQ  = 5'd17,
        S_ST32_HI_REQ  = 5'd18,
        S_JMPA         = 5'd19,
        S_IRET         = 5'd20,
        S_FAULT_LOCK   = 5'd21;

    reg [4:0] state;
    reg [31:0] pc;
    reg [31:0] instr_i;
    reg [7:0]  first_byte;
    reg [15:0] gpr [0:3];
    reg [31:0] areg[0:3];

    reg [31:0] mem_ea;
    reg [15:0] store_data16;
    reg [31:0] store_data32;
    reg [1:0]  load_rd;
    reg [1:0]  load_ad;
    reg [15:0] temp_lo16;
    reg [2:0]  wide_mem_instr_len;

    wire [3:0] dec_op = first_byte[7:4];
    wire [1:0] dec_a  = first_byte[3:2];
    wire [1:0] dec_b  = first_byte[1:0];
    wire [31:0] sext_mem_rdata = {{16{mem_rdata[15]}},mem_rdata};
    wire [31:0] sext_gpr_b = {{16{gpr[dec_b][15]}},gpr[dec_b]};

    wire memory_state = (state==S_FETCH_REQ) || (state==S_EXT16_REQ) ||
                        (state==S_IMM32_LO_REQ) || (state==S_IMM32_HI_REQ) ||
                        (state==S_LD16_REQ) || (state==S_ST16_REQ) ||
                        (state==S_LD32_LO_REQ) || (state==S_LD32_HI_REQ) ||
                        (state==S_ST32_LO_REQ) || (state==S_ST32_HI_REQ);
    assign mem_req = ce && !rst && memory_state;
    assign mem_we  = mem_req && ((state==S_ST16_REQ) || (state==S_ST32_LO_REQ) || (state==S_ST32_HI_REQ));

    assign debug_pc=pc;
    assign debug_r0=gpr[0]; assign debug_r1=gpr[1]; assign debug_r2=gpr[2]; assign debug_r3=gpr[3];
    assign debug_a0=areg[0]; assign debug_a1=areg[1]; assign debug_a2=areg[2]; assign debug_a3=areg[3];

    always @(*) begin
        mem_addr  = 32'h00000000;
        mem_len   = 2'd1;
        mem_wdata = 16'h0000;
        case (state)
            S_FETCH_REQ: begin mem_addr=pc; mem_len=2'd1; end
            S_EXT16_REQ: begin mem_addr=instr_i+32'd1; mem_len=2'd2; end
            S_IMM32_LO_REQ: begin mem_addr=instr_i+32'd1; mem_len=2'd2; end
            S_IMM32_HI_REQ: begin mem_addr=instr_i+32'd3; mem_len=2'd2; end
            S_LD16_REQ: begin mem_addr=mem_ea; mem_len=2'd2; end
            S_ST16_REQ: begin mem_addr=mem_ea; mem_len=2'd2; mem_wdata=store_data16; end
            S_LD32_LO_REQ: begin mem_addr=mem_ea; mem_len=2'd2; end
            S_LD32_HI_REQ: begin mem_addr=mem_ea+32'd2; mem_len=2'd2; end
            S_ST32_LO_REQ: begin mem_addr=mem_ea; mem_len=2'd2; mem_wdata=store_data32[15:0]; end
            S_ST32_HI_REQ: begin mem_addr=mem_ea+32'd2; mem_len=2'd2; mem_wdata=store_data32[31:16]; end
            default: begin end
        endcase
    end

    always @(posedge clk) begin
        if (rst) begin
            state<=S_FETCH_REQ;
            pc<=32'h00000000; instr_i<=32'h00000000; first_byte<=8'h00;
            gpr[0]<=16'h0000; gpr[1]<=16'h0000; gpr[2]<=16'h0000; gpr[3]<=16'h0000;
            areg[0]<=32'h00000000; areg[1]<=32'h00000000; areg[2]<=32'h00000000; areg[3]<=32'h00000000;
            mem_ea<=32'h00000000; store_data16<=16'h0000; store_data32<=32'h00000000;
            load_rd<=2'd0; load_ad<=2'd0; temp_lo16<=16'h0000; wide_mem_instr_len<=3'd1;
            fault_ill<=1'b0; fault_addr<=32'h00000000; irq_ack<=1'b0;
            trap_active<=1'b0; trap_cause<=CAUSE_NONE; trap_epc<=32'h00000000;
            trap_enter<=1'b0; fault_lock<=1'b0;
            debug_retire<=1'b0; debug_retired_opcode<=4'h0;
        end else if (ce) begin
            fault_ill<=1'b0; irq_ack<=1'b0; trap_enter<=1'b0; debug_retire<=1'b0;

            case (state)
                S_FETCH_REQ: begin
                    if (mem_ack) state<=S_FETCH_GET;
                end
                S_FETCH_GET: begin
                    instr_i<=pc;
                    first_byte<=mem_rdata[7:0];
                    state<=S_DECODE;
                end
                S_DECODE: begin
                    case (dec_op)
                        OP_MOV_RR,OP_ADD_RR,OP_SUB,OP_NAND,OP_LT,OP_MOV_AA,OP_ADDA_R: state<=S_RR_EXEC;
                        OP_R_MISC: begin
                            if (dec_b==2'b00) state<=S_RR_EXEC;
                            else if ((dec_b==2'b01)||(dec_b==2'b10)||(dec_b==2'b11)) state<=S_EXT16_REQ;
                            else begin
                                fault_ill<=1'b1; fault_addr<=instr_i;
                                if (trap_active) begin fault_lock<=1'b1; state<=S_FAULT_LOCK; end
                                else begin trap_epc<=instr_i; trap_cause<=CAUSE_ILL; trap_active<=1'b1; trap_enter<=1'b1; pc<=VECTOR_ILL; state<=S_FETCH_REQ; end
                            end
                        end
                        OP_LD16: begin mem_ea<=areg[dec_b]; load_rd<=dec_a; state<=S_LD16_REQ; end
                        OP_ST16: begin mem_ea<=areg[dec_a]; store_data16<=gpr[dec_b]; state<=S_ST16_REQ; end
                        OP_LD16_BD,OP_ST16_BD: state<=S_EXT16_REQ;
                        OP_LD32: begin mem_ea<=areg[dec_b]; load_ad<=dec_a; wide_mem_instr_len<=3'd1; state<=S_LD32_LO_REQ; end
                        OP_ST32: begin mem_ea<=areg[dec_a]; store_data32<=areg[dec_b]; wide_mem_instr_len<=3'd1; state<=S_ST32_LO_REQ; end
                        OP_BRANCH: begin
                            // B=00 JZ, B=01 CALL, B=10 LEA, B=11 PC-relative 32-bit A store.
                            state<=S_EXT16_REQ;
                        end
                        OP_SYS: begin
                            if (first_byte==ENC_IRET) state<=S_IRET;
                            else if (first_byte==ENC_JMP_REL) state<=S_EXT16_REQ;
                            else if ((first_byte>=8'hF4)&&(first_byte<=8'hF7)) state<=S_JMPA;
                            else if ((first_byte>=8'hF8)&&(first_byte<=8'hFB)) state<=S_IMM32_LO_REQ;
                            else if ((first_byte>=8'hFC)&&(first_byte<=8'hFF)) state<=S_EXT16_REQ;
                            else begin
                                fault_ill<=1'b1; fault_addr<=instr_i;
                                if (trap_active) begin fault_lock<=1'b1; state<=S_FAULT_LOCK; end
                                else begin trap_epc<=instr_i; trap_cause<=CAUSE_ILL; trap_active<=1'b1; trap_enter<=1'b1; pc<=VECTOR_ILL; state<=S_FETCH_REQ; end
                            end
                        end
                        default: begin
                            fault_ill<=1'b1; fault_addr<=instr_i;
                            if (trap_active) begin fault_lock<=1'b1; state<=S_FAULT_LOCK; end
                            else begin trap_epc<=instr_i; trap_cause<=CAUSE_ILL; trap_active<=1'b1; trap_enter<=1'b1; pc<=VECTOR_ILL; state<=S_FETCH_REQ; end
                        end
                    endcase
                end

                S_RR_EXEC: begin
                    case (dec_op)
                        OP_MOV_RR: gpr[dec_a]<=gpr[dec_b];
                        OP_ADD_RR: gpr[dec_a]<=gpr[dec_a]+gpr[dec_b];
                        OP_SUB:    gpr[dec_a]<=gpr[dec_a]-gpr[dec_b];
                        OP_NAND:   gpr[dec_a]<=~(gpr[dec_a]&gpr[dec_b]);
                        OP_LT:     gpr[dec_a]<=(gpr[dec_a]<gpr[dec_b])?16'h0001:16'h0000;
                        OP_R_MISC: gpr[dec_a]<={1'b0,gpr[dec_a][15:1]};
                        OP_MOV_AA: areg[dec_a]<=areg[dec_b];
                        OP_ADDA_R: areg[dec_a]<=areg[dec_a]+sext_gpr_b;
                        default: begin end
                    endcase
                    debug_retire<=1'b1; debug_retired_opcode<=dec_op;
                    if (irq && !trap_active) begin trap_epc<=instr_i+32'd1; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                    else pc<=instr_i+32'd1;
                    state<=S_FETCH_REQ;
                end

                S_EXT16_REQ: begin if (mem_ack) state<=S_EXT16_GET; end
                S_EXT16_GET: begin
                    case (dec_op)
                        OP_R_MISC: begin
                            if (dec_b==2'b11) begin
                                // MOV Ad,[+d16]: PC-relative 32-bit address load.
                                mem_ea<=instr_i+sext_mem_rdata; load_ad<=dec_a; wide_mem_instr_len<=3'd3; state<=S_LD32_LO_REQ;
                            end else begin
                                if (dec_b==2'b01) gpr[dec_a]<=gpr[dec_a]+mem_rdata;
                                else gpr[dec_a]<=mem_rdata; // B=10 LDI.
                                debug_retire<=1'b1; debug_retired_opcode<=dec_op;
                                if (irq && !trap_active) begin trap_epc<=instr_i+32'd3; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                                else pc<=instr_i+32'd3;
                                state<=S_FETCH_REQ;
                            end
                        end
                        OP_LD16_BD: begin mem_ea<=areg[dec_b]+sext_mem_rdata; load_rd<=dec_a; state<=S_LD16_REQ; end
                        OP_ST16_BD: begin mem_ea<=areg[dec_a]+sext_mem_rdata; store_data16<=gpr[dec_b]; state<=S_ST16_REQ; end
                        OP_BRANCH: begin
                            if (dec_b==2'b11) begin
                                // MOV [+d16],As: PC-relative 32-bit address store.
                                mem_ea<=instr_i+sext_mem_rdata; store_data32<=areg[dec_a]; wide_mem_instr_len<=3'd3; state<=S_ST32_LO_REQ;
                            end else begin
                                debug_retire<=1'b1; debug_retired_opcode<=dec_op;
                                if (dec_b==2'b01) begin
                                    // CALL Alink,target: commit the 32-bit link before any IRQ entry.
                                    areg[dec_a]<=instr_i+32'd3;
                                    if (irq && !trap_active) begin trap_epc<=instr_i+sext_mem_rdata; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                                    else pc<=instr_i+sext_mem_rdata;
                                end else if (dec_b==2'b10) begin
                                    // LEA Ad,target: form a PC-relative 32-bit address without a memory read.
                                    areg[dec_a]<=instr_i+sext_mem_rdata;
                                    if (irq && !trap_active) begin trap_epc<=instr_i+32'd3; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                                    else pc<=instr_i+32'd3;
                                end else begin
                                    // JZ Rr,target.
                                    if (irq && !trap_active) begin
                                        trap_epc<=(gpr[dec_a]==16'h0000)?(instr_i+sext_mem_rdata):(instr_i+32'd3);
                                        trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ;
                                    end else if (gpr[dec_a]==16'h0000) pc<=instr_i+sext_mem_rdata;
                                    else pc<=instr_i+32'd3;
                                end
                                state<=S_FETCH_REQ;
                            end
                        end
                        OP_SYS: begin
                            debug_retire<=1'b1; debug_retired_opcode<=dec_op;
                            if (first_byte==ENC_JMP_REL) begin
                                // JMP target: signed 16-bit PC-relative control transfer.
                                if (irq && !trap_active) begin trap_epc<=instr_i+sext_mem_rdata; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                                else pc<=instr_i+sext_mem_rdata;
                            end else begin
                                // FC..FF: ADD An,#simm16.
                                areg[first_byte[1:0]]<=areg[first_byte[1:0]]+sext_mem_rdata;
                                if (irq && !trap_active) begin trap_epc<=instr_i+32'd3; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                                else pc<=instr_i+32'd3;
                            end
                            state<=S_FETCH_REQ;
                        end
                        default: begin
                            fault_ill<=1'b1; fault_addr<=instr_i;
                            if (trap_active) begin fault_lock<=1'b1; state<=S_FAULT_LOCK; end
                            else begin trap_epc<=instr_i; trap_cause<=CAUSE_ILL; trap_active<=1'b1; trap_enter<=1'b1; pc<=VECTOR_ILL; state<=S_FETCH_REQ; end
                        end
                    endcase
                end

                S_IMM32_LO_REQ: begin if (mem_ack) state<=S_IMM32_LO_GET; end
                S_IMM32_LO_GET: begin temp_lo16<=mem_rdata; state<=S_IMM32_HI_REQ; end
                S_IMM32_HI_REQ: begin if (mem_ack) state<=S_IMM32_HI_GET; end
                S_IMM32_HI_GET: begin
                    areg[first_byte[1:0]]<={mem_rdata,temp_lo16};
                    debug_retire<=1'b1; debug_retired_opcode<=OP_SYS;
                    if (irq && !trap_active) begin trap_epc<=instr_i+32'd5; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                    else pc<=instr_i+32'd5;
                    state<=S_FETCH_REQ;
                end

                S_LD16_REQ: begin if (mem_ack) state<=S_LD16_GET; end
                S_LD16_GET: begin
                    gpr[load_rd]<=mem_rdata;
                    debug_retire<=1'b1; debug_retired_opcode<=dec_op;
                    if (irq && !trap_active) begin trap_epc<=instr_i+((dec_op==OP_LD16)?32'd1:32'd3); trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                    else pc<=instr_i+((dec_op==OP_LD16)?32'd1:32'd3);
                    state<=S_FETCH_REQ;
                end

                S_ST16_REQ: begin
                    if (mem_ack) begin
                        debug_retire<=1'b1; debug_retired_opcode<=dec_op;
                        if (irq && !trap_active) begin trap_epc<=instr_i+((dec_op==OP_ST16)?32'd1:32'd3); trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                        else pc<=instr_i+((dec_op==OP_ST16)?32'd1:32'd3);
                        state<=S_FETCH_REQ;
                    end
                end

                S_LD32_LO_REQ: begin if (mem_ack) state<=S_LD32_LO_GET; end
                S_LD32_LO_GET: begin temp_lo16<=mem_rdata; state<=S_LD32_HI_REQ; end
                S_LD32_HI_REQ: begin if (mem_ack) state<=S_LD32_HI_GET; end
                S_LD32_HI_GET: begin
                    areg[load_ad]<={mem_rdata,temp_lo16};
                    debug_retire<=1'b1; debug_retired_opcode<=dec_op;
                    if (irq && !trap_active) begin trap_epc<=instr_i+wide_mem_instr_len; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                    else pc<=instr_i+wide_mem_instr_len;
                    state<=S_FETCH_REQ;
                end

                S_ST32_LO_REQ: begin if (mem_ack) state<=S_ST32_HI_REQ; end
                S_ST32_HI_REQ: begin
                    if (mem_ack) begin
                        debug_retire<=1'b1; debug_retired_opcode<=dec_op;
                        if (irq && !trap_active) begin trap_epc<=instr_i+wide_mem_instr_len; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                        else pc<=instr_i+wide_mem_instr_len;
                        state<=S_FETCH_REQ;
                    end
                end

                S_JMPA: begin
                    debug_retire<=1'b1; debug_retired_opcode<=OP_SYS;
                    if (irq && !trap_active) begin trap_epc<=areg[first_byte[1:0]]; trap_cause<=CAUSE_IRQ; trap_active<=1'b1; trap_enter<=1'b1; irq_ack<=1'b1; pc<=VECTOR_IRQ; end
                    else pc<=areg[first_byte[1:0]];
                    state<=S_FETCH_REQ;
                end

                S_IRET: begin
                    if (trap_active) begin
                        pc<=trap_epc; trap_active<=1'b0; debug_retire<=1'b1; debug_retired_opcode<=OP_SYS; state<=S_FETCH_REQ;
                    end else begin
                        fault_ill<=1'b1; fault_addr<=instr_i;
                        trap_epc<=instr_i; trap_cause<=CAUSE_ILL; trap_active<=1'b1; trap_enter<=1'b1; pc<=VECTOR_ILL; state<=S_FETCH_REQ;
                    end
                end

                S_FAULT_LOCK: begin fault_lock<=1'b1; state<=S_FAULT_LOCK; end
                default: begin
                    fault_ill<=1'b1; fault_addr<=instr_i;
                    if (trap_active) begin fault_lock<=1'b1; state<=S_FAULT_LOCK; end
                    else begin trap_epc<=instr_i; trap_cause<=CAUSE_ILL; trap_active<=1'b1; trap_enter<=1'b1; pc<=VECTOR_ILL; state<=S_FETCH_REQ; end
                end
            endcase
        end
    end
endmodule

`default_nettype wire
