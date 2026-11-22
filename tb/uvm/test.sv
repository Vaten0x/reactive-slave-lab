class slave_base_test extends uvm_test;

    `uvm_component_utils(slave_base_test) //register the class with factory so it lets the run_test() find it by name

    slave_env env;

    //constructor
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        `uvm_info("TEST", "build phase for test.sv", UVM_LOW);

        env = slave_env::type_id::create("slave_env", this);
    endfunction

    task run_phase(uvm_phase phase);
        `uvm_info("TEST", "starting test", UVM_LOW);

        // Raise objection - keeps simulation alive
        phase.raise_objection(this);
        `uvm_info("TEST", "test started", UVM_LOW);
        #500;
        phase.drop_objection(this);
    endtask

endclass