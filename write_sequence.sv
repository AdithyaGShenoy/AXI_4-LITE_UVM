class axi_write_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_write_seq)

    function new(string name = "axi_write_seq");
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
                    AWADDR == addr;
                    WSTRB  == 4'b1111;
                    AWPROT == 3'b000;
                    adrch_wait_c == 3;
                    wrch_wait_c == 2;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

class axi_ro_write_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_ro_write_seq)

    function new(string name = "axi_ro_write_seq");
        super.new(name);
    endfunction

    task body();
        bit [`ADDR_WIDTH-1:0] ro_addrs[3] = '{6'h28, 6'h2C, 6'h30};

        foreach (ro_addrs[i]) begin
            axi_seq_item req;
            req = axi_seq_item::type_id::create("req");
            start_item(req);
            if (!req.randomize() with {
                    AWADDR == ro_addrs[i];
                    WSTRB  == 4'b1111;
                    AWPROT == 3'b000;
                    adrch_wait_c == 1;
                    wrch_wait_c == 0;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

// class axi_sim_wc_ac extends uvm_sequence #(axi_seq_item);
//   `uvm_object_utils(axi_sim_wc_ac)

//     function new(string name = "axi_sim_wc_ac");
//         super.new(name);
//     endfunction

//     task body();
//             axi_seq_item req;
//             req = axi_seq_item::type_id::create("req");
//             start_item(req);
//             if (!req.randomize() with {
//                     AWADDR == ro_addrs[i];
//                     WSTRB  == 4'b1111;
//                     AWPROT == 3'b000;
//                     adrch_wait_c == 0;
//                     wrch_wait_c == 0;
//                 })
//                 `uvm_error(get_type_name(), "randomize failed")
//             finish_item(req);
//         end
//     endtask
// endclass

class axi_decerr_write_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_decerr_write_seq)

    function new(string name = "axi_decerr_write_seq");
        super.new(name);
    endfunction

    task body();
        bit [`ADDR_WIDTH-1:0] addr[] = '{32'h40, 32'h44};

        foreach (addr[i]) begin
            axi_seq_item req;
            req = axi_seq_item::type_id::create("req");
            start_item(req);
            if (!req.randomize() with {
                    AWADDR == addr[i];
                    WSTRB  == 4'b1111;
                    AWPROT == 3'b000;
                    adrch_wait_c == 3;
                    wrch_wait_c == 2;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

class axi_wstrb_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_wstrb_seq)

    function new(string name = "axi_wstrb_seq");
        super.new(name);
    endfunction

    task body();
        bit [3:0] patterns[4] = '{4'b0001, 4'b0010, 4'b1100, 4'b1010};

        foreach (patterns[i]) begin
            axi_seq_item req;
            req = axi_seq_item::type_id::create("req");
            start_item(req);
            if (!req.randomize() with {
                    AWADDR == 6'h00;     
                    WSTRB  == patterns[i];
                    AWPROT == 3'b000;
                    adrch_wait_c == 1;
                    wrch_wait_c == 0;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

class axi_unaligned_write_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_unaligned_write_seq)

    function new(string name = "axi_unaligned_write_seq");
        super.new(name);
    endfunction

    task body();
        bit [`ADDR_WIDTH-1:0] bad_addrs[3] = '{6'h01, 6'h02, 6'h03}; 
        foreach (bad_addrs[i]) begin
            axi_seq_item req;
            req = axi_seq_item::type_id::create("req");
            start_item(req);
            if (!req.randomize() with {
                    AWADDR == bad_addrs[i];
                    WSTRB  == 4'b1111;
                    AWPROT == 3'b000;
                    adrch_wait_c == 1;
                    wrch_wait_c == 0;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

class axi_reserved_word_seq extends uvm_sequence #(axi_seq_item);
    
    `uvm_object_utils(axi_reserved_word_seq)

    function new(string name = "axi_reserved_word_seq");
        super.new(name);
    endfunction

    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h3C;
                WSTRB  == 4'b1111;
                AWPROT == 3'b000;
                adrch_wait_c == 1;
                wrch_wait_c == 0;
            })
            `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_wr_then_rd_same_addr_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_wr_then_rd_same_addr_seq)

    function new(string name = "axi_wr_then_rd_same_addr_seq");
        super.new(name);
    endfunction

    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h08;
                WDATA  == 32'hFFFFFFFF;
                WSTRB  == 4'b1111;
                AWPROT == 3'b000;
                adrch_wait_c == 1;
                wrch_wait_c == 0;
            })
            `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_unalign_corrupt_check_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_unalign_corrupt_check_seq)

    function new(string name = "axi_unalign_corrupt_check_seq");
        super.new(name);
    endfunction

    task body();
        axi_seq_item req;

        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h00; 
          		WDATA == 32'hCAFECAFE; 
          		WSTRB == 4'b1111;
                AWPROT == 3'b000; 
          		adrch_wait_c == 1; 
          		wrch_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);

        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h01;
                WDATA == 32'hBAADF00D; 
          		WSTRB == 4'b1111;
                AWPROT == 3'b000; 
          		adrch_wait_c == 1; 
          		wrch_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_overwrite_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_overwrite_seq)

    function new(string name = "axi_overwrite_seq");
        super.new(name);
    endfunction

    task body();
        axi_seq_item req;

        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h0C;
          		WDATA == 32'h11223344; 
          		WSTRB == 4'b1111;
                AWPROT == 3'b000; 
          		adrch_wait_c == 1; 
          		wrch_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);

        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h0C; 
          		WDATA == 32'hAA00BB00; 
          		WSTRB == 4'b0101;  
                AWPROT == 3'b000; 
          		adrch_wait_c == 1; 
          		wrch_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
          finish_item(req);
    endtask
endclass

class axi_boundary_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_boundary_seq)

    function new(string name = "axi_boundary_seq");
        super.new(name);
    endfunction

    task body();
        bit [`ADDR_WIDTH-1:0] edges[4] = '{6'h24, 6'h28, 6'h30, 6'h34};
        foreach (edges[i]) begin
            axi_seq_item req;
            req = axi_seq_item::type_id::create("req");
            start_item(req);
            if (!req.randomize() with {
                    AWADDR == edges[i]; 
              		WSTRB == 4'b1111; 
              		AWPROT == 3'b000;
                    adrch_wait_c == 1; 
              		wrch_wait_c == 0;
                }) `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

class axi_wstrb_zero_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_wstrb_zero_seq)

    function new(string name = "axi_wstrb_zero_seq");
        super.new(name);
    endfunction

    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h04;
          		WDATA == 32'hFFFFFFFF; 
          		WSTRB == 4'b0000;
                AWPROT == 3'b000; 
          		adrch_wait_c == 1; 
          		wrch_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_addr_first_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_addr_first_seq)
    function new(string name = "axi_addr_first_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h10; WSTRB == 4'b1111; AWPROT == 3'b000;
                adrch_wait_c == 0;
                wrch_wait_c  == 8;
                bready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_data_first_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_data_first_seq)
    function new(string name = "axi_data_first_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h14;
                WSTRB == 4'b1111; 
                AWPROT == 3'b000;
                adrch_wait_c == 8; 
                wrch_wait_c  == 0;
                bready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_bready_delay_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_bready_delay_seq)
    function new(string name = "axi_bready_delay_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h18; 
                WSTRB == 4'b1111; 
                AWPROT == 3'b000;
                adrch_wait_c == 1; 
                wrch_wait_c == 0;
                bready_wait_c == 4;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_prot_variation_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_prot_variation_seq)
    function new(string name = "axi_prot_variation_seq"); super.new(name); endfunction
    task body();
        bit [2:0] prots[4] = '{3'b001, 3'b010, 3'b100, 3'b111};
        foreach (prots[i]) begin
            axi_seq_item req;
            req = axi_seq_item::type_id::create("req");
            start_item(req);
            if (!req.randomize() with {
                    AWADDR == 6'h1C; 
                    WSTRB == 4'b1111;
                    AWPROT == prots[i];
                    adrch_wait_c == 1; 
                    wrch_wait_c == 0; 
                    bready_wait_c == 0;
                }) `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass

