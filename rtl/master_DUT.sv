module master_DUT(
    input logic clk,
    input logic rst,
    input logic ready,
    input logic [7:0] rdata,
    input logic err,
    output logic req,
    output logic we,
    output logic [2:0] addr,
    output logic [7:0] wdata
);

    always_ff @(posedge clk) begin
        if (rst) begin
            req <= 1'b0;
            we <= 1'b0;
            addr <= 3'd0;
            wdata <= 8'd0;
        end else if (req && ready) begin //handshake done, so drop req now from master side
            req <= 1'b0;
        end else if (req && !ready) begin //still waiting slave side to put req high, meaning it has read the wdata
            req <= req;
            we <= we;
            addr <= addr;
            wdata <= wdata;
        end else begin //randomize
            req <= $urandom_range(1);
            we <= $urandom_range(1);
            addr <= $urandom_range(7, 0);
            wdata <= $urandom_range(255, 0);
        end
    end
endmodule