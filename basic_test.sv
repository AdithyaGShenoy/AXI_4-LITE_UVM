class axi_basic_test extends uvm_test;
    `uvm_component_utils(axi_basic_test)

    axi_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        axi_write_seq wr_seq;
        axi_read_seq  rd_seq;

        phase.raise_objection(this);

        wr_seq = axi_write_seq::type_id::create("wr_seq");
        `uvm_info("TEST", "Starting AXI write sequence", UVM_LOW)
        wr_seq.start(env.active_agent.wr_sqr);

        rd_seq = axi_read_seq::type_id::create("rd_seq");
        `uvm_info("TEST", "Starting AXI read sequence", UVM_LOW)
        rd_seq.start(env.active_agent.rd_sqr);

        phase.drop_objection(this);

    endtask

endclass