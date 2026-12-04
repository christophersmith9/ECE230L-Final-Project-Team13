//Timer: 6-bit(0-63) downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state      //6-bits to represent the highest number 59
);
    
    wire [5:0] en_mux;      //Enable when bit should flip
    wire [5:0] next_state;  //Calculated next state before load_mux
    wire [5:0] load_mux;    //Calculated input to DFF's after load_mux

    //Check if state is 0
    wire state_not_zero = state[5] | state[4] | state[3] | state[2] | state[1] | state[0];
    //Check if enabled and not at 0
    assign en_mux[0] = en & state_not_zero;

    genvar i;
    generate
        for (i = 0; i < 6; i = i + 1) begin
            //Flip state[i] if en, otherwise hold
            assign next_state[i] = state[i] ^ en_mux[i];
            
            //Mux to select between loading values and next/current state
            assign load_mux[i] = (load) ? load_value[i] : next_state[i];

            dff dff(
                .d(load_mux[i]),
                .clk(clk),
                .rst(rst),
                .q(state[i])
            );      

            //Flip bit i+1 if i flipped
            if (i < 5) begin
                assign en_mux[i + 1] = en_mux[i] & ~state[i];
            end
        end
    endgenerate


endmodule