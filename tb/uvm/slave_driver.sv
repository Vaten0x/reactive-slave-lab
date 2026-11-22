class slave_driver extends uvm_driver;

    `uvm_component_utils(slave_driver)

    virtual bus_if vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual bus_if)::get(this, "", "vif", bus_if)) begin
            `uvm_fatal("DRIVER", "Virtual Interface not found in config_db")
        end
    endfunction

    //use vif from uvm_config_db to drive the transaction and turn them into pin wiggles thats given by the sequencer
    task run_phase(uvm_phase phase);
        `uvm_info("DRIVER", "starting slave_driver", UVM_LOW);

        slave_transaction transaction;

        
    endtask
endclass