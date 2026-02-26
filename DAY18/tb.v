module tb;

    reg clk = 0;
    reg reset = 1;

    wire [7:0] R0, R1, R2, R3;

    risc_reg_cpu DUT (
        .clk(clk),
        .reset(reset),
        .R0(R0),
        .R1(R1),
        .R2(R2),
        .R3(R3)
    );

    always #5 clk = ~clk;

    initial begin
        #10 reset = 0;

        #100;

        $display("R0 = %d", R0);
        $display("R1 = %d", R1);
        $display("R2 = %d", R2);
        $display("R3 = %d", R3);

        $finish;
    end

endmodule