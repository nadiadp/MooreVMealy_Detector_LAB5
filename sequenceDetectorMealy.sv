//sets states
parameter St0 = 3'b00, 
			 St1 = 3'b01, 
			 St2 = 3'b10, 
			 St3 = 3'b11; 


module sequenceDetectorMealy(
input logic I, CLK,
output logic Z, 
output logic [1:0] St
);


logic [1:0] State, Snext;


always_ff @ (negedge CLK)
begin
	State <= Snext;
end

always_comb
begin
	case(State)
	S0:
	if(I == 1'b0)
	Snext = St0;
	else
	Snext = St1;
	
	S1:
	if(I == 1'b0)
	Snext = St2;
	else
	Snext = St1;
	
	S2:
	if(I == 1'b0)
	Snext = St0;
	else
	Snext = St3;
	
	S3:
	if(I == 1'b0)
	Snext = St2;
	else
	Snext = St1;
	
	endcase
end

assign z = ((State == S3) & (I == 1'b0));
assign S = State;

endmodule