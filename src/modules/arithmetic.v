/**
@file arithmetic.v
@note Module for adders for 1, 8, 16 bits operations
*/

/**
@fn             full_adder_1bit
@brief          1-bit full adder
@param a        input A
@param b        input B
@param c_in     carry input
@return         sum sum of input A and B
@return         c_out output carry
*/
module full_adder_1bit
(
    input wire a,
    input wire b,
    input wire c_in,
    output wire sum,
    output wire c_out
);

assign sum = a ^ b ^ c_in;
assign c_out = ((a ^ b) & c_in) | (a & b);
endmodule

/**
@fn             sum_8bit
@brief          8-bit full adder
@param a        input register A, 8 bit long
@param b        input register B, 8 bit long
@param c_in     Initial carry
@return         sum register with the sum of input A and B
@return         c_out output carry
*/
module sum_8bit (
    input  wire [7:0] a,
    input  wire [7:0] b,
    output wire [7:0] s,
    output wire       c
);

    wire [8:0] carry;               // Create a carry register
    assign carry[0] = 1'b0;         // Set initial carry at 0    
    assign c        = carry[8];     // Assign the carry out on the last carry cell

    genvar i;

    // Create 8 full adders for each bit
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_fa
            full_adder_1bit fa (
                .a     (a[i]),
                .b     (b[i]),
                .c_in  (carry[i]),
                .sum   (s[i]),
                .c_out (carry[i+1])
            );
        end
    endgenerate

endmodule

/**
@fn             sum_16bit
@brief          16-bit full adder
@param a        input register A, 16 bit long
@param b        input register B, 16 bit long
@param c_in     Initial carry
@return         sum register with the sum of input A and B
@return         c_out output carry
*/
module sum_16bit (
    input  wire [15:0] a,
    input  wire [15:0] b,
    output wire [15:0] s,
    output wire        c
);

    wire [16:0] carry;
    assign carry[0] = 1'b0;
    assign c        = carry[16];

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_fa
            full_adder_1bit fa (
                .a     (a[i]),
                .b     (b[i]),
                .c_in  (carry[i]),
                .sum   (s[i]),
                .c_out (carry[i+1])
            );
        end
    endgenerate

endmodule
