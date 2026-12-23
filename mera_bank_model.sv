`default_nettype none

// Behavioural digital bank model.
// This module is for RTL verification only; it is not a physical RRAM macro.
module mera_bank_model #(
    parameter integer ADDR_W = 8,
    parameter integer DATA_W = 32,
    parameter integer DEPTH  = 256
) (
    input  logic                  clk,
    input  logic                  reset,
    input  logic                  req,
    input  logic                  we,
    input  logic [ADDR_W-1:0]     addr,
    input  logic [DATA_W-1:0]     wdata,
    output logic [DATA_W-1:0]     rdata,
    output logic                  rvalid
);

    logic [DATA_W-1:0] mem [0:DEPTH-1];

    always_ff @(posedge clk) begin
        if (reset) begin
            rdata  <= '0;
            rvalid <= 1'b0;
        end else begin
            rvalid <= 1'b0;

            if (req) begin
                if (we) begin
                    mem[addr] <= wdata;
                end else begin
                    rdata  <= mem[addr];
                    rvalid <= 1'b1;
                end
            end
        end
    end

endmodule

`default_nettype wire
