module machineComparison(
input logic Ain, CLKnoisy, CLK50M,
output logic Z_moore, Z_mealy, 
output logic [2:0] S_moore,
output logic [1:0] S_mealy
);

logic CLOCK;

debouncer dec_m(.A_noisy(CLKnoisy), .CLK50M(CLK50M), .A(CLOCK));

sequenceDetectorMoore moore(.I(Ain), .CLK(CLOCK), .Z(Z_moore), .S(S_moore));

sequenceDetectorMealy mealy(.I(Ain), .CLK(CLOCK), .Z(Z_mealy), .St(S_mealy));

endmodule