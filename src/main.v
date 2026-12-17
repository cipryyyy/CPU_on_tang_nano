module top (
    input  wire       clk,
    output wire [5:0] led
);

    reg  [7:0] a;
    reg  [7:0] b;
    wire [7:0] sum;
    wire       c;

    // Create an 8-bit adder
    sum_8bit fa (
        .a (a),
        .b (b),
        .s (sum),
        .c (c)
    );

    // Execute a + b
    always @(posedge clk) begin
        a <= 8'd2;
        b <= 8'd1;
    end

    assign led = ~sum[5:0];     // Will lit second bit (6'b0000 0010)

endmodule