class axi_ro_unaligned_write_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_ro_unaligned_write_seq)
    function new(string name="axi_ro_unaligned_write_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h29;
                WDATA  == 32'hDEADBEEF;
                WSTRB  == 4'b1111;
                AWPROT == 3'b000;
                adrch_wait_c == 1;
                wrch_wait_c  == 0;
                bready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_bready_long_delay_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_bready_long_delay_seq)
    function new(string name="axi_bready_long_delay_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;
        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 6'h20;
                WDATA  == 32'hA5A5A5A5;
                WSTRB  == 4'b1111;
                AWPROT == 3'b000;
                adrch_wait_c == 1;
                wrch_wait_c  == 0;
                bready_wait_c == 10;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_wr_toggle_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_wr_toggle_seq)
    function new(string name="axi_wr_toggle_seq"); super.new(name); endfunction
    task body();
        axi_seq_item req;

        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 32'hFFFFFF80;
                WDATA  == 32'hFFFFFFFF;
                WSTRB  == 4'b1111;
                AWPROT == 3'b100;
                adrch_wait_c == 1; wrch_wait_c == 0; bready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);

        req = axi_seq_item::type_id::create("req");
        start_item(req);
        if (!req.randomize() with {
                AWADDR == 32'h00000000;
                WDATA  == 32'h00000000;
                WSTRB  == 4'b1111;
                AWPROT == 3'b000;
                adrch_wait_c == 1; wrch_wait_c == 0; bready_wait_c == 0;
            }) `uvm_error(get_type_name(), "randomize failed")
        finish_item(req);
    endtask
endclass

class axi_idle_seq extends uvm_sequence #(axi_seq_item);
    `uvm_object_utils(axi_idle_seq)
    function new(string name="axi_idle_seq"); super.new(name); endfunction
    task body();
        #200ns;
    endtask 
endclass
