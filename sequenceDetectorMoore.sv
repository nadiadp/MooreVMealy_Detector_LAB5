//sets states
parameter S0 = 3'b000, 
			 S1 = 3'b001, 
			 S2 = 3'b010, 
			 S3 = 3'b011, 
			 S4 = 3'b100;



module sequenceDetectorMoore(
input logic I, CLK,
output logic Z, 
output logic [2:0]S
);

			 
logic [2:0] State, Snext;


always_ff @ (negedge CLK)
begin
	State <= Snext;
end


always_comb
	begin
		case(State)
		S0: 
		if (I == 1'b0)
		Snext = S0;
		else 
		Snext = S1;
		
		S1: 
		if (I == 1'b0)
		Snext = S2;
		else
		Snext = S1;
		
		S2: 
		if (I == 1'b0)
		Snext = S0;
		else
		Snext = S3;
		
		S3: 
		if (I == 1'b0)
		Snext = S4;
		else
		Snext = S1;

		S4: 
		if (I == 1'b0)
		Snext = S0;
		else
		Snext = S1;
		
		
		endcase
	end
		
		
assign Z = (State == S4);
assign S = State;

endmodule