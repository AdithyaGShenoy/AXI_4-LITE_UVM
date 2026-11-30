class axi_protocol_test extends uvm_test;
    `uvm_component_utils(axi_protocol_test)

    axi_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        axi_addr_first_seq   addr_first_seq;
        axi_data_first_seq   data_first_seq;
        axi_prot_variation_seq prot_seq;

        phase.raise_objection(this);

        addr_first_seq =
            axi_addr_first_seq::type_id::create("addr_first_seq");

        addr_first_seq.start(env.active_agent.wr_sqr);

        data_first_seq =
            axi_data_first_seq::type_id::create("data_first_seq");

        data_first_seq.start(env.active_agent.wr_sqr);

        prot_seq =
            axi_prot_variation_seq::type_id::create("prot_seq");

        prot_seq.start(env.active_agent.wr_sqr);

        phase.drop_objection(this);

    endtask

endclass