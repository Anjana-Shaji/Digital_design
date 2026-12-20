module full_subtractor(
    input logic a,b,bin,
    output logic diff,borrow
);
assign diff = a^b^bin;
assign borrow = (~a&b) | (~a&bin) | (b&bin);
endmodule