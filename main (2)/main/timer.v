//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

reg [5:0] current_state;

assign state = current_state;

always @(posedge clk, posedge rst) begin
    
    if (rst)

        current_state <= 6'd0;
    
    else if (load)

        current_state <= load_value;

    else if (!en)

        current_state <= current_state;

    else 

        current_state <= (current_state == 6'd0) ? 6'd0 : current_state - 1;


end


endmodule