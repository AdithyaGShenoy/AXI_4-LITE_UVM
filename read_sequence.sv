class axi_read_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_read_seq)

    function new(string name = "axi_read_seq");
        super.new(name);
    endfunction

    task body();
        bit [`ADDR_WIDTH-1:0] addr;
        for (int i = 0; i < 10; i++) begin
            axi_seq_item req;
            addr = i * 4;

            req = axi_seq_item::type_id::create("req");
            start_item(req);
            if (!req.randomize() with {
                    //force_unaligned == 0;
                    ARADDR == addr;
                    ARPROT == 3'b000;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

class axi_wo_read_seq extends uvm_sequence #(axi_seq_item);
  `uvm_object_utils(axi_wo_read_seq)

  function new(string name = "axi_wo_read_seq");
    super.new(name);
  endfunction

  task body();
    bit [`ADDR_WIDTH-1:0] wo_addr[] = '{32'h34, 32'h38};
    foreach (wo_addr[i]) begin
      axi_seq_item req;
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      if (!req.randomize() with {
        ARADDR == wo_addr[i];
        ARPROT == 3'b000;
      })  `uvm_error(get_type_name(), "randomize failed")
      finish_item(req);
    end
  endtask
endclass

class axi_decerr_read_seq extends uvm_sequence #(axi_seq_item);
  `uvm_object_utils(axi_decerr_read_seq)

  function new(string name = "axi_decerr_read_seq");
    super.new(name);
  endfunction

  task body();
    bit [`ADDR_WIDTH-1:0] decerr_addr[] = '{32'h40, 32'h44};
    foreach (decerr_addr[i]) begin
      axi_seq_item req;
      req = axi_seq_item::type_id::create("req");
      start_item(req);
      if (!req.randomize() with {
        ARADDR == decerr_addr[i];
        ARPROT == 3'b000;
      })  `uvm_error(get_type_name(), "randomize failed")
      finish_item(req);
    end
  endtask
endclass

class axi_unaligned_read_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_unaligned_read_seq)

    function new(string name = "axi_unaligned_read_seq");
        super.new(name);
    endfunction

    task body();
        bit [`ADDR_WIDTH-1:0] bad_addrs[3] = '{6'h01, 6'h02, 6'h03};

        foreach (bad_addrs[i]) begin
            axi_seq_item req;
            req = axi_seq_item::type_id::create("req");
            start_item(req);
            if (!req.randomize() with {
                    ARADDR == bad_addrs[i];
                    ARPROT == 3'b000;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

class axi_rd_check_addr_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_rd_check_addr_seq)

    function new(string name = "axi_rd_check_addr_seq");
        super.new(name);
    endfunction

    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                ARADDR == 6'h08;
                ARPROT == 3'b000;
            })
            `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_rd_check_addr0_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_rd_check_addr0_seq)

    function new(string name = "axi_rd_check_addr0_seq");
        super.new(name);
    endfunction

    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                ARADDR == 6'h00;
                ARPROT == 3'b000;
            })
            `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_rready_delay_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_rready_delay_seq)
    function new(string name = "axi_rready_delay_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                ARADDR == 6'h18; 
                ARPROT == 3'b000;
                rready_wait_c == 4;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_rready_long_delay_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_rready_long_delay_seq)
    function new(string name="axi_rready_long_delay_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                ARADDR == 6'h1C;
                ARPROT == 3'b000;
                rready_wait_c == 10;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_rd_word15_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_rd_word15_seq)
    function new(string name="axi_rd_word15_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                ARADDR == 6'h3C;   
                ARPROT == 3'b000;
                rready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_wo_unaligned_read_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_wo_unaligned_read_seq)
    function new(string name="axi_wo_unaligned_read_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                ARADDR == 6'h35;   
                ARPROT == 3'b000;
                rready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_rd_toggle_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_rd_toggle_seq)
    function new(string name="axi_rd_toggle_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;

        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                ARADDR == 32'hFFFFFF80;
                ARPROT == 3'b111;
                rready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);

        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                ARADDR == 32'h00000000;
                ARPROT == 3'b000;
                rready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass