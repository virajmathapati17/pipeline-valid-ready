module pipeline_register #(
    parameter WIDTH = 32
)(
    input  logic              clk,
    input  logic              rst_n,

    // Input interface
    input  logic [WIDTH-1:0] in_data,
    input  logic              in_valid,
    output logic              in_ready,

    // Output interface
    output logic [WIDTH-1:0] out_data,
    output logic              out_valid,
    input  logic              out_ready
);

    // Internal storage
    logic [WIDTH-1:0] data_reg;
    logic              valid_reg;

    // Ready when pipeline stage is empty OR downstream ready
    assign in_ready  = !valid_reg || out_ready;
    assign out_valid = valid_reg;
    assign out_data  = data_reg;

    // Sequential logic
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_reg  <= '0;
            valid_reg <= 1'b0;
        end
        else begin
            // Accept new data
            if (in_valid && in_ready) begin
                data_reg  <= in_data;
                valid_reg <= 1'b1;
            end
            // Data consumed
            else if (out_ready) begin
                valid_reg <= 1'b0;
            end
        end
    end

endmodule
