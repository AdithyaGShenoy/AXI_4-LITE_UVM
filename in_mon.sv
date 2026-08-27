class axi_monitor_in extends uvm_monitor;
    `uvm_component_utils(axi_monitor_in)

    virtual axi4_slave_interface.MON_MOD vif;
    uvm_analysis_port #(axi_seq_item) in_ap_wr;   
    uvm_analysis_port #(axi_seq_item) in_ap_rd;   

    function new(string name = "axi_monitor_in", uvm_component parent = null);
        super.new(name, parent);
        in_ap_wr = new("in_ap_wr", this);
        in_ap_rd = new("in_ap_rd", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual axi4_slave_interface.MON_MOD)::get(this, "", "vif", vif))
            `uvm_fatal(get_type_name(), "vif not found")
    endfunction

    task run_phase(uvm_phase phase);
        fork
            monitor_write();
            monitor_read();
        join_none
    endtask

    task monitor_write();
        forever begin
            axi_seq_item item;
            item = axi_seq_item::type_id::create("w_item");

            fork
                begin
                    @(vif.mon_cb iff (vif.mon_cb.AWVALID && vif.mon_cb.AWREADY));
                    item.awaddr = vif.mon_cb.AWADDR;
                    item.awprot = vif.mon_cb.AWPROT;
                end
                begin
                    @(vif.mon_cb iff (vif.mon_cb.WVALID && vif.mon_cb.WREADY));
                    item.wdata = vif.mon_cb.WDATA;
                    item.wstrb = vif.mon_cb.WSTRB;
                end
            join
            in_ap_wr.write(item);
        end
    endtask

    task monitor_read();
        forever begin
            axi_seq_item item;
            item = axi_seq_item::type_id::create("r_item");

            @(vif.mon_cb iff (vif.mon_cb.ARVALID && vif.mon_cb.ARREADY));
            item.araddr = vif.mon_cb.ARADDR;
            item.arprot = vif.mon_cb.ARPROT;

            in_ap_rd.write(item);
        end
    endtask

endclass