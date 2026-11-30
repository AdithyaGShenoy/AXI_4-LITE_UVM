`include "defines.svh"

module axi_lite_assertions (
    input logic                       ACLK,
    input logic                       ARESETn,

    input logic [`ADDR_WIDTH-1:0]     AWADDR,
    input logic [2:0]                 AWPROT,
    input logic                       AWVALID,
    input logic                       AWREADY,

    input logic [`DATA_WIDTH-1:0]     WDATA,
    input logic [(`DATA_WIDTH/8)-1:0] WSTRB,
    input logic                       WVALID,
    input logic                       WREADY,

    input logic [1:0]                 BRESP,
    input logic                       BVALID,
    input logic                       BREADY,

    input logic [`ADDR_WIDTH-1:0]     ARADDR,
    input logic [2:0]                 ARPROT,
    input logic                       ARVALID,
    input logic                       ARREADY,

    input logic [`DATA_WIDTH-1:0]     RDATA,
    input logic [1:0]                 RRESP,
    input logic                       RVALID,
    input logic                       RREADY,

    // DUT internal signals (available via bind)
    input logic [2:0]                 wr_state,
    input logic                       rd_state
);

    localparam [2:0] W_IDLE = 3'd0;
    localparam [2:0] W_BOTH = 3'd1;
    localparam [2:0] W_ADDR = 3'd2;
    localparam [2:0] W_DATA = 3'd3;
    localparam [2:0] W_RESP = 3'd4;
    localparam       R_IDLE = 1'd0;
    localparam       R_DATA = 1'd1;

    property p_reset_valids_low;
        @(posedge ACLK) !ARESETn |-> (!AWVALID && !WVALID &&
                                      !ARVALID && !BVALID && !RVALID);
    endproperty
    a_reset_valids_low: assert property (p_reset_valids_low)
        else $error("[SVA] VALID signals not low during reset");

    property p_awvalid_stable;
        @(posedge ACLK) disable iff (!ARESETn)
        (AWVALID && !AWREADY) |=> AWVALID;
    endproperty
    a_awvalid_stable: assert property (p_awvalid_stable)
        else $error("[SVA] AWVALID deasserted before AWREADY");

    property p_wvalid_stable;
        @(posedge ACLK) disable iff (!ARESETn)
        (WVALID && !WREADY) |=> WVALID;
    endproperty
    a_wvalid_stable: assert property (p_wvalid_stable)
        else $error("[SVA] WVALID deasserted before WREADY");

    property p_arvalid_stable;
        @(posedge ACLK) disable iff (!ARESETn)
        (ARVALID && !ARREADY) |=> ARVALID;
    endproperty
    a_arvalid_stable: assert property (p_arvalid_stable)
        else $error("[SVA] ARVALID deasserted before ARREADY");

    property p_bvalid_stable;
        @(posedge ACLK) disable iff (!ARESETn)
        (BVALID && !BREADY) |=> BVALID;
    endproperty
    a_bvalid_stable: assert property (p_bvalid_stable)
        else $error("[SVA] BVALID deasserted before BREADY");

    property p_bresp_stable;
        @(posedge ACLK) disable iff (!ARESETn)
        (BVALID && !BREADY) |=> $stable(BRESP);
    endproperty
    a_bresp_stable: assert property (p_bresp_stable)
        else $error("[SVA] BRESP changed while BVALID && !BREADY");

    property p_rvalid_stable;
        @(posedge ACLK) disable iff (!ARESETn)
        (RVALID && !RREADY) |=> RVALID;
    endproperty
    a_rvalid_stable: assert property (p_rvalid_stable)
        else $error("[SVA] RVALID deasserted before RREADY");

    property p_rdata_stable;
        @(posedge ACLK) disable iff (!ARESETn)
        (RVALID && !RREADY) |=> ($stable(RDATA) && $stable(RRESP));
    endproperty
    a_rdata_stable: assert property (p_rdata_stable)
        else $error("[SVA] RDATA/RRESP changed while RVALID && !RREADY");

    property p_no_x_outputs;
        @(posedge ACLK) disable iff (!ARESETn)
        !$isunknown({AWREADY, WREADY, BVALID, BRESP,
                     ARREADY, RVALID, RRESP, RDATA});
    endproperty
    a_no_x_outputs: assert property (p_no_x_outputs)
        else $error("[SVA] X detected on an AXI output");

    property p_awready_state;
        @(posedge ACLK) disable iff (!ARESETn)
        AWREADY |-> (wr_state inside {W_IDLE, W_ADDR});
    endproperty
    a_awready_state: assert property (p_awready_state)
        else $error("[SVA] AWREADY high outside W_IDLE/W_ADDR");

    property p_wready_state;
        @(posedge ACLK) disable iff (!ARESETn)
        WREADY |-> (wr_state inside {W_IDLE, W_DATA});
    endproperty
    a_wready_state: assert property (p_wready_state)
        else $error("[SVA] WREADY high outside W_IDLE/W_DATA");

    property p_bvalid_state;
        @(posedge ACLK) disable iff (!ARESETn)
        BVALID |-> (wr_state == W_RESP);
    endproperty
    a_bvalid_state: assert property (p_bvalid_state)
        else $error("[SVA] BVALID high outside W_RESP");

    property p_rvalid_state;
        @(posedge ACLK) disable iff (!ARESETn)
        RVALID |-> (rd_state == R_DATA);
    endproperty
    a_rvalid_state: assert property (p_rvalid_state)
        else $error("[SVA] RVALID high outside R_DATA");

    property p_unaligned_wr_slverr;
        @(posedge ACLK) disable iff (!ARESETn)
        (BVALID && (AWADDR[1:0] != 2'b00)) |-> (BRESP == 2'b10);
    endproperty
    a_unaligned_wr_slverr: assert property (p_unaligned_wr_slverr)
        else $error("[SVA] unaligned write did not return SLVERR");

    property p_unaligned_rd_slverr;
        @(posedge ACLK) disable iff (!ARESETn)
        (RVALID && (ARADDR[1:0] != 2'b00)) |-> (RRESP == 2'b10);
    endproperty
    a_unaligned_rd_slverr: assert property (p_unaligned_rd_slverr)
        else $error("[SVA] unaligned read did not return SLVERR");

    c_wr_hs  : cover property (@(posedge ACLK) disable iff (!ARESETn)
                               (AWVALID && AWREADY));
    c_wr_done: cover property (@(posedge ACLK) disable iff (!ARESETn)
                               (BVALID && BREADY));
    c_rd_hs  : cover property (@(posedge ACLK) disable iff (!ARESETn)
                               (ARVALID && ARREADY));
    c_rd_done: cover property (@(posedge ACLK) disable iff (!ARESETn)
                               (RVALID && RREADY));

    initial $display("[SVA] axi_lite_assertions bound at t=%0t", $time);

endmodule