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
                    force_unaligned == 0;
                    awaddr == addr;
                    wstrb  == 4'b1111;
                    awprot == 3'b000;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass