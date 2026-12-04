//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    //Internal wires for adder sums, carries, and next state D inputs
    wire [5:0] sum;
    wire [5:0] carry;
    wire [5:0] next_state;
    wire rollover;
    
    //Detect when counter is at 59
    assign rollover = en & state[5] & state[4] & state[3] & (~state[2]) & state[1] & state[0];
    
    //If rolling over from 59, feed 0 into DFFs on next clock edge
    assign next_state = rollover ? 6'b000000 : sum;
    
    //Bit 0: B is connected to 'en' so it adds 1 when running, 0 when paused
    full_adder bit0_FA (
        .A(state[0]),
        .B(en),
        .Cin(1'b0),
        .Y(sum[0]),
        .Cout(carry[0])
    );
    
    dff bit0_DFF (
        .d(next_state[0]),
        .clk(clk),
        .rst(rst),
        .q(state[0])
    );
    
    //Bit 1
    full_adder bit1_FA (
        .A(state[1]),
        .B(1'b0),
        .Cin(carry[0]),
        .Y(sum[1]),
        .Cout(carry[1])
    );
    
    dff bit1_DFF (
        .d(next_state[1]),
        .clk(clk),
        .rst(rst),
        .q(state[1])
    );
    
    //Bit 2
    full_adder bit2_FA (
        .A(state[2]),
        .B(1'b0),
        .Cin(carry[1]),
        .Y(sum[2]),
        .Cout(carry[2])
    );
    
    dff bit2_DFF (
        .d(next_state[2]),
        .clk(clk),
        .rst(rst),
        .q(state[2])
    );
    
    //Bit 3
    full_adder bit3_FA (
        .A(state[3]),
        .B(1'b0),
        .Cin(carry[2]),
        .Y(sum[3]),
        .Cout(carry[3])
    );
    
    dff bit3_DFF (
        .d(next_state[3]),
        .clk(clk),
        .rst(rst),
        .q(state[3])
    );
    
    //Bit 4
    full_adder bit4_FA (
        .A(state[4]),
        .B(1'b0),
        .Cin(carry[3]),
        .Y(sum[4]),
        .Cout(carry[4])
    );
    
    dff bit4_DFF (
        .d(next_state[4]),
        .clk(clk),
        .rst(rst),
        .q(state[4])
    );
    
    //Bit 5
    full_adder bit5_FA (
        .A(state[5]),
        .B(1'b0),
        .Cin(carry[4]),
        .Y(sum[5]),
        .Cout(carry[5])
    );
    
    dff bit5_DFF (
        .d(next_state[5]),
        .clk(clk),
        .rst(rst),
        .q(state[5])
    );
    
    
endmodule