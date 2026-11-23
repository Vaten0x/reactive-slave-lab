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
        bit sent;
        string msg;

        wait(!vif.rst);
        `uvm_info("MONITOR", "Reset has been deasserted, we start on the monitor", UVM_LOW)

        forever begin
            @(posedge vif.clk);

            if (vif.rst) begin 
                //rst is still high so we shouldn't do anything
                `uvm_info("MONITOR", "reset is high back, continue", UVM_LOW)
                sent = 1'b0;
                continue;
            end else if (vif.req == 1'b1 && sent != 1'b1) begin //new request
                `uvm_info("MONITOR", "create transaction", UVM_LOW)
                transaction = slave_transaction::type_id::create("transaction");

                transaction.we = vif.we;
                transaction.addr = vif.addr;
                transaction.wdata = vif.wdata;

                `uvm_info("MONITOR", "write transaction through the ap", UVM_LOW)

                analysis_port.write(transaction);

                msg = $sformatf("write done, published: we=%0b addr=%0d wdata=%0h", vif.we, vif.addr, vif.wdata);

                `uvm_info("MONITOR", msg, UVM_LOW)
                sent = 1'b1;
            end else if (vif.req == 1'b1 && vif.ready == 1'b1) begin //handshake is done so clear the sent flag
                sent = 1'b0;
            end
        end

    endtask

endclass