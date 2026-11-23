class slave_driver extends uvm_driver#(slave_transaction);

    `uvm_component_utils(slave_driver)

    virtual bus_if vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual bus_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("DRIVER", "Virtual Interface not found in config_db")
        end
    endfunction

    //use vif from uvm_config_db to drive the transaction and turn them into pin wiggles thats given by the sequencer
    task run_phase(uvm_phase phase);
        slave_transaction transaction;

        vif.ready <= 1'b0;
        vif.rdata <= 8'd0;
        vif.err <= 1'b0;

        wait(!vif.rst);
        `uvm_info("DRIVER", "reset deasserted, starting slave_driver", UVM_LOW);

        forever begin
            //get transaction from sequencer
            seq_item_port.get_next_item(transaction);

            //drive the transaction
            drive_transaction(transaction);

            //tell sequencer it's finished
            seq_item_port.item_done();
        end
    endtask

    // task to drive a single transaction
    task drive_transaction(slave_transaction transaction);
        
    endtask
endclass