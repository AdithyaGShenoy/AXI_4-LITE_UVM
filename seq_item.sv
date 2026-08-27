class axi_seq_item extends uvm_sequence_item;

    typedef enum bit [1:0] {OKAY=2'b00, EXOKAY=2'b01, SLVERR=2'b10, DECERR=2'b11} resp_e;

    rand bit [`ADDR_WIDTH-1:0]     AWADDR
    rand bit [2:0]                 AWPROT
    rand bit [`DATA_WIDTH-1:0]     WDATA
    rand bit [(`DATA_WIDTH/8)-1:0] WSTRB
             resp_e                BRESP;     

    rand bit [`ADDR_WIDTH-1:0]     ARADDR
    rand bit [2:0]                 ARPROT
             bit [`DATA_WIDTH-1:0] RDATA     
             resp_e                RRESP;     

    //rand bit                       force_unaligned;   
 
    `uvm_object_utils_begin(axi_seq_item)
        `uvm_field_int(awaddr, UVM_ALL_ON)
        `uvm_field_int(awprot, UVM_ALL_ON)
        `uvm_field_int(wdata, UVM_ALL_ON)
        `uvm_field_int(wstrb, UVM_ALL_ON)
        `uvm_field_enum(resp_e, bresp, UVM_ALL_ON)
        `uvm_field_int(araddr, UVM_ALL_ON)
        `uvm_field_int(arprot, UVM_ALL_ON)
        `uvm_field_int(rdata, UVM_ALL_ON)
        `uvm_field_enum(resp_e, rresp, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "axi_seq_item");
        super.new(name);
    endfunction
endclass