`timescale 1ns/1ps
// Single port, synchronous falling-edge RAM. No extra output register.
module data_memory(input clk, en, we, input [7:0] addr,
                   input [31:0] din, output [31:0] dout);
`ifdef VIVADO_RAM
    data_ram_ip ram(.clka(~clk), .ena(en), .wea(we), .addra(addr), .dina(din), .douta(dout));
`else
    reg [31:0] mem[0:255];
    reg [31:0] q;
    integer i;
    initial for(i=0;i<256;i=i+1) mem[i]=0;
    always @(negedge clk) if(en) begin
        if(we) mem[addr]<=din;
        q<=mem[addr];
    end
    assign dout=q;
`endif
endmodule
