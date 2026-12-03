module cla(input  [3:0] a_in, input  [3:0] b_in, input cin, input clk, input reset, output reg [3:0] s_out, output reg cout_out);    
    reg [3:0] a, b;
    reg c_in;
    always @(posedge clk or posedge reset) begin
        if (reset) 
        begin
            a<=4'b0000;
            b<=4'b0000;
            c_in<=1'b0;
        end 
        else begin
            a<=a_in;
            b<=b_in;
            c_in<=cin;
        end
    end
    wire [3:0] p, g, c, s;
    wire cout;
    assign p=a^b;
    assign g=a&b;
    assign c[0]=c_in;
    assign c[1]=g[0]|(p[0]&c[0]);
    assign c[2]=g[1]|(p[1]&g[0])|(p[1]&p[0]&c[0]);
    assign c[3]=g[2]|(p[2]&g[1])|(p[2]&p[1]&g[0])|(p[2]&p[1]&p[0]&c[0]);
    assign cout=g[3]|(p[3]&g[2])|(p[3]&p[2]&g[1])|(p[3]&p[2]&p[1]&g[0])|(p[3]&p[2]&p[1]&p[0]&c[0]);

    assign s=p^c;
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            s_out<=4'b0000;
            cout_out<=1'b0;
        end
        else begin
            s_out<=s;
            cout_out<=cout;
        end
    end
endmodule