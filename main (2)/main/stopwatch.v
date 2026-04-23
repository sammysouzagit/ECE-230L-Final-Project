//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

reg [5:0] current_state;

assign state = current_state;

always @(posedge clk, posedge rst) begin
    
    if (rst)

        current_state <= 6'd0;
    
    else if (!en)

        current_state <= current_state;
    
    else 

        current_state <= (current_state == 6'd59) ? 6'd0 : current_state + 1;



end
    
   
endmodule




