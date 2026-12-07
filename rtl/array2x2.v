module array2x2(
    input clk,
    input rst,
    input en,
    input signed [7:0] a_row0,
    input signed [7:0] a_row1,
    input signed [7:0] b_col0,
    input signed [7:0] b_col1,
    output signed [31:0] c00,
    output signed [31:0] c01,
    output signed [31:0] c10,
    output signed [31:0] c11
);
reg signed [7:0] a1_delay;
reg signed [7:0] b1_delay;
wire signed [7:0] a00_out;
wire signed [7:0] b00_out;
wire signed [7:0] a10_out;
wire signed [7:0] b01_out;

always @(posedge clk) 
begin
    if(rst) 
    begin
        a1_delay<=0;
        b1_delay<=0;
    end
    else if(en)
    begin
        a1_delay<=a_row1;
        b1_delay<=b_col1;
    end
end



pe PE00(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a_in(a_row0),
    .b_in(b_col0),
    .a_out(a00_out),
    .b_out(b00_out),
    .acc(c00)
);

pe PE01(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a_in(a00_out),
    .b_in(b1_delay),
    .b_out(b01_out),
    .acc(c01)
);

pe PE10(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a_in(a1_delay),
    .b_in(b00_out),
    .a_out(a10_out),
    .acc(c10)
);

pe PE11(
    .clk(clk),
    .rst(rst),
    .en(en),
    .a_in(a10_out),
    .b_in(b01_out),
    .acc(c11)
);
endmodule