class slave_env extends uvm_env;

    //register with factory
    `uvm_component_utils(slave_env)

    //components inside env
    slave_agent agent;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        `uvm_info("ENV", "build phase for env.sv", UVM_LOW);

        agent = slave_agent::type_id::create("agent", this);
    endfunction

    // function void connect_phase(uvm_phase phase);
    //     super.connect_phase(phase);
    // endfunction
endclass