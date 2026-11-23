class slave_monitor extends uvm_monitor;

    `uvm_component_utils(slave_monitor)

    //virtual interface to connect with DUT
    virtual bus_if vif;

    //analysis port to send transaction to the scoreobard - and the sequencer later as well
    uvm_analysis_port#(slave_transaction) analysis_port;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        `uvm_info("MONITOR", "build phase for monitor", UVM_LOW)

        if (!uvm_config_db#(virtual bus_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("MONITOR", "Vritual Interface not found in config db")
        end

        analysis_port = new("analysis_port", this);
    endfunction

    task run_phase(uvm_phase phase);
        slave_transaction transaction;

        wait(!vif.rst);
        `uvm_info("MONITOR", "Reset has been deasserted, we start on the monitor", UVM_LOW)

        forever begin
            @(posedge vif.clk);

            if (vif.rst) begin 
                `uvm_info("MONITOR", "reset is high back again so we cant do this?", UVM_LOW)
            end else begin
                transaction = slave_transaction::type_id::create("transaction");
            end


            analysis_port.write(transaction);
        end

    endtask

endclass