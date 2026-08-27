class axi_driver extends uvm_driver #(axi_seq_item);
    `uvm_component_utils(axi_driver)

    virtual axi4_slave_interface.DRV_MOD vif;
    axi_seq_item rsp;

    function new(string name = "axi_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual axi4_slave_interface.DRV_MOD)::get(this, "", "vif", vif))
            `uvm_fatal(get_type_name(), "vif not found")
    endfunction

    task run_phase(uvm_phase phase);
      forever begin
        seq_item_port.get_next_item(req);
        drive();
        collect();
        seq_item_port.item_done(rsp);
      end
    endtask

    task drive();
    fork
      begin
      fork
        begin
          @(vif.drv_cb);
          vif.drv_cb.AWADDR <= req.AWADDR;
          vif.drv_cb.AWPROT <= req.AWPROT;
          vif.drv_cb.AWVALID <= req.AWVALID;
          if(req.AWVALID) @(vif.drv_cb iff vif.drv_cb.AWREADY);
        end
        begin
          @(vif.drv_cb);
          vif.drv_cb.WDATA <= req.WDATA;
          vif.drv_cb.WSTRB <= req.WSTRB;
          vif.drv_cb.WVALID <= req.WVALID;
          if(req.WVALID) @(vif.drv_cb iff vif.drv_cb.WREADY);
        end
          
        
      join
      @(vif.drv_cb iff vif.drv_cb.BVALID) vif.drv_cb.BREADY <= req.BREADY;
      end

      begin
          @(vif.drv_cb);
          vif.drv_cb.ARADDR <= req.ARADDR;
          vif.drv_cb.ARPROT <= req.ARPROT;
          vif.drv_cb.ARVALID <= req.ARVALID;
          if(req.ARVALID) @(vif.drv_cb iff vif.drv_cb.ARREADY);
          @(vif.drv_cb iff vif.drv_cb.RVALID)  vif.drv_cb.RREADY <= req.RREADY;
      end
    join_any
    endtask

    task collect ();
      $cast(rsp,req.clone());
      rsp.AWREADY = vif.drv_cb.AWREADY;
      rsp.WREADY = vif.drv_cb.WREADY;
      rsp.BVALID = vif.drv_cb.BVALID;
      rsp.BRESP = vif.drv_cb.BRESP;
      rsp.ARREADY = vif.drv_cb.ARREADY;
      rsp.RVALID = vif.drv_cb.RVALID;
    endtask
endclass