`timescale 1ns/1ps
// One instruction is active at a time; arithmetic bypasses MEM.
// IF=0: IR/PC+4 latch; ID=1: operands/branch target latch;
// EX=2: ALU/address/branch; MEM=3: RAM transfer; WB=4: commit;
// STOP=5 freezes architectural state. Faults always suppress side effects.
module multicycle_controller(input clk, reset, fault, stop,
    input is_load, is_store, is_branch,
    output reg [2:0] state,
    output wire ir_write, operand_write, execute, mem_enable, reg_write);
    localparam IF=0, ID=1, EX=2, MEM=3, WB=4, STOP=5;
    reg [2:0] next_state;
    always @* begin
        next_state=state;
        if(fault || stop) next_state=STOP;
        else case(state)
            IF: next_state=ID;
            ID: next_state=EX;
            EX: if(is_load || is_store) next_state=MEM;
                else if(is_branch) next_state=IF;
                else next_state=WB;
            MEM: if(is_load) next_state=WB; else next_state=IF;
            WB: next_state=IF;
            default: next_state=STOP;
        endcase
    end
    always @(posedge clk) if(reset) state<=IF; else state<=next_state;
    assign ir_write=(state==IF) && !fault;
    assign operand_write=(state==ID) && !fault && !stop;
    assign execute=(state==EX) && !fault;
    assign mem_enable=(state==MEM) && !fault;
    assign reg_write=(state==WB) && !fault;
endmodule
