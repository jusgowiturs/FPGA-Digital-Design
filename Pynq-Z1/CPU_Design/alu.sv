module alu#(
    parameter WIDTH =8)(
        input logic [WIDTH-1:0]     a,b,
        input logic [1:0]           op,
        output logic [2*WIDTH-1:0]    result
    );
    localparam  OP_ADD  =   2'b00;
    localparam  OP_SUB  =   2'b01;
    localparam  OP_AND  =   2'b10;
    localparam  OP_MUL  =   2'b11;

    always_comb begin
        result = '0;
        case(op)
            OP_ADD:
                result = {{WIDTH{1'b0}}, a}
                       + {{WIDTH{1'b0}}, b};

            OP_SUB:
                result = {{WIDTH{1'b0}}, a}
                       - {{WIDTH{1'b0}}, b};

            OP_AND:
                result = {{WIDTH{1'b0}}, (a & b)};

            OP_MUL:
                result = a * b;

            default:
                result = '0;
        endcase
    end


    endmodule