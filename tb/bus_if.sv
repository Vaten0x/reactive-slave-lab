interface bus_if (
    input logic clk,
    input logic rst
);

    // UVM driver drives these
    logic ready;
    logic [7:0] rdata;
    logic err;

    // DUT drives these
    logic req;
    logic we;
    logic [2:0] addr;
    logic [7:0] wdata;

endinterface