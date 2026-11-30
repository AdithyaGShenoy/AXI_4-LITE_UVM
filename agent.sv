class axi_agent extends uvm_agent;
    `uvm_component_utils(axi_agent)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    axi_driver     drv;
    axi_sequencer  wr_sqr;
    axi_sequencer  rd_sqr;
    axi_monitor_in in_mon;
    axi_mon_out    out_mon;

    function void build_phase(uvm_phase phase);
        bit use_error_driver;
        super.build_phase(phase);

        if (!uvm_config_db#(uvm_active_passive_enum)::get(this, "", "is_active", is_active))
            `uvm_fatal("AGENT", "failed to get is_active")

        if (is_active == UVM_ACTIVE) begin
            void'(uvm_config_db#(bit)::get(this, "", "use_error_driver", use_error_driver));
            if (use_error_driver)
                drv = axi_error_driver::type_id::create("drv", this);
            else
                drv = axi_driver::type_id::create("drv", this);

            wr_sqr = axi_sequencer::type_id::create("wr_sqr", this);
            rd_sqr = axi_sequencer::type_id::create("rd_sqr", this);
            in_mon = axi_monitor_in::type_id::create("in_mon", this);
        end
        else begin
            out_mon = axi_mon_out::type_id::create("out_mon", this);
        end
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if (is_active == UVM_ACTIVE) begin
            drv.seq_item_port.connect(wr_sqr.seq_item_export);
            drv.rd_seq_item_port.connect(rd_sqr.seq_item_export);
        end
    endfunction
endclass