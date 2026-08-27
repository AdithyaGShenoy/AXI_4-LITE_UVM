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
                    force_unaligned == 0;
                    araddr == addr;
                    arprot == 3'b000;
                })
                `uvm_error(get_type_name(), "randomize failed")
            finish_item(req);
        end
    endtask
endclass