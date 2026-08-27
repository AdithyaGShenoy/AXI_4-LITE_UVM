class axi_scoreboard extends uvm_scoreboard;
    `uvm_analysis_imp_decl(in_wr)
    `uvm_analysis_imp_decl(in_rd)
    `uvm_analysis_imp_decl(out_wr)
    `uvm_analysis_imp_decl(out_rd)

    uvm_analysis_imp_in_wr #(axi_seq_item) in_wr_imp;
    uvm_analysis_imp_in_rd #(axi_seq_item) in_rd_imp;
    uvm_analysis_imp_out_wr #(axi_seq_item) out_wr_imp;
    uvm_analysis_imp_out_rd #(axi_seq_item) out_rd_imp;

    `uvm_component_utils(score);
    function new(string name,uvm_component parent);
        super.new(name,parent);
        in_wr_imp = new("in_wr_imp",this);
        in_rd_imp = new("in_rd_imp",this);
        out_wr_imp = new("out_wr_imp",this);
        out_rd_imp = new("out_rd_imp",this);
    endfunction    

    axi_seq_item wr_q[$];
    axi_seq_item rd_q[$];

    function void write_in_wr_imp (axi_seq_item item);
        wr_q.push_back(item);

    endfunction
endclass