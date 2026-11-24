class slave_agent extends uvm_agent;

    `uvm_component_utils(slave_agent)

    //components 
    slave_sequencer sequencer;
    slave_driver driver;
    slave_monitor monitor;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        `uvm_info("AGENT", "build phase for slave_agent.sv", UVM_LOW);

        driver = slave_driver::type_id::create("driver", this);
        sequencer = slave_sequencer::type_id::create("sequencer", this);
        monitor = slave_monitor::type_id::create("monitor", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        `uvm_info(get_type_name(), "Connect phase", UVM_HIGH)

        //connect driver's seq_item_port to sequencer's seq_item_export
        driver.seq_item_port.connect(sequencer.seq_item_export);

        //connect monitor's analysis_port with the sequencer's uvm_tlm_analysis_fifo
        //this is so that the monitor gets that handle of write() 
        //and sequencer will use the tlm_fifo.get() to get the transaction
        monitor.analysis_port.connect(sequencer.tlm_fifo.analysis_export);

        `uvm_info(get_type_name(), "Driver is connected to the sequencer", UVM_HIGH)
    endfunction
endclass