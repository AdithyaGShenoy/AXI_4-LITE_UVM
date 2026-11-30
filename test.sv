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
        axi_write_seq wr_seq;
        axi_read_seq rd_seq;
        axi_ro_write_seq wr_seq_ro;
        axi_wo_read_seq rd_seq_wo;
        axi_decerr_read_seq rd_decerr;
        axi_decerr_write_seq wr_decerr;
        axi_wstrb_seq wstrb_seq;
        axi_unaligned_write_seq unalign_wr;
        axi_unaligned_read_seq unalign_rd;
        axi_reserved_word_seq reserved_seq;
        axi_wr_then_rd_same_addr_seq wr_check;
        axi_rd_check_addr_seq rd_check;
        axi_unalign_corrupt_check_seq corrupt_seq;
        axi_rd_check_addr0_seq corrupt_check_rd;
        axi_overwrite_seq overwrite_seq;
        axi_boundary_seq boundary_seq;
        axi_wstrb_zero_seq wstrb_zero_seq;
        axi_addr_first_seq   addr_first_seq;
        axi_data_first_seq   data_first_seq;
        axi_bready_delay_seq bready_seq;
        axi_rready_delay_seq rready_seq;
        axi_prot_variation_seq prot_seq;
        axi_ro_unaligned_write_seq  ro_unal_wr;
        axi_wo_unaligned_read_seq   wo_unal_rd;
        axi_rd_word15_seq           rd_w15;
        axi_bready_long_delay_seq   bready_long;
        axi_rready_long_delay_seq   rready_long;
        axi_wr_toggle_seq wr_toggle_seq;
        axi_rd_toggle_seq rd_toggle_seq;
        axi_idle_seq                idle_seq;
      	phase.raise_objection(this);
      
        wr_seq = axi_write_seq::type_id::create("wr_seq");
        rd_seq = axi_read_seq::type_id::create("rd_seq");
      $display("wr_seq starting");
        wr_seq.start(env.active_agent.wr_sqr);
      $display("rd_seq starting");
        rd_seq.start(env.active_agent.rd_sqr);
      	
      wr_seq_ro = axi_ro_write_seq::type_id::create("wr_seq_ro");
      $display("wr_seq_ro starting");
      	wr_seq_ro.start(env.active_agent.wr_sqr);
      
      	rd_seq_wo = axi_wo_read_seq::type_id::create("rd_seq_wo");
      $display("rd_seq_wo starting");
      rd_seq_wo.start(env.active_agent.rd_sqr);
      
      rd_decerr = axi_decerr_read_seq::type_id::create("rd_decerr");
      $display("rd_decerr starting");
      rd_decerr.start(env.active_agent.rd_sqr);
      
      wr_decerr = axi_decerr_write_seq::type_id::create("wr_decerr");
      $display("wr_decerr starting");
      wr_decerr.start(env.active_agent.wr_sqr);
      
      wstrb_seq = axi_wstrb_seq::type_id::create("wstrb_seq");
      $display("wstrb_seq starting");
      wstrb_seq.start(env.active_agent.wr_sqr);

      unalign_wr = axi_unaligned_write_seq::type_id::create("unalign_wr");
      $display("unalign_wr starting");
      unalign_wr.start(env.active_agent.wr_sqr);

      unalign_rd = axi_unaligned_read_seq::type_id::create("unalign_rd");
      $display("unalign_rd starting");
      unalign_rd.start(env.active_agent.rd_sqr);

      reserved_seq = axi_reserved_word_seq::type_id::create("reserved_seq");
      $display("reserved_seq starting");
      reserved_seq.start(env.active_agent.wr_sqr);

      wr_check = axi_wr_then_rd_same_addr_seq::type_id::create("wr_check");
      $display("wr_check starting");
      wr_check.start(env.active_agent.wr_sqr);  

      rd_check = axi_rd_check_addr_seq::type_id::create("rd_check");
      $display("rd_check starting");
      rd_check.start(env.active_agent.rd_sqr);
      
      corrupt_seq = axi_unalign_corrupt_check_seq::type_id::create("corrupt_seq");
	  $display("corrupt_seq starting");
	  corrupt_seq.start(env.active_agent.wr_sqr);

    corrupt_check_rd = axi_rd_check_addr0_seq::type_id::create("corrupt_check_rd");
    $display("corrupt_check_rd starting");
    corrupt_check_rd.start(env.active_agent.rd_sqr);

    overwrite_seq = axi_overwrite_seq::type_id::create("overwrite_seq");
    $display("overwrite_seq starting");
    overwrite_seq.start(env.active_agent.wr_sqr);

    boundary_seq = axi_boundary_seq::type_id::create("boundary_seq");
    $display("boundary_seq starting");
    boundary_seq.start(env.active_agent.wr_sqr);

    wstrb_zero_seq = axi_wstrb_zero_seq::type_id::create("wstrb_zero_seq");
    $display("wstrb_zero_seq starting");
    wstrb_zero_seq.start(env.active_agent.wr_sqr);

    addr_first_seq = axi_addr_first_seq::type_id::create("addr_first_seq");
    $display("addr_first_seq starting");
    addr_first_seq.start(env.active_agent.wr_sqr);

    data_first_seq = axi_data_first_seq::type_id::create("data_first_seq");
    $display("data_first_seq starting");
    data_first_seq.start(env.active_agent.wr_sqr);

    bready_seq = axi_bready_delay_seq::type_id::create("bready_seq");
    $display("bready_seq starting");
    bready_seq.start(env.active_agent.wr_sqr);

    rready_seq = axi_rready_delay_seq::type_id::create("rready_seq");
    $display("rready_seq starting");
    rready_seq.start(env.active_agent.rd_sqr);

    prot_seq = axi_prot_variation_seq::type_id::create("prot_seq");
    $display("prot_seq starting");
    prot_seq.start(env.active_agent.wr_sqr);

    ro_unal_wr = axi_ro_unaligned_write_seq::type_id::create("ro_unal_wr");
    $display("ro_unal_wr starting");
    ro_unal_wr.start(env.active_agent.wr_sqr);

    wo_unal_rd = axi_wo_unaligned_read_seq::type_id::create("wo_unal_rd");
    $display("wo_unal_rd starting");
    wo_unal_rd.start(env.active_agent.rd_sqr);

    rd_w15 = axi_rd_word15_seq::type_id::create("rd_w15");
    $display("rd_w15 starting");
    rd_w15.start(env.active_agent.rd_sqr);

    bready_long = axi_bready_long_delay_seq::type_id::create("bready_long");
    $display("bready_long starting");
    bready_long.start(env.active_agent.wr_sqr);

    rready_long = axi_rready_long_delay_seq::type_id::create("rready_long");
    $display("rready_long starting");
    rready_long.start(env.active_agent.rd_sqr);

    wr_toggle_seq = axi_wr_toggle_seq::type_id::create("wr_toggle_seq");
    $display("wr_toggle_seq starting");
    wr_toggle_seq.start(env.active_agent.wr_sqr);

    rd_toggle_seq = axi_rd_toggle_seq::type_id::create("rd_toggle_seq");
    $display("rd_toggle_seq starting");
    rd_toggle_seq.start(env.active_agent.rd_sqr);

    idle_seq = axi_idle_seq::type_id::create("idle_seq");
    $display("idle_seq starting");
    idle_seq.start(env.active_agent.wr_sqr);
    
      phase.drop_objection(this);
    endtask
endclass

// error_test.sv
class axi_error_test extends uvm_test;
    `uvm_component_utils(axi_error_test)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    axi_env env;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        uvm_config_db#(bit)::set(this, "env.active_agent", "use_error_driver", 1);
        env = axi_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        axi_write_seq wr_seq;
        axi_read_seq  rd_seq;

        phase.raise_objection(this);

        wr_seq = axi_write_seq::type_id::create("wr_seq");
        $display("wr_seq starting (error_driver)");
        wr_seq.start(env.active_agent.wr_sqr);

        rd_seq = axi_read_seq::type_id::create("rd_seq");
        $display("rd_seq starting (error_driver)");
        rd_seq.start(env.active_agent.rd_sqr);

        phase.drop_objection(this);
    endtask

endclass