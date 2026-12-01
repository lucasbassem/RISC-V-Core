`timescale 1ns/1ps
module riscv_multicycle #(parameter IMEM_FILE="") (
    input clk, reset, output reg halted, trap, output reg [31:0] pc,
    output wire [31:0] instruction, debug_a0,
    input debug_en, debug_we, input [7:0] debug_addr,
    input [31:0] debug_wdata, output [31:0] debug_rdata);
    reg [31:0] imem[0:255], regs[0:31];
    reg [31:0] ir, a, b, alu_out, target, sequential_pc;
    integer i;
    initial begin
        for(i=0;i<256;i=i+1) imem[i]=32'hff;
        if(IMEM_FILE!="") $readmemh(IMEM_FILE,imem);
    end
    assign instruction=ir;
    assign debug_a0=regs[10];
    wire [6:0] op=ir[6:0], f7=ir[31:25];
    wire [2:0] f3=ir[14:12];
    wire [4:0] rd=ir[11:7], rs1=ir[19:15], rs2=ir[24:20];
    wire [31:0] ii={{20{ir[31]}},ir[31:20]};
    wire [31:0] si={{20{ir[31]}},ir[31:25],ir[11:7]};
    wire [31:0] bi={{19{ir[31]}},ir[31],ir[7],ir[30:25],ir[11:8],1'b0};
    wire [31:0] ji={{11{ir[31]}},ir[31],ir[19:12],ir[20],ir[30:21],1'b0};
    wire is_load=op==7'h03, is_store=op==7'h23;
    wire is_branch=op==7'h63, is_jump=op==7'h6f || op==7'h67;
    wire [2:0] state;
    wire ir_write, operand_write, execute, mem_enable, reg_write;
    reg legal;
    always @* begin
        legal=0;
        case(op)
            7'h33: case({f7,f3})
                10'b0000000_000,10'b0100000_000,10'b0000000_111,
                10'b0000000_110,10'b0000001_000: legal=1;
            endcase
            7'h13: legal=f3==0 || (f3==1 && f7==0);
            7'h03,7'h23: legal=f3==2;
            7'h63: legal=f3==0 || f3==1;
            7'h6f: legal=1;
            7'h67: legal=f3==0;
        endcase
    end
    // A single ALU adder is reused in IF, ID and EX via operand multiplexers.
    reg [31:0] lhs, rhs, alu;
    reg [2:0] alu_op;
    always @* begin
        lhs=a; rhs=b; alu_op=0;
        if(state==0) begin lhs=pc; rhs=4; end
        else if(state==1) begin lhs=pc; rhs=(op==7'h6f)?ji:bi; end
        else case(op)
            7'h33: case({f7,f3})
                10'b0100000_000: alu_op=1;
                10'b0000000_111: alu_op=2;
                10'b0000000_110: alu_op=3;
                10'b0000001_000: alu_op=5;
            endcase
            7'h13: begin rhs=ii; if(f3==1) begin rhs={27'b0,ir[24:20]}; alu_op=4; end end
            7'h03,7'h67: rhs=ii;
            7'h23: rhs=si;
            7'h63: alu_op=1;
        endcase
        case(alu_op)
            0: alu=lhs+rhs;
            1: alu=lhs-rhs;
            2: alu=lhs & rhs;
            3: alu=lhs | rhs;
            4: alu=lhs << rhs[4:0];
            5: alu=lhs * rhs;
            default: alu=0;
        endcase
    end
    wire branch_taken=is_branch && ((f3==0)?(alu==0):(alu!=0));
    wire [31:0] jump_target=(op==7'h67)?(alu & 32'hfffffffe):target;
    wire [31:0] chosen_pc=(is_jump || branch_taken)?jump_target:sequential_pc;
    wire fetch_ok=pc<1024 && pc[1:0]==0;
    wire address_ok=alu<1024 && alu[1:0]==0;
    wire target_ok=chosen_pc<1024 && chosen_pc[1:0]==0;
    wire fault=(state==0 && !fetch_ok) || (state==1 && !legal && ir!=32'hff) ||
        (state==2 && ((!target_ok) || ((is_load || is_store) && !address_ok)));
    wire stop=state==1 && ir==32'hff;
    multicycle_controller controller(clk,reset,fault,stop,is_load,is_store,is_branch,
        state,ir_write,operand_write,execute,mem_enable,reg_write);
    wire ram_en=debug_en || (!reset && !halted && mem_enable);
    wire ram_we=debug_en?debug_we:(!reset && !halted && mem_enable && is_store);
    wire [31:0] load_data;
    data_memory memory(clk,ram_en,ram_we,debug_en?debug_addr:alu_out[9:2],
        debug_en?debug_wdata:b,load_data);
    assign debug_rdata=load_data;
    wire [31:0] writeback=is_load?load_data:(is_jump?sequential_pc:alu_out);
    always @(posedge clk) begin
        if(reset) begin
            pc<=0; halted<=0; trap<=0;
            ir<=32'hff; a<=0; b<=0; alu_out<=0; target<=0; sequential_pc<=0;
            for(i=0;i<32;i=i+1) regs[i]<=0;
            regs[2]<=1024;
        end else if(!halted && !debug_en) begin
            if(fault || stop) begin halted<=1; trap<=fault; end
            else begin
                if(ir_write) begin ir<=imem[pc[9:2]]; sequential_pc<=alu; end
                if(operand_write) begin
                    a<=rs1==0?0:regs[rs1]; b<=rs2==0?0:regs[rs2]; target<=alu;
                end
                if(execute) begin
                    alu_out<=alu;
                    if(is_branch) pc<=chosen_pc;
                    if(is_jump) target<=jump_target;
                end
                if(mem_enable && is_store) pc<=sequential_pc;
                if(reg_write) begin
                    if(rd!=0) regs[rd]<=writeback;
                    pc<=is_jump?target:sequential_pc;
                end
            end
            regs[0]<=0;
        end
    end
endmodule
