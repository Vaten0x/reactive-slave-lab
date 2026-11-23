class slave_transaction extends uvm_sequence_item;

    // UVM driver drives these
    rand logic ready;
    rand logic [7:0] rdata;
    rand logic err;

    // DUT drives these
    logic req;
    logic we;
    logic [2:0] addr; 
    logic [7:0] wdata;

    //registers the class with UVM factory 
    `uvm_object_utils(slave_transaction)

    function new(string name = "slave_transaction"); //no parent since it's a uvm_object, not a uvm_component
        super.new(name);
    endfunction

endclass