class axi_env extends uvm_env;
    `uvm_component_utils(axi_env)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    axi_agent       active_agent;
    axi_agent       passive_agent;
    axi_scoreboard  sco;
    axi_coverage cov;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        uvm_config_db#(uvm_active_passive_enum)::set(this, "active_agent",  "is_active", UVM_ACTIVE);
        uvm_config_db#(uvm_active_passive_enum)::set(this, "passive_agent", "is_active", UVM_PASSIVE);

        active_agent  = axi_agent::type_id::create("active_agent", this);
        passive_agent = axi_agent::type_id::create("passive_agent", this);
        sco = axi_scoreboard::type_id::create("sco", this);
        cov = axi_coverage::type_id::create("cov", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        active_agent.in_mon.in_ap_wr.connect(sco.in_wr_imp);
        active_agent.in_mon.in_ap_rd.connect(sco.in_rd_imp);
        passive_agent.out_mon.out_ap_wr.connect(sco.out_wr_imp);
        passive_agent.out_mon.out_ap_rd.connect(sco.out_rd_imp); 
        active_agent.in_mon.in_ap_wr.connect(cov.analysis_export);
        active_agent.in_mon.in_ap_rd.connect(cov.rd_imp);
    endfunction
endclass