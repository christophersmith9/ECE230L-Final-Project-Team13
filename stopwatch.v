//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output reg [5:0] state     //6-bits to represent the highest number 59
);
    //Internal wires for combinational logic before the flip flops
    wire [5:0] add_operand;
    wire [5:0] adder_sum;
    wire [5:0] next_state;
    
    //Enable/Pause logic
    assign add_operand = en ? 6'b000001 : 6'b000000;
    
    //Adder circuit
    assign adder_sum = state + add_operand;
    
    //Modulo 60 rollover logic
    assign next_state = (en && (state == 6'b111011)) ? 6'b000000 : adder_sum;
    
    //Flip-Flops stage
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= 6'b000000;
        end
        else begin
            state <= next_state;
        end
    end
   
endmodule

