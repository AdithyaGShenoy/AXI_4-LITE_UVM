class axi_scoreboard extends uvm_scoreboard;
  `uvm_analysis_imp_decl(_in_wr)
  `uvm_analysis_imp_decl(_in_rd)
  `uvm_analysis_imp_decl(_out_wr)
  `uvm_analysis_imp_decl(_out_rd)

    `uvm_component_utils(axi_scoreboard)

    typedef axi_seq_item::resp_e resp_e;

    uvm_analysis_imp_in_wr  #(axi_seq_item, axi_scoreboard) in_wr_imp;
    uvm_analysis_imp_in_rd  #(axi_seq_item, axi_scoreboard) in_rd_imp;
    uvm_analysis_imp_out_wr #(axi_seq_item, axi_scoreboard) out_wr_imp;
    uvm_analysis_imp_out_rd #(axi_seq_item, axi_scoreboard) out_rd_imp;

    function new(string name = "axi_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        in_wr_imp  = new("in_wr_imp", this);
        in_rd_imp  = new("in_rd_imp", this);
        out_wr_imp = new("out_wr_imp", this);
        out_rd_imp = new("out_rd_imp", this);
    endfunction

    axi_seq_item          wr_q[$];
    axi_seq_item          rd_q[$];
    bit [`DATA_WIDTH-1:0] ref_mem[int];

    function resp_e decode(bit [`ADDR_WIDTH-1:0] addr, bit is_write);
        if (addr[1:0] != 2'b00) return axi_seq_item::SLVERR;
        else if (addr > 6'h3F) return axi_seq_item::DECERR;
        else if (addr[5:2] <= 9 || addr[5:2] == 15) return axi_seq_item::OKAY;
        else if (addr[5:2] >= 10 && addr[5:2] <= 12) return (is_write) ? axi_seq_item::SLVERR : axi_seq_item::OKAY;
        else if (addr[5:2] >= 13 && addr[5:2] <= 14) return (!is_write) ? axi_seq_item::SLVERR : axi_seq_item::OKAY;
        else return axi_seq_item::DECERR;
    endfunction

    function void write_in_wr(axi_seq_item item);
        wr_q.push_back(item);
    endfunction

    function void write_in_rd(axi_seq_item item);
        rd_q.push_back(item);
    endfunction

    function void write_out_wr(axi_seq_item item);
        axi_seq_item exp_req;
        resp_e expected;

        exp_req  = wr_q.pop_front();
        expected = decode(exp_req.AWADDR, 1);

        if (expected != item.BRESP)
            `uvm_error(get_type_name(),
                $sformatf("BRESP MISMATCH addr=%0h exp=%s act=%s",
                    exp_req.AWADDR, expected.name(), item.BRESP.name()))
        else
            `uvm_info(get_type_name(),
                $sformatf("BRESP OK addr=%0h resp=%s", exp_req.AWADDR, expected.name()), UVM_LOW)

        if (expected == axi_seq_item::OKAY) begin
            for (int b = 0; b < 4; b++) begin
                if (exp_req.WSTRB[b])
                    ref_mem[exp_req.AWADDR[5:2]][b*8 +: 8] = exp_req.WDATA[b*8 +: 8];
            end
        end
    endfunction

    function void write_out_rd(axi_seq_item item);
        axi_seq_item exp_req;
        resp_e expected;

        exp_req  = rd_q.pop_front();
        expected = decode(exp_req.ARADDR, 0);

        if (expected != item.RRESP)
            `uvm_error(get_type_name(),
                $sformatf("RRESP MISMATCH addr=%0h exp=%s act=%s",
                    exp_req.ARADDR, expected.name(), item.RRESP.name()))
        else
            `uvm_info(get_type_name(),
                $sformatf("RRESP OK addr=%0h resp=%s", exp_req.ARADDR, expected.name()), UVM_LOW)

        if (expected == axi_seq_item::OKAY) begin
            if (ref_mem[exp_req.ARADDR[5:2]] != item.RDATA)
                `uvm_error(get_type_name(),
                    $sformatf("RDATA MISMATCH addr=%0h exp=%0h act=%0h",
                        exp_req.ARADDR, ref_mem[exp_req.ARADDR[5:2]], item.RDATA))
            else
                `uvm_info(get_type_name(),
                    $sformatf("RDATA OK addr=%0h data=%0h", exp_req.ARADDR, item.RDATA), UVM_LOW)
        end
    endfunction

endclass