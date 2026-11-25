class slave_rsp_sequence extends uvm_sequence#(slave_transaction);

    `uvm_object_utils(slave_rsp_sequence)
    `uvm_declare_p_sequencer(slave_sequencer)

    function new(string name = "slave_rsp_sequence"); //no parent since it's a uvm_object, not a uvm_component
        super.new(name);
    endfunction

    task body();
        slave_transaction req;

        forever begin
            //grab the transaction from monitor from the tlm fifo which is instantiated in the sequencer
            p_sequencer.tlm_fifo.get(req);

            
        end
    endtask
    
endclass