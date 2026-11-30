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

