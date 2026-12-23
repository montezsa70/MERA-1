`timescale 1ns/1ps
`default_nettype none

module mera_stack_tb;

    localparam integer LAYERS = 2;
    localparam integer ADDR_W = 8;
    localparam integer DATA_W = 32;
    localparam integer DEPTH  = 256;
    localparam integer LAYER_W = 1;

    logic clk = 1'b0;
    logic reset = 1'b1;
    logic req = 1'b0;
    logic we = 1'b0;
    logic [LAYER_W-1:0] layer = '0;
    logic [ADDR_W-1:0] addr = '0;
    logic [DATA_W-1:0] wdata = '0;
    logic [DATA_W-1:0] rdata;
    logic rvalid;
    logic busy;

    always #5 clk = ~clk;

    mera_stack_model #(
        .LAYERS(LAYERS),
        .ADDR_W(ADDR_W),
        .DATA_W(DATA_W),
        .DEPTH(DEPTH),
        .LAYER_W(LAYER_W)
    ) dut (
        .clk(clk),
        .reset(reset),
        .req(req),
        .we(we),
        .layer(layer),
        .addr(addr),
        .wdata(wdata),
        .rdata(rdata),
        .rvalid(rvalid),
        .busy(busy)
    );

    task automatic tick;
        begin
            @(posedge clk);
            #1;
        end
    endtask

    task automatic write_word(
        input logic [LAYER_W-1:0] l,
        input logic [ADDR_W-1:0] a,
        input logic [DATA_W-1:0] d
    );
        begin
            @(negedge clk);
            layer = l;
            addr  = a;
            wdata = d;
            we    = 1'b1;
            req   = 1'b1;
            tick();
            @(negedge clk);
            req = 1'b0;
            we  = 1'b0;
        end
    endtask

    task automatic read_check(
        input logic [LAYER_W-1:0] l,
        input logic [ADDR_W-1:0] a,
        input logic [DATA_W-1:0] expected
    );
        begin
            @(negedge clk);
            layer = l;
            addr  = a;
            we    = 1'b0;
            req   = 1'b1;
            tick();
            if (rvalid !== 1'b1) begin
                $display("FAIL: missing rvalid layer=%0d addr=%0d", l, a);
                $fatal(1);
            end
            if (rdata !== expected) begin
                $display("FAIL: data mismatch layer=%0d addr=%0d got=%h expected=%h",
                         l, a, rdata, expected);
                $fatal(1);
            end
            @(negedge clk);
            req = 1'b0;
            tick();
            if (rvalid !== 1'b0) begin
                $display("FAIL: rvalid did not deassert");
                $fatal(1);
            end
        end
    endtask

    initial begin
        // Synchronous reset
        tick();
        @(negedge clk);
        reset = 1'b0;

        // Write same address in different layers with different data.
        write_word(1'b0, 8'h2A, 32'h1234_ABCD);
        write_word(1'b1, 8'h2A, 32'hDEAD_BEEF);

        // Read back and prove layer isolation.
        read_check(1'b0, 8'h2A, 32'h1234_ABCD);
        read_check(1'b1, 8'h2A, 32'hDEAD_BEEF);

        // Address isolation.
        write_word(1'b0, 8'h2B, 32'h0BAD_F00D);
        read_check(1'b0, 8'h2B, 32'h0BAD_F00D);
        read_check(1'b0, 8'h2A, 32'h1234_ABCD);

        $display("PASS: MERA stack tests completed");
        $finish;
    end

    initial begin
        #10000;
        $display("FAIL: testbench timeout");
        $fatal(1);
    end

endmodule

`default_nettype wire
