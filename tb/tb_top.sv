import uvm_pkg::*;
`include "uvm_macros.svh"

`include "slave_transaction.sv"
`include "slave_monitor.sv"
`include "slave_sequencer.sv"
`include "slave_sequence.sv"
`include "slave_driver.sv"
`include "slave_agent.sv"
`include "env.sv"
`include "test.sv"

module tb_top;

    logic clk;
    logic rst;

    //instantiate the interface
    bus_if bus_if(clk, rst);

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        rst = 1'b1;
        repeat (5) @(posedge clk);
        rst = 1'b0;
    end

    //instantiate the DUT with the interface signals except clk and rst since thsoe are being drived here at the tb_top.sv
    master_DUT DUT(
        .clk(clk),
        .rst(rst),
        .ready(bus_if.ready),
        .rdata(bus_if.rdata),
        .err(bus_if.err),
        .req(bus_if.req),
        .we(bus_if.we),
        .addr(bus_if.addr),
        .wdata(bus_if.wdata)
    );

    //put the interface in the config_db 
    //the arguments goes in this order: context, path, name, value 
    //null means start from the top of the testbench not anything under a child, exactly this
    //"*" means visible to every component, every path works
    //"vif" is the key and this is what the driver and monitor must use exactly this string in their get
    //and the bus_if is the handle being stored
    initial begin
        uvm_config_db#(virtual bus_if)::set(null, "*", "vif", bus_if);

        run_test();
    end

endmodule