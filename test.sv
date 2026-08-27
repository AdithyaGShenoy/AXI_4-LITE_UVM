class axi_test extends uvm_test;
    `uvm_component_utils(axi_test)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    axi_env env;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        seq wr_seq;
        seq rd_seq;
        phase.raise_objection(this);
        wr_seq = seq::type_id::create("wr_seq");
        rd_seq = seq::type_id::create("rd_seq");
        fork
            wr_seq.start(env.active_agent.wr_sqr);
            rd_seq.start(env.active_agent.rd_sqr);
        join
        phase.drop_objection(this);
    endtask
endclass