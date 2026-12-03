module cla_4bit (input [3:0] a, input [3:0] b, input cin, output [3:0] sum, output cout);
    wire [3:0] p=a^b;
    wire [3:0] g=a&b;
    wire [4:0] c;
    assign c[0]=cin;
    assign c[1]=g[0]|(p[0]&c[0]);
    assign c[2]=g[1]|(p[1]&g[0])|(p[1]&p[0]&c[0]);
    assign c[3]=g[2]|(p[2]&g[1])|(p[2]&p[1]&g[0])|(p[2]&p[1]&p[0]&c[0]);
    assign c[4]=g[3]|(p[3]&g[2])|(p[3]&p[2]&g[1])|(p[3]&p[2]&p[1]&g[0])|(p[3]&p[2]&p[1]&p[0]&c[0]);
    assign sum=p^c[3:0];
    assign cout=c[4];
endmodule

module simd_cla_8bit(input [7:0] a_in, input [7:0] b_in, input cin, input simd_mode, input clk, input reset, output reg [7:0] s_out, output reg cout_out, output reg cout_low);
    reg [7:0] a, b;
    reg c_in, mode_r;
    always @(posedge clk or posedge reset) begin
        if (reset) 
        begin
            a<=8'h00;
            b<=8'h00;
            c_in<=1'b0;
            mode_r<=1'b0;
        end 
        else 
        begin
            a<=a_in;
            b<=b_in;
            c_in<=cin;
            mode_r<=simd_mode;
        end
    end

    wire [7:0] s_comb;
    wire cout0, cout1;
    cla_4bit i1(a[3:0], b[3:0], c_in, s_comb[3:0], cout0);
    wire cin1_gated=(~mode_r)&cout0;
    cla_4bit CLA1 (a[7:4], b[7:4], cin1_gated, s_comb[7:4], cout1);
    always @(posedge clk or posedge reset) 
    begin
        if (reset) 
        begin
            s_out<=8'h00;
            cout_out<=1'b0;
            cout_low<=1'b0;
        end 
        else 
        begin
            s_out<=s_comb;
            cout_out<=cout1;
            cout_low<=cout0;
        end
    end
endmodule