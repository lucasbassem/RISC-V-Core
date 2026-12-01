`timescale 1ns/1ps
// ECE505 Part A: educational RV32 subset plus MUL and custom HALT.
// Instructions/registers update on rising edges; data RAM on falling edges.
// Address units are BYTES. Memories contain 256 32-bit words each.
module riscv_single_cycle #(
    parameter IMEM_FILE = ""
) (
    input wire clk,
    input wire reset,
    output reg halted,
    output reg trap,
    output reg [31:0] pc,
    output wire [31:0] instruction,
    output wire [31:0] debug_a0,
    input debug_en, debug_we, input [7:0] debug_addr,
    input [31:0] debug_wdata, output [31:0] debug_rdata
);
    reg [31:0] imem [0:255];
    reg [31:0] regs [0:31];
    wire [31:0] load_data;
    integer i;
    initial begin
        for (i=0; i<256; i=i+1) begin
            imem[i] = 32'h000000ff;
        end
        if (IMEM_FILE != "") $readmemh(IMEM_FILE, imem);
    end

    wire fetch_ok = (pc < 1024) && (pc[1:0] == 0);
    assign instruction = fetch_ok ? imem[pc[9:2]] : 32'h00000000;
    assign debug_a0 = regs[10];
    wire [6:0] opcode = instruction[6:0];
    wire [2:0] funct3 = instruction[14:12];
    wire [6:0] funct7 = instruction[31:25];
    wire [4:0] rd = instruction[11:7];
    wire [4:0] rs1 = instruction[19:15];
    wire [4:0] rs2 = instruction[24:20];
    wire [31:0] a = (rs1 == 0) ? 32'b0 : regs[rs1];
    wire [31:0] b = (rs2 == 0) ? 32'b0 : regs[rs2];
    wire [31:0] imm_i = {{20{instruction[31]}},instruction[31:20]};
    wire [31:0] imm_s = {{20{instruction[31]}},instruction[31:25],instruction[11:7]};
    wire [31:0] imm_b = {{19{instruction[31]}},instruction[31],instruction[7],
                         instruction[30:25],instruction[11:8],1'b0};
    wire [31:0] imm_j = {{11{instruction[31]}},instruction[31],instruction[19:12],
                         instruction[20],instruction[30:21],1'b0};
    reg [31:0] next_pc, result, address;
    reg reg_write, mem_read, mem_write, illegal, stop;
    wire address_ok = (address < 1024) && (address[1:0] == 0);
    wire target_ok = (next_pc < 1024) && (next_pc[1:0] == 0);
    wire fault = !fetch_ok || illegal ||
                 ((mem_read || mem_write) && !address_ok) ||
                 (!stop && !target_ok);
    wire [31:0] writeback = mem_read ? load_data : result;

    // Combinational instruction decode, execute, and next-PC selection.
    always @* begin
        next_pc = pc + 4;
        result = 0;
        address = 0;
        reg_write = 0;
        mem_read = 0;
        mem_write = 0;
        illegal = 0;
        stop = 0;
        // The handout says 8-bit "opcode 11111111", although RISC-V opcodes
        // are 7 bits. Use the explicit custom instruction word 0x000000ff.
        if (instruction == 32'h000000ff) stop = 1;
        else case (opcode)
            7'b0110011: begin
                reg_write = 1;
                case ({funct7,funct3})
                    10'b0000000_000: result = a + b; // ADD
                    10'b0100000_000: result = a - b; // SUB
                    10'b0000000_111: result = a & b; // AND
                    10'b0000000_110: result = a | b; // OR
                    10'b0000001_000: result = a * b; // MUL: low 32 bits
                    default: illegal = 1;
                endcase
            end
            7'b0010011: begin
                reg_write = 1;
                if (funct3 == 3'b000) result = a + imm_i; // ADDI
                else if (funct3 == 3'b001 && funct7 == 0)
                    result = a << instruction[24:20]; // SLLI
                else illegal = 1;
            end
            7'b0000011: begin // LW
                address = a + imm_i;
                mem_read = 1;
                reg_write = 1;
                if (funct3 != 3'b010) illegal = 1;
            end
            7'b0100011: begin // SW
                address = a + imm_s;
                mem_write = 1;
                if (funct3 != 3'b010) illegal = 1;
            end
            7'b1100011: begin
                case (funct3)
                    3'b000: if (a == b) next_pc = pc + imm_b; // BEQ
                    3'b001: if (a != b) next_pc = pc + imm_b; // BNE
                    default: illegal = 1;
                endcase
            end
            7'b1101111: begin // JAL
                reg_write = 1;
                result = pc + 4;
                next_pc = pc + imm_j;
            end
            7'b1100111: begin // JALR: target uses OLD rs1, even when rd=rs1
                reg_write = 1;
                result = pc + 4;
                next_pc = (a + imm_i) & 32'hfffffffe;
                if (funct3 != 0) illegal = 1;
            end
            default: illegal = 1;
        endcase
    end

    wire ram_en=debug_en || (!reset && !halted && !fault && (mem_read || mem_write));
    wire ram_we=debug_en?debug_we:(!reset && !halted && !fault && mem_write);
    data_memory memory(clk,ram_en,ram_we,debug_en?debug_addr:address[9:2],
        debug_en?debug_wdata:b,load_data);
    assign debug_rdata=load_data;

    // Architectural state commits once per full clock cycle.
    always @(posedge clk) begin
        if (reset) begin
            pc <= 0;
            halted <= 0;
            trap <= 0;
            for (i=0; i<32; i=i+1) regs[i] <= 0;
            regs[2] <= 1024; // stack grows down; first frame uses 1016..1023
        end else if (!halted) begin
            if (fault) begin
                trap <= 1;
                halted <= 1;
            end else if (stop) halted <= 1;
            else begin
                pc <= next_pc;
                if (reg_write && rd != 0) regs[rd] <= writeback;
            end
            regs[0] <= 0;
        end
    end
endmodule
