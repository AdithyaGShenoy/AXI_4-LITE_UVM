class axi_access_test extends uvm_test;
    `uvm_component_utils(axi_access_test)

    axi_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        axi_ro_write_seq      ro_wr;
        axi_wo_read_seq       wo_rd;
        axi_decerr_read_seq   decerr_rd;
        axi_decerr_write_seq  decerr_wr;

        phase.raise_objection(this);

        ro_wr = axi_ro_write_seq::type_id::create("ro_wr");
        `uvm_info("TEST", "Starting RO write sequence", UVM_LOW)
        ro_wr.start(env.active_agent.wr_sqr);

        wo_rd = axi_wo_read_seq::type_id::create("wo_rd");
        `uvm_info("TEST", "Starting WO read sequence", UVM_LOW)
        wo_rd.start(env.active_agent.rd_sqr);

        decerr_rd = axi_decerr_read_seq::type_id::create("decerr_rd");
        `uvm_info("TEST", "Starting DECERR read sequence", UVM_LOW)
        decerr_rd.start(env.active_agent.rd_sqr);

        decerr_wr = axi_decerr_write_seq::type_id::create("decerr_wr");
        `uvm_info("TEST", "Starting DECERR write sequence", UVM_LOW)
        decerr_wr.start(env.active_agent.wr_sqr);

        phase.drop_objection(this);

    endtask

endclass