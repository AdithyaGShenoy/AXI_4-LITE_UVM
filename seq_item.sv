class axi_seq_item extends uvm_sequence_item;

    typedef enum bit [1:0] {OKAY=2'b00, EXOKAY=2'b01, SLVERR=2'b10, DECERR=2'b11} resp_e;

    rand bit [`ADDR_WIDTH-1:0]     AWADDR;
    rand bit [2:0]                 AWPROT;
    rand bit [`DATA_WIDTH-1:0]     WDATA;
    rand bit [(`DATA_WIDTH/8)-1:0] WSTRB;
             resp_e                BRESP;     

    rand bit [`ADDR_WIDTH-1:0]     ARADDR;
    rand bit [2:0]                 ARPROT;
             bit [`DATA_WIDTH-1:0] RDATA;    
             resp_e                RRESP;
  	rand int adrch_wait_c;
  	rand int wrch_wait_c;
    rand int bready_wait_c;   
    rand int rready_wait_c;   
    //rand bit                       force_unaligned;   

    constraint c_wr_wait_diff {
    adrch_wait_c != wrch_wait_c;
    }
    constraint c_waits_bounded {
    adrch_wait_c  inside {[0:20]};
    wrch_wait_c   inside {[0:20]};
    bready_wait_c inside {[0:20]};
    rready_wait_c inside {[0:20]};
    }


    `uvm_object_utils_begin(axi_seq_item)
        `uvm_field_int(AWADDR, UVM_ALL_ON)
        `uvm_field_int(AWPROT, UVM_ALL_ON)
        `uvm_field_int(WDATA, UVM_ALL_ON)
        `uvm_field_int(WSTRB, UVM_ALL_ON)
  `uvm_field_enum(resp_e, BRESP, UVM_ALL_ON)
  `uvm_field_int(ARADDR, UVM_ALL_ON)
  `uvm_field_int(ARPROT,UVM_ALL_ON)
        `uvm_field_int(RDATA, UVM_ALL_ON)
  `uvm_field_enum(resp_e, RRESP, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "axi_seq_item");
        super.new(name);
    endfunction
endclass