//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    D_flip_flop t0 
    (
        .D(load ? (load_value > 6'd59) ? 1'b0 : load_value[0] : ((!en || state == 6'd0) ? state[0] : ~state[0])),
        .clk(clk), 
        .rst(rst), 
        .Q(state[0])
    );

    D_flip_flop t1 (
        .D(load ? (load_value > 6'd59) ? 1'b0 : load_value[1] : ((!en || state == 6'd0) ? state[1] : (state[1] ^ ~state[0]))),
        .clk(clk), 
        .rst(rst), 
        .Q(state[1])
    );

    D_flip_flop t2 (
        .D(load ? (load_value > 6'd59) ? 1'b0 : load_value[2] : ((!en || state == 6'd0) ? state[2] : (state[2] ^ (~state[0] & ~state[1])))),
        .clk(clk), 
        .rst(rst), 
        .Q(state[2])
    );

    D_flip_flop t3 (
        .D(load ? (load_value > 6'd59) ? 1'b0 : load_value[3] : ((!en || state == 6'd0) ? state[3] : (state[3] ^ (~state[0] & ~state[1] & ~state[2])))),
        .clk(clk), 
        .rst(rst), 
        .Q(state[3])
    );

    D_flip_flop t4 (
        .D(load ? (load_value > 6'd59) ? 1'b0 : load_value[4] : ((!en || state == 6'd0) ? state[4] : (state[4] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3])))),
        .clk(clk), 
        .rst(rst), 
        .Q(state[4])
    );

    D_flip_flop t5 (
        .D(load ? (load_value > 6'd59) ? 1'b0 : load_value[5] : ((!en || state == 6'd0) ? state[5] : (state[5] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4])))),
        .clk(clk), 
        .rst(rst), 
        .Q(state[5])
    );

endmodule