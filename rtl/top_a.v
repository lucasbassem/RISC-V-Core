module top_a(input clk, reset, output halted, trap,
        output [31:0] pc, instruction, debug_a0);
    wire [31:0] unused_data;
    riscv_single_cycle #(.IMEM_FILE("synthesis.hex")) cpu(
        clk,reset,halted,trap,pc,instruction,debug_a0,1'b0,1'b0,8'b0,32'b0,unused_data);
endmodule
