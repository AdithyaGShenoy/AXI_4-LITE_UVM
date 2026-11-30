class axi_ready_test extends uvm_test;
    `uvm_component_utils(axi_ready_test)

    axi_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        axi_bready_delay_seq       bready_seq;
        axi_rready_delay_seq       rready_seq;
        axi_bready_long_delay_seq  bready_long;
        axi_rready_long_delay_seq  rready_long;

        phase.raise_objection(this);

        bready_seq =
            axi_bready_delay_seq::type_id::create("bready_seq");
        bready_seq.start(env.active_agent.wr_sqr);

        rready_seq =
            axi_rready_delay_seq::type_id::create("rready_seq");
        rready_seq.start(env.active_agent.rd_sqr);

        bready_long =
            axi_bready_long_delay_seq::type_id::create("bready_long");
        bready_long.start(env.active_agent.wr_sqr);

        rready_long =
            axi_rready_long_delay_seq::type_id::create("rready_long");
        rready_long.start(env.active_agent.rd_sqr);

        phase.drop_objection(this);

    endtask

endclass