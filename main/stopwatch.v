//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

    D_flip_flop s0 
    (
        .D(en ? ((state == 6'd59) ? 0 : ~state[0]) : state[0]),
        .clk(clk), 
        .rst(rst), 
        .Q(state[0])
    );

    D_flip_flop  s1 (
        .D(en ? ((state == 6'd59) ? 0 : (state[1] ^ state[0])) : state[1]),
        .clk(clk),
        .rst(rst),
        .Q(state[1])
    );

    D_flip_flop s2 (
        .D(en ? ((state == 6'd59) ? 0 : (state[2] ^ (state[1] & state[0]))) : state[2] ), 
        .clk(clk), 
        .rst(rst), 
        .Q(state[2])
    );

    D_flip_flop s3 (
        .D(en ? ((state == 6'd59) ? 0 : (state[3] ^ (state[2] & state[1] & state[0]))) : state[3]),
        .clk(clk), 
        .rst(rst), 
        .Q(state[3])
    );

    D_flip_flop s4 (
        .D(en ? ((state == 6'd59) ? 0 : (state[4] ^ (state[3] & state[2] & state[1] & state[0]))) : state[4]),
        .clk(clk), 
        .rst(rst), 
        .Q(state[4])
    );

    D_flip_flop s5 (
        .D(en ? ((state == 6'd59) ? 0 : (state[5] ^ (state[4] & state[3] & state[2] & state[1] & state[0]))) : state[5]),
        .clk(clk), 
        .rst(rst), 
        .Q(state[5])
    );

endmodule



