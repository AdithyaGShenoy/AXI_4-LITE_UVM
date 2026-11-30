class axi_coverage extends uvm_subscriber #(axi_seq_item);
    `uvm_analysis_imp_decl(_rd)
    `uvm_component_utils(axi_coverage)

    uvm_analysis_imp_rd #(axi_seq_item, axi_coverage) rd_imp;

    bit [`ADDR_WIDTH-1:0] addr;
    bit [3:0]             wstrb;
    bit                    is_read;

    covergroup cg_axi;
        option.per_instance = 1;

        cp_region: coverpoint addr[5:2] {
            bins rw_low[]     = {[0:9]};
            bins ro[]         = {[10:12]};
            bins wo[]         = {[13:14]};
            bins reserved     = {15};
            bins out_of_range = default;
        }

        cp_align: coverpoint (addr[1:0] == 2'b00) {
            bins aligned   = {1};
            bins unaligned = {0};
        }

        cp_access: coverpoint is_read {
            bins wr = {0};
            bins rd = {1};
        }

        cp_wstrb: coverpoint wstrb iff (!is_read) {
            bins none        = {4'b0000};
            bins all_bytes   = {4'b1111};
            bins byte0_only  = {4'b0001};
            bins byte1_only  = {4'b0010};
            bins byte2_only  = {4'b0100};
            bins byte3_only  = {4'b1000};
            bins other_combo = default;
        }

        cross_region_access: cross cp_region, cp_access;
        cross_region_align:  cross cp_region, cp_align;
    endgroup

    function new(string name = "axi_coverage", uvm_component parent = null);
        super.new(name, parent);
        rd_imp = new("rd_imp", this);
        cg_axi = new();
    endfunction

    function void write(axi_seq_item t);
        addr    = t.AWADDR;
        wstrb   = t.WSTRB;
        is_read = 0;
        cg_axi.sample();
    endfunction

    function void write_rd(axi_seq_item t);
        addr    = t.ARADDR;
        is_read = 1;
        cg_axi.sample();
    endfunction

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info(get_type_name(),
            $sformatf("TOTAL FUNCTIONAL COVERAGE = %0.2f%%", cg_axi.get_coverage()),
            UVM_LOW)
    endfunction

endclass