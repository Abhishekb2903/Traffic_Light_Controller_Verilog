module traffic_light(
input clk,
input reset,
output reg [2:0] light
);

parameter RED = 3'b100;
parameter GREEN = 3'b001;
parameter YELLOW = 3'b010;

reg [1:0] state;

always @(posedge clk or posedge reset)
begin
if(reset)
state <= 0;
else
state <= state + 1;
end

always @(*)
begin
case(state)
0: light = RED;
1: light = GREEN;
2: light = YELLOW;
default: light = RED;
endcase
end

endmodule