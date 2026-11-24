class slave_sequencer extends uvm_sequencer#(slave_transaction);

    `uvm_component_utils(slave_sequencer)

    //TLM FIFO for recieving transaction from the monitor
    uvm_tlm_analysis_fifo#(slave_transaction) tlm_fifo;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        tlm_fifo = new("tlm_fifo", this);
    endfunction

endclass