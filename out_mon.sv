// out_mon.sv
class axi_mon_out extends uvm_monitor;
    `uvm_component_utils(axi_mon_out)

    virtual axi4_slave_interface.MON_MOD vif;
    uvm_analysis_port #(axi_seq_item) out_ap_rd;   
    uvm_analysis_port #(axi_seq_item) out_ap_wr;   

    function new(string name = "axi_mon_out", uvm_component parent = null);
        super.new(name, parent);
        out_ap_rd = new("out_ap_rd", this);
        out_ap_wr = new("out_ap_wr", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual axi4_slave_interface.MON_MOD)::get(this, "", "vif", vif))
            `uvm_fatal(get_type_name(), "vif not found")
    endfunction

    task run_phase(uvm_phase phase);
        fork
            monitor_read();
            monitor_resp();
        join_none
    endtask

    task monitor_read();
        forever begin
            axi_seq_item item;
            item = axi_seq_item::type_id::create("rd_item");

            @(vif.mon_cb iff (vif.mon_cb.RVALID && vif.mon_cb.RREADY));
            item.rdata = vif.mon_cb.RDATA;
            item.rresp = axi_seq_item::resp_e'(vif.mon_cb.RRESP);
            out_ap_rd.write(item);
        end
    endtask

    task monitor_resp();
        forever begin
            axi_seq_item item;
            item = axi_seq_item::type_id::create("resp_item");

            @(vif.mon_cb iff (vif.mon_cb.BVALID && vif.mon_cb.BREADY));
            item.bresp = axi_seq_item::resp_e'(vif.mon_cb.BRESP);
            out_ap_wr.write(item);
        end
    endtask

endclass