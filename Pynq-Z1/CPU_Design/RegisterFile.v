module RegisterFile #(
    parameter DATA_WIDTH = 32,              // 4 bytes (32 bits) per register
    parameter NUM_REGS   = 8                // 8 registers * 4 bytes = 32 bytes total
) (
    input  wire                        clk,
    input  wire                        reset_n,     // active low, clears all registers to 0

    // Write port: 3-bit register address (0 to 7) -> 4-byte data
    input  wire                        write_en,
    input  wire [$clog2(NUM_REGS)-1:0] rd_addr,     // [2:0] 3-bit register select
    input  wire [DATA_WIDTH-1:0]       write_data,  // [31:0] 4-byte data

    // Two read ports: 3-bit register address (0 to 7) -> 4-byte data
    input  wire [$clog2(NUM_REGS)-1:0] rs1_addr,    // [2:0] 3-bit register select
    input  wire [$clog2(NUM_REGS)-1:0] rs2_addr,    // [2:0] 3-bit register select
    output wire [DATA_WIDTH-1:0]       rs1_data,    // [31:0] 4-byte data
    output wire [DATA_WIDTH-1:0]       rs2_data,    // [31:0] 4-byte data

    // Debug port: 5-bit byte-addressed (0x00, 0x04, 0x08 ... 0x1C)
    input  wire [$clog2(NUM_REGS)+1:0] dbg_addr,    // [4:0] byte address for AXI window
    output wire [DATA_WIDTH-1:0]       dbg_data     // [31:0] 4-byte data
);

    localparam IDX_WIDTH = $clog2(NUM_REGS);        // 3 bits for 8 registers

    // Debug port drops the 2 byte-offset bits [1:0] to get word index [4:2]
    //wire [IDX_WIDTH-1:0] dbg_idx = dbg_addr[IDX_WIDTH+1:2];
    localparam BYTE_OFFSET_BITS = $clog2(DATA_WIDTH / 8);

wire [IDX_WIDTH-1:0] dbg_idx = dbg_addr[IDX_WIDTH + BYTE_OFFSET_BITS - 1 : BYTE_OFFSET_BITS];

    reg [DATA_WIDTH-1:0] registers [0:NUM_REGS-1];
    integer i;

    // ---------------- Initialization ----------------
//    initial begin
//        for (i = 0; i < NUM_REGS; i = i + 1)
//            registers[i] = {DATA_WIDTH{1'b0}};
//    end

    // ---------------- Write port, sync active-low reset ----------------
    always @(posedge clk) begin
        if (reset_n == 1'b0) begin
            for (i = 0; i < NUM_REGS; i = i + 1)
                registers[i] <= {DATA_WIDTH{1'b0}};
                //registers[i] <=32'd0;
        end else
         if (write_en) begin
            if (rd_addr != {IDX_WIDTH{1'b0}})       // Register 0 is hardwired to 0
                registers[rd_addr] <= write_data;
        end
    end

    // ---------------- Read ports (combinational) ----------------
    assign rs1_data = registers[rs1_addr];
    assign rs2_data = registers[rs2_addr];

    // ---------------- Debugging ----------------
    assign dbg_data = registers[dbg_idx];

endmodule
