module half_adder(
    input logic a,b,
    output logic sum,c
    );
    assign sum = a^b;
    assign c = a&b;
 endmodule
