`default_nettype none

// Two-or-more logical-layer behavioural stack.
// One request may be accepted when busy=0.
// Read response is visible immediately after the accepting rising edge.
// Writes complete on the accepting clock edge.
module mera_stack_model #(
    parameter integer LAYERS  = 2,
    parameter integer ADDR_W  = 8,
    parameter integer DATA_W  = 32,
    parameter integer DEPTH   = 256,
    parameter integer LAYER_W = (LAYERS <= 1) ? 1 : $clog2(LAYERS)
) (
    input  logic                    clk,
    input  logic                    reset,
    input  logic                    req,
    input  logic                    we,
    input  logic [LAYER_W-1:0]      layer,
    input  logic [ADDR_W-1:0]      addr,
    input  logic [DATA_W-1:0]      wdata,
    output logic [DATA_W-1:0]      rdata,
    output logic                    rvalid,
    output logic                    busy
);

    logic [DATA_W-1:0] bank_rdata [0:LAYERS-1];
    logic [LAYERS-1:0] bank_rvalid;
    logic [LAYERS-1:0] bank_req;
    logic              layer_valid;

    assign layer_valid = (layer < LAYERS);

    genvar g;
    generate
        for (g = 0; g < LAYERS; g = g + 1) begin : GEN_BANKS
            assign bank_req[g] = req && !busy && layer_valid && (layer == g);

            mera_bank_model #(
                .ADDR_W(ADDR_W),
                .DATA_W(DATA_W),
                .DEPTH(DEPTH)
            ) u_bank (
                .clk(clk),
                .reset(reset),
                .req(bank_req[g]),
                .we(we),
                .addr(addr),
                .wdata(wdata),
                .rdata(bank_rdata[g]),
                .rvalid(bank_rvalid[g])
            );
        end
    endgenerate

    integer k;
    always_comb begin
        rdata = '0;
        rvalid = 1'b0;
        for (k = 0; k < LAYERS; k = k + 1) begin
            if (bank_rvalid[k]) begin
                rdata = bank_rdata[k];
                rvalid = 1'b1;
            end
        end
    end

    // Response status is derived from the selected bank's registered
    // read-valid. This makes rvalid high during the cycle immediately
    // following the accepting rising edge.
    assign busy = rvalid;

endmodule

`default_nettype wire
