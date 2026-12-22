module RegisterFile #(
    parameter int    DATA_WIDTH = 32,         // width of each register
    parameter int    NUM_REGS   = 8,          // number of registers (power of 2)
    parameter  INIT_FILE  = ""          // hex file, one register value per line
) (
    input  logic                        clk,
    input  logic                        reset_n,     // active low, restores the initial values
    // write port
    input  logic                        write_en,
    input  logic [$clog2(NUM_REGS)-1:0] rd_addr,
    input  logic [DATA_WIDTH-1:0]       write_data,
    // two read ports
    input  logic [$clog2(NUM_REGS)-1:0] rs1_addr,
    input  logic [$clog2(NUM_REGS)-1:0] rs2_addr,
    output logic [DATA_WIDTH-1:0]       rs1_data,
    output logic [DATA_WIDTH-1:0]       rs2_data
);

    // init_values : copy of the file, never changes (used to restore on reset)
    // registers   : the working register storage
    logic [DATA_WIDTH-1:0] init_values [0:NUM_REGS-1];
    logic [DATA_WIDTH-1:0] registers   [0:NUM_REGS-1];

    // ---------------- Initialization from Data.mem ----------------
    initial begin
        for (int i = 0; i < NUM_REGS; i++)
            init_values[i] = '0;                       // registers not in the file start at 0
        if (INIT_FILE != "")
            $readmemh(INIT_FILE, init_values);
        for (int i = 0; i < NUM_REGS; i++)
            registers[i] = init_values[i];             // valid values from time 0
    end

    // ---------------- Write port, async active-low reset ----------------
    always_ff @(posedge clk or negedge reset_n) begin
        if (reset_n == 1'b0) begin
            for (int i = 0; i < NUM_REGS; i++)
                registers[i] <= init_values[i];        // back to the values from the file
        end else if (write_en) begin
            if (rd_addr != 0)  // Register 0 is hardwired to 0, cannot be written to
                registers[rd_addr] <= write_data;
        end
    end

    // ---------------- Read ports (combinational) ----------------
    assign rs1_data = registers[rs1_addr];
    assign rs2_data = registers[rs2_addr];

endmodule