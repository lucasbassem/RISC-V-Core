`timescale 1ns/1ps
module tb_part_b;
    reg clk = 0;
    reg reset = 1;
    wire halted, trap;
    wire [31:0] pc, instruction, debug_a0;
    reg debug_en=0, debug_we=0;
    reg [7:0] debug_addr=0;
    reg [31:0] debug_wdata=0;
    wire [31:0] debug_rdata;
    riscv_multicycle dut(clk, reset, halted, trap, pc, instruction, debug_a0,
        debug_en,debug_we,debug_addr,debug_wdata,debug_rdata);
    task set_memory;
        input [7:0] addr; input [31:0] value;
        begin
            debug_en=1; debug_we=1; debug_addr=addr; debug_wdata=value;
            @(negedge clk); #1; debug_we=0;
        end
    endtask
    task check_memory;
        input [7:0] addr; input [31:0] expected; input [511:0] label_text;
        begin
            debug_en=1; debug_we=0; debug_addr=addr;
            @(negedge clk); #1; check(debug_rdata,expected,label_text);
            debug_en=0;
        end
    endtask
    always #5 clk = ~clk;
    integer state_fd;
    initial begin
        state_fd=$fopen("results/states.csv","w");
        $fdisplay(state_fd,"test,time,state,pc,instruction");
    end
    always @(posedge clk) if(!reset && !halted)
        $fdisplay(state_fd,"%0s,%0t,%0d,%08x,%08x",test_name,$time,dut.state,pc,instruction);
    integer failures = 0;
    integer cycles, k, trace_fd, memory_fd;
    reg [255:0] test_name;
    reg [31:0] saved_pc;

    // Log architectural writes before the nonblocking commit.
    always @(posedge clk) begin
        if (!reset && !halted)
            $fdisplay(trace_fd, "%0s,%0t,%08x,%08x,%0d,%0d,%08x",
                      test_name, $time, pc, instruction,
                      dut.reg_write && !dut.fault && !dut.stop && dut.rd != 0,
                      dut.rd, dut.writeback);
    end
    task check;
        input [31:0] got, expected;
        input [511:0] label_text;
        begin
            if (got !== expected) begin
                $display("FAIL %0s: got %08x expected %08x", label_text, got, expected);
                failures = failures + 1;
            end else $display("PASS %0s = %08x (%0d)", label_text, got, got);
        end
    endtask
    task prepare;
        input [255:0] name;
        begin
            reset = 1;
            test_name = name;
            @(posedge clk); #1;
            for (k=0; k<256; k=k+1) begin
                dut.imem[k] = 32'h000000ff;
                set_memory(k,0);
            end
        end
    endtask
    task run_program;
        input expect_trap;
        begin
            // Deassert immediately after a rising edge, allowing a falling-edge
            // RAM access before the next instruction commits.
            @(posedge clk); #1; debug_en=0; reset = 0;
            cycles = 0;
            while (!halted && cycles < 5000) begin
                @(posedge clk); #1;
                cycles = cycles + 1;
                check_x0;
            end
            if (!halted) begin
                failures = failures + 1;
                $display("FAIL %0s timeout", test_name);
            end
            check({31'b0,trap}, {31'b0,expect_trap}, "trap status");
            $display("RUN %0s: %0d cycles including HALT/trap", test_name, cycles);
            saved_pc = pc;
            repeat (2) begin @(posedge clk); #1; end
            check(pc, saved_pc, "PC stable after halt");
            debug_en=1; debug_we=0;
            for (k=0; k<256; k=k+1) begin
                debug_addr=k; @(negedge clk); #1;
                $fdisplay(memory_fd,"%0s,%0d,%08x",test_name,k*4,debug_rdata);
            end
            debug_en=0;
        end
    endtask
    task check_x0;
        begin
            if (dut.regs[0] !== 0) begin
                failures = failures + 1;
                $display("FAIL x0 changed");
            end
        end
    endtask
    initial begin
        trace_fd = $fopen("results/trace.csv","w");
        memory_fd = $fopen("results/memory.csv","w");
        if (!trace_fd || !memory_fd) $fatal(1,"Cannot create result files");
        $fdisplay(trace_fd,"test,time,pc,instruction,reg_write,rd,value");
        $fdisplay(memory_fd,"test,byte_address,value_hex");
        $dumpfile("results/part_b.vcd");
        $dumpvars(0,tb_part_b);
        prepare("program1");
        $readmemh("programs/program1.hex",dut.imem,0,8);
        run_program(0);
        check_memory(0,16,"program1 mem[0]");
        check_memory(5,108,"program1 mem[20]");
        prepare("program2");
        $readmemh("programs/program2.hex",dut.imem,0,11);
        run_program(0);
        check_memory(2,15,"program2 mem[8]");
        check_memory(3,584,"program2 mem[12]");
        prepare("factorial");
        $readmemh("programs/factorial.hex",dut.imem,0,18);
        run_program(0);
        check_memory(0,479001600,"factorial mem[0] = 12!");
        check(dut.regs[2],1024,"factorial restored SP");
        check(dut.regs[1],8,"factorial restored RA");
        prepare("branch_sum");
        $readmemh("programs/branch_sum.hex",dut.imem,0,12);
        run_program(0);
        check_memory(4,55,"branch sum mem[16]");
        check_memory(5,1,"branch sum success mem[20]");
        prepare("edge_cases");
        $readmemh("programs/edge_cases.hex",dut.imem,0,23);
        run_program(0);
        check_memory(6,85,"AND");
        check_memory(7,32'hffffffff,"OR");
        check_memory(8,32'h80000000,"SLLI by 31");
        check_memory(9,0,"writes to x0 discarded");
        check_memory(10,32'hffffff56,"negative MUL low bits");
        check_memory(11,68,"JALR rd=rs1 return address");
        check_memory(12,1,"untaken branches and odd JALR target");
        prepare("illegal");
        dut.imem[0]=0;
        run_program(1);
        check(pc,0,"illegal instruction PC");
        prepare("misaligned_store");
        dut.imem[0]=32'h00002123; // sw x0,2(x0)
        set_memory(0,32'h12345678);
        run_program(1);
        check_memory(0,32'h12345678,"misaligned store has no side effect");
        prepare("out_of_range_load");
        dut.imem[0]=32'h40002283; // lw t0,1024(x0)
        run_program(1);
        check(dut.regs[5],0,"faulting load has no register write");
        $fclose(trace_fd);
        $fclose(memory_fd);
        if (failures != 0) $fatal(1,"%0d failures",failures);
        $display("ALL PART B TESTS PASSED");
        $finish;
    end
endmodule
