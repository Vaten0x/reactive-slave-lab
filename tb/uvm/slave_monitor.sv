class slave_monitor extends uvm_monitor;

    `uvm_component_utils(slave_monitor)

    virtual bus_if vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual bus_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("MONITOR", "Vritual Interface not found in config db")
        end
    endfunction

endclass