module alu_tb;
reg [7:0]a;
reg [7:0]b;
reg [2:0]sel;
wire [7:0]out;
wire carry;
wire overflow;
wire zero;
alu uut (.a(a),.b(b),.sel(sel),.out(out),.carry(carry),.overflow(overflow),.zero(zero));
initial begin
    $dumpfile("aluwave.vcd");
    $dumpvars(0,alu_tb);
    $monitor("time=%0t a=%b b=%b sel=%b out=%b carry=%b overflow=%b zero=%b",$time,a,b,sel,out,carry,overflow,zero);
    //sample
    a=8'd5;
    b=8'd7;
    sel=3'b000;
    #10;
    a=8'd7;
    b=8'd255;
    sel=3'b000;
    #10;
    a=8'd7;
    b=8'd255;
    sel=3'b001;
    #10;
    a=8'd7;
    b=8'd255;
    sel=3'b010;
    #10;
    a=8'd7;
    b=8'd255;
    sel=3'b011;
    #10;
    a=8'd7;
    b=8'd255;
    sel=3'b100;
    #10;
    a=8'd7;
    sel=3'b101;
    #10;
    b=8'd255;
    sel=3'b110;
    #10;
    a=8'd64;
    b=8'd24;
    sel=3'b111;
    #10;

    


    $finish;
end
endmodule
     
