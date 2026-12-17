module half_adder(input a, b, output sum, carry);

always @(*)
begin
    sum <= a ^ b;
    carry <= a & b;
end
endmodule
