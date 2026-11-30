class axi_data_test extends uvm_test;
    `uvm_component_utils(axi_data_test)

    axi_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        axi_wstrb_seq       wstrb_seq;
        axi_wstrb_zero_seq  wstrb_zero_seq;
        axi_overwrite_seq   overwrite_seq;

        phase.raise_objection(this);

        wstrb_seq = axi_wstrb_seq::type_id::create("wstrb_seq");
        `uvm_info("TEST", "Starting WSTRB sequence", UVM_LOW)
        wstrb_seq.start(env.active_agent.wr_sqr);

        wstrb_zero_seq =
            axi_wstrb_zero_seq::type_id::create("wstrb_zero_seq");

        `uvm_info("TEST", "Starting WSTRB zero sequence", UVM_LOW)
        wstrb_zero_seq.start(env.active_agent.wr_sqr);

        overwrite_seq =
            axi_overwrite_seq::type_id::create("overwrite_seq");

        `uvm_info("TEST", "Starting overwrite sequence", UVM_LOW)
        overwrite_seq.start(env.active_agent.wr_sqr);

        phase.drop_objection(this);

    endtask

endclass