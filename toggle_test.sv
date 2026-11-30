class axi_toggle_test extends uvm_test;
    `uvm_component_utils(axi_toggle_test)

    axi_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        axi_wr_toggle_seq wr_toggle_seq;
        axi_rd_toggle_seq rd_toggle_seq;

        phase.raise_objection(this);

        wr_toggle_seq =
            axi_wr_toggle_seq::type_id::create("wr_toggle_seq");

        wr_toggle_seq.start(env.active_agent.wr_sqr);

        rd_toggle_seq =
            axi_rd_toggle_seq::type_id::create("rd_toggle_seq");

        rd_toggle_seq.start(env.active_agent.rd_sqr);

        phase.drop_objection(this);

    endtask

endclass