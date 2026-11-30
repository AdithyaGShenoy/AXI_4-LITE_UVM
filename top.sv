`timescale 1ns/1ps

`include "interface.sv"
`include "package.sv"
`include "axi_lite_assertions.sv"

module top;
    import uvm_pkg::*;
    import tb_pkg::*;
    logic ACLK;
    logic ARESETn;
    initial begin
        ACLK = 0;
        forever #5 ACLK = ~ACLK;
    end
    initial begin
        ARESETn = 0;
        #20;
        ARESETn = 1;
    end
    axi4_slave_interface intf (
        .ACLK    (ACLK),
        .ARESETn (ARESETn)
    );
  
    axi4_lite_slave dut (
        .ACLK     (ACLK),
        .ARESETn  (ARESETn),
        .AWADDR   (intf.AWADDR),
        .AWPROT   (intf.AWPROT),
        .AWVALID  (intf.AWVALID),
        .AWREADY  (intf.AWREADY),
        .WDATA    (intf.WDATA),
        .WSTRB    (intf.WSTRB),
        .WVALID   (intf.WVALID),
        .WREADY   (intf.WREADY),
        .BRESP    (intf.BRESP),
        .BVALID   (intf.BVALID),
        .BREADY   (intf.BREADY),
        .ARADDR   (intf.ARADDR),
        .ARPROT   (intf.ARPROT),
        .ARVALID  (intf.ARVALID),
        .ARREADY  (intf.ARREADY),
        .RDATA    (intf.RDATA),
        .RRESP    (intf.RRESP),
        .RVALID   (intf.RVALID),
        .RREADY   (intf.RREADY)
    );

    
  
    initial begin
    uvm_config_db#(virtual axi4_slave_interface.DRV_MOD)::set(null, "*", "vif", intf);
    uvm_config_db#(virtual axi4_slave_interface.MON_MOD)::set(null, "*", "vif", intf);
    run_test("axi_test");
end

    initial begin
        $dumpfile("axi4_lite.vcd");
        $dumpvars(0, top);
    end


    initial begin
        #10000;
        $display("Simulation timed out");
        $finish;
    end

endmodule

bind axi4_lite_slave axi_lite_assertions #(
        .DATA_WIDTH(32),
        .ADDR_WIDTH(32),
        .MEM_DEPTH (16)
    ) u_axi_assert (
        .ACLK    (ACLK),
        .ARESETn (ARESETn),
        .AWADDR  (AWADDR),
        .AWPROT  (AWPROT),
        .AWVALID (AWVALID),
        .AWREADY (AWREADY),
        .WDATA   (WDATA),
        .WSTRB   (WSTRB),
        .WVALID  (WVALID),
        .WREADY  (WREADY),
        .BRESP   (BRESP),
        .BVALID  (BVALID),
        .BREADY  (BREADY),
        .ARADDR  (ARADDR),
        .ARPROT  (ARPROT),
        .ARVALID (ARVALID),
        .ARREADY (ARREADY),
        .RDATA   (RDATA),
        .RRESP   (RRESP),
        .RVALID  (RVALID),
        .RREADY  (RREADY),
        .wr_state(wr_state),
        .rd_state(rd_state)
    );