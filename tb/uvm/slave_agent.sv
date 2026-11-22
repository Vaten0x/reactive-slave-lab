class slave_agent extends uvm_agent;

    `uvm_component_utils(slave_agent)

    //components 
    slave_driver driver;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(slave_agent);

        `uvm_info("AGENT", "build phase for slave_agent.sv", UVM_LOW);

        driver = slave_driver::type_id::create("driver", this);
    endfunction

endclass