`include "defines.svh"

interface axi4_slave_interface (
    input logic ACLK,
    input logic ARESETn 
);
    logic [`ADDR_WIDTH-1:0]      AWADDR;
    logic [2:0]                  AWPROT;
    logic                        AWVALID, AWREADY;

    logic [`DATA_WIDTH-1:0]      WDATA;
    logic [(`DATA_WIDTH/8)-1:0]  WSTRB;
    logic                        WVALID, WREADY;

    logic [1:0]                  BRESP;
    logic                        BVALID, BREADY;

    logic [`ADDR_WIDTH-1:0]      ARADDR;
    logic [2:0]                  ARPROT;
    logic                        ARVALID, ARREADY;

    logic [`DATA_WIDTH-1:0]      RDATA;
    logic [1:0]                  RRESP;
    logic                        RVALID, RREADY;

    clocking drv_cb @(posedge ACLK);
        default input #1step output #1;
        input  ARESETn;
        output AWADDR, AWPROT, AWVALID;
        input  AWREADY;
        output WDATA, WSTRB, WVALID;
        input  WREADY;
        input  BRESP, BVALID;
        output BREADY;
        output ARADDR, ARPROT, ARVALID;
        input  ARREADY;
        input  RDATA, RRESP, RVALID;
        output RREADY;
    endclocking

    clocking mon_cb @(posedge ACLK);
        default input #1step output #1;
        input ARESETn;
        input AWADDR, AWPROT, AWVALID, AWREADY;
        input WDATA, WSTRB, WVALID, WREADY;
        input BRESP, BVALID, BREADY;
        input ARADDR, ARPROT, ARVALID, ARREADY;
        input RDATA, RRESP, RVALID, RREADY;
    endclocking

    modport DRV_MOD (input ACLK, ARESETn, clocking drv_cb);
    modport MON_MOD (input ACLK, ARESETn, clocking mon_cb);

endinterface