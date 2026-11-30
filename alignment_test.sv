class axi_alignment_test extends uvm_test;
    `uvm_component_utils(axi_alignment_test)

    axi_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        axi_unaligned_write_seq      unalign_wr;
        axi_unaligned_read_seq       unalign_rd;
        axi_ro_unaligned_write_seq   ro_unal_wr;
        axi_wo_unaligned_read_seq    wo_unal_rd;

        phase.raise_objection(this);

        unalign_wr =
            axi_unaligned_write_seq::type_id::create("unalign_wr");

        unalign_wr.start(env.active_agent.wr_sqr);

        unalign_rd =
            axi_unaligned_read_seq::type_id::create("unalign_rd");

        unalign_rd.start(env.active_agent.rd_sqr);

        ro_unal_wr =
            axi_ro_unaligned_write_seq::type_id::create("ro_unal_wr");

        ro_unal_wr.start(env.active_agent.wr_sqr);

        wo_unal_rd =
            axi_wo_unaligned_read_seq::type_id::create("wo_unal_rd");

        wo_unal_rd.start(env.active_agent.rd_sqr);

        phase.drop_objection(this);

    endtask

endclass