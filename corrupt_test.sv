class axi_corruption_test extends uvm_test;
    `uvm_component_utils(axi_corruption_test)

    axi_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        axi_unalign_corrupt_check_seq corrupt_seq;
        axi_rd_check_addr0_seq        corrupt_check_rd;

        phase.raise_objection(this);

        corrupt_seq =
            axi_unalign_corrupt_check_seq::type_id::create("corrupt_seq");

        corrupt_seq.start(env.active_agent.wr_sqr);

        corrupt_check_rd =
            axi_rd_check_addr0_seq::type_id::create("corrupt_check_rd");

        corrupt_check_rd.start(env.active_agent.rd_sqr);

        phase.drop_objection(this);

    endtask

endclass