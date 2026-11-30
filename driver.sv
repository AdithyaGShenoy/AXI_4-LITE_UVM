class axi_driver extends uvm_driver #(axi_seq_item);
    `uvm_component_utils(axi_driver)

    virtual axi4_slave_interface.DRV_MOD vif;

    uvm_seq_item_pull_port #(axi_seq_item) rd_seq_item_port;  

    function new(string name = "axi_driver", uvm_component parent = null);
        super.new(name, parent);
        rd_seq_item_port = new("rd_seq_item_port", this);
    endfunction

   function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual axi4_slave_interface.DRV_MOD)::get(this, "", "vif", vif))
        `uvm_fatal(get_type_name(), "vif not found")
endfunction

    task run_phase(uvm_phase phase);
        vif.drv_cb.AWVALID <= 0;
        vif.drv_cb.WVALID  <= 0;
        vif.drv_cb.ARVALID <= 0;
        vif.drv_cb.BREADY  <= 0;
        vif.drv_cb.RREADY  <= 0;

        wait (vif.ARESETn === 1'b0);
        wait (vif.ARESETn === 1'b1);
        @(vif.drv_cb);

        fork
            write_dispatch();
            read_dispatch();
        join_none
    endtask

    task write_dispatch();
        forever begin
            axi_seq_item req;
            seq_item_port.get_next_item(req);
            do_write(req);
            seq_item_port.item_done();
        end
    endtask

    task read_dispatch();
        forever begin
            axi_seq_item req;
            rd_seq_item_port.get_next_item(req);
            do_read(req);
            rd_seq_item_port.item_done();
        end
    endtask

    virtual task do_write(axi_seq_item req);
        fork
            begin
                vif.drv_cb.AWADDR  <= req.AWADDR;
                vif.drv_cb.AWPROT  <= req.AWPROT;
                repeat(req.adrch_wait_c) @(vif.drv_cb);
                vif.drv_cb.AWVALID <= 1'b1;
                do @(vif.drv_cb); while (!vif.drv_cb.AWREADY);
                vif.drv_cb.AWVALID <= 1'b0;
            end
            begin
                vif.drv_cb.WDATA  <= req.WDATA;
                vif.drv_cb.WSTRB  <= req.WSTRB;
              repeat(req.wrch_wait_c) @(vif.drv_cb);
                vif.drv_cb.WVALID <= 1'b1;
                do @(vif.drv_cb); while (!vif.drv_cb.WREADY);
                vif.drv_cb.WVALID <= 1'b0;
            end
        join

        do @(vif.drv_cb); while (!vif.drv_cb.BVALID);
        repeat (req.bready_wait_c) @(vif.drv_cb);
        vif.drv_cb.BREADY <= 1'b1;
        @(vif.drv_cb);
        vif.drv_cb.BREADY <= 1'b0;

    endtask

    virtual task do_read(axi_seq_item req);
        vif.drv_cb.ARADDR  <= req.ARADDR;
        vif.drv_cb.ARPROT  <= req.ARPROT;
        vif.drv_cb.ARVALID <= 1'b1;
        do @(vif.drv_cb); while (!vif.drv_cb.ARREADY);
        vif.drv_cb.ARVALID <= 1'b0;

        do @(vif.drv_cb); while (!vif.drv_cb.RVALID);
        repeat (req.rready_wait_c) @(vif.drv_cb);
        vif.drv_cb.RREADY <= 1'b1;
        @(vif.drv_cb);
        vif.drv_cb.RREADY <= 1'b0;
    endtask

endclass

class axi_error_driver extends axi_driver;
    `uvm_component_utils(axi_error_driver)

    localparam int TIMEOUT_CYCLES = 100;

    function new(string name = "axi_error_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    task do_write(axi_seq_item req);
        bit aw_ok = 1, w_ok = 1;
        int timeout;

        fork
            begin
                vif.drv_cb.AWADDR  <= req.AWADDR;
                vif.drv_cb.AWPROT  <= req.AWPROT;
                repeat (req.adrch_wait_c) @(vif.drv_cb);
                vif.drv_cb.AWVALID <= 1'b1;
                timeout = 0;
                while (!vif.drv_cb.AWREADY) begin
                    @(vif.drv_cb);
                    if (++timeout > TIMEOUT_CYCLES) begin
                        aw_ok = 0;
                        `uvm_error(get_type_name(), $sformatf("TIMEOUT waiting for AWREADY, addr=%0h", req.AWADDR))
                        break;
                    end
                end
                vif.drv_cb.AWVALID <= 1'b0;
            end
            begin
                vif.drv_cb.WDATA  <= req.WDATA;
                vif.drv_cb.WSTRB  <= req.WSTRB;
                repeat (req.wrch_wait_c) @(vif.drv_cb);
                vif.drv_cb.WVALID <= 1'b1;
                timeout = 0;
                while (!vif.drv_cb.WREADY) begin
                    @(vif.drv_cb);
                    if (++timeout > TIMEOUT_CYCLES) begin
                        w_ok = 0;
                        `uvm_error(get_type_name(), $sformatf("TIMEOUT waiting for WREADY, addr=%0h", req.AWADDR))
                        break;
                    end
                end
                vif.drv_cb.WVALID <= 1'b0;
            end
        join

        if (!aw_ok || !w_ok) return;

        timeout = 0;
        while (!vif.drv_cb.BVALID) begin
            @(vif.drv_cb);
            if (++timeout > TIMEOUT_CYCLES) begin
                `uvm_error(get_type_name(), $sformatf("TIMEOUT waiting for BVALID, addr=%0h", req.AWADDR))
                return;
            end
        end

        repeat (req.bready_wait_c) @(vif.drv_cb);
        vif.drv_cb.BREADY <= 1'b1;
        @(vif.drv_cb);
        vif.drv_cb.BREADY <= 1'b0;
    endtask

    task do_read(axi_seq_item req);
        int timeout;

        vif.drv_cb.ARADDR  <= req.ARADDR;
        vif.drv_cb.ARPROT  <= req.ARPROT;
        vif.drv_cb.ARVALID <= 1'b1;
        timeout = 0;
        while (!vif.drv_cb.ARREADY) begin
            @(vif.drv_cb);
            if (++timeout > TIMEOUT_CYCLES) begin
                `uvm_error(get_type_name(), $sformatf("TIMEOUT waiting for ARREADY, addr=%0h", req.ARADDR))
                vif.drv_cb.ARVALID <= 1'b0;
                return;
            end
        end
        vif.drv_cb.ARVALID <= 1'b0;

        timeout = 0;
        while (!vif.drv_cb.RVALID) begin
            @(vif.drv_cb);
            if (++timeout > TIMEOUT_CYCLES) begin
                `uvm_error(get_type_name(), $sformatf("TIMEOUT waiting for RVALID, addr=%0h", req.ARADDR))
                return;
            end
        end

        repeat (req.rready_wait_c) @(vif.drv_cb);
        vif.drv_cb.RREADY <= 1'b1;
        @(vif.drv_cb);
        vif.drv_cb.RREADY <= 1'b0;
    endtask

endclass
