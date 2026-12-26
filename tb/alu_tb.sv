module alu_tb;
    logic [31:0] a, b, y;
    logic [3:0]  op;
    logic zero;
    int errors = 0;

    alu dut (.*);

    task automatic check(input logic [3:0] t_op,
                         input logic [31:0] t_a, t_b, expected);
        op = t_op; a = t_a; b = t_b;
        #1;
        if (y !== expected || zero !== (expected == 0)) begin
            errors++;
            $display("FAIL op=%b a=%h b=%h y=%h expected=%h",
                     op, a, b, y, expected);
        end
    endtask

    initial begin
        check(4'b0000, 5, 7, 12);                             // ADD
        check(4'b1000, 5, 5, 0);                              // SUB
        check(4'b0001, 1, 31, 32'h8000_0000);                 // SLL
        check(4'b0010, 32'hFFFF_FFFF, 1, 1);                  // SLT:  -1 < 1
        check(4'b0011, 32'hFFFF_FFFF, 1, 0);                  // SLTU: max > 1
        check(4'b0100, 32'hFF00, 32'h0FF0, 32'hF0F0);         // XOR
        check(4'b0101, 32'h8000_0000, 4, 32'h0800_0000);      // SRL
        check(4'b1101, 32'h8000_0000, 4, 32'hF800_0000);      // SRA
        check(4'b0110, 32'hF0, 32'h0F, 32'hFF);               // OR
        check(4'b0111, 32'hF0, 32'h3C, 32'h30);               // AND
        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("%0d TESTS FAILED", errors);
        $finish;
    end
endmodule