
import re
import sys

# Instruction opcode mapping
OPCODES = {
    "ADD":  0b00,
    "SUB":  0b01,
    "AND":  0b10,
    "MUL":  0b11,

    "ADDI": 0b00,
    "SUBI": 0b01,
    "ANDI": 0b10,
    "MULI": 0b11,

    "BEQ":  0b00,
    "BNE":  0b01,
    "BLT":  0b10,
    "BGE":  0b11
}

REGISTER_OPS = {"ADD", "SUB", "AND", "MUL"}
IMMEDIATE_OPS = {"ADDI", "SUBI", "ANDI", "MULI"}
BRANCH_OPS = {"BEQ", "BNE", "BLT", "BGE"}


def validate_register(register, line_number):
    if not 0 <= register <= 7:
        raise ValueError(
            f"Line {line_number}: Invalid register R{register}. "
            "Valid registers are R0-R7."
        )


def encode_instruction(line, line_number):

    # Remove comments and whitespace
    line = line.split("#")[0].strip()

    if not line:
        return None

    # Parse instruction and three operands
    match = re.fullmatch(
        r"(ADD|SUB|AND|MUL|ADDI|SUBI|ANDI|MULI|BEQ|BNE|BLT|BGE)"
        r"\s+R(\d+)\s*,\s*R(\d+)\s*,\s*(R\d+|-?\d+)",
        line,
        re.IGNORECASE
    )

    if not match:
        raise ValueError(
            f"Line {line_number}: Invalid instruction: {line}"
        )

    operation, operand1, operand2, operand3 = match.groups()

    operation = operation.upper()
    operand1 = int(operand1)
    operand2 = int(operand2)

    opcode = OPCODES[operation]

    # Default control bits
    I = 0
    B = 0

    # ----------------------------------
    # R-type: ADD, SUB, AND, MUL
    # Syntax: ADD rd, rs1, rs2
    # ----------------------------------
    if operation in REGISTER_OPS:

        if not operand3.upper().startswith("R"):
            raise ValueError(
                f"Line {line_number}: Expected rs2 register"
            )

        rd = operand1
        rs1 = operand2
        rs2 = int(operand3[1:])

        for reg in (rd, rs1, rs2):
            validate_register(reg, line_number)

        lower_field = rs2 <<3;

    # ----------------------------------
    # I-type: ADDI, SUBI, ANDI, MULI
    # Syntax: ADDI rd, rs1, immediate
    # ----------------------------------
    elif operation in IMMEDIATE_OPS:

        if operand3.upper().startswith("R"):
            raise ValueError(
                f"Line {line_number}: Expected immediate value"
            )

        rd = operand1
        rs1 = operand2
        immediate = int(operand3)

        validate_register(rd, line_number)
        validate_register(rs1, line_number)

        if not -32 <= immediate <= 31:
            raise ValueError(
                f"Line {line_number}: Immediate must be between -32 and 31"
            )

        I = 1
        lower_field = immediate & 0b111111

    # ----------------------------------
    # B-type: BEQ, BNE, BLT, BGE
    # Syntax: BEQ rs1, rs2, offset
    #
    # RD field is reused to store rs2.
    # ----------------------------------
    elif operation in BRANCH_OPS:

        if operand3.upper().startswith("R"):
            raise ValueError(
                f"Line {line_number}: Expected branch offset"
            )

        rs1 = operand1
        rs2 = operand2
        immediate = int(operand3)

        validate_register(rs1, line_number)
        validate_register(rs2, line_number)

        if not -32 <= immediate <= 31:
            raise ValueError(
                f"Line {line_number}: Branch offset must be between -32 and 31"
            )

        B = 1
        rd = rs2
        lower_field = immediate & 0b111111

    # ----------------------------------
    # Construct 16-bit instruction
    # ----------------------------------
    instruction = (
        (opcode << 14) |
        (I << 13) |
        (B << 12) |
        (rd << 9) |
        (rs1 << 6) |
        lower_field
    )

    return instruction


def assemble(input_file, output_file):

    machine_codes = []

    with open(input_file, "r") as source:

        for line_number, line in enumerate(source, start=1):

            instruction = encode_instruction(line, line_number)

            if instruction is not None:
                machine_codes.append(instruction)

    with open(output_file, "w") as output:
        # output.write("00000000\n") #Inserting Dummy code
        for code in machine_codes:
            output.write(f"{code:08X}\n")
        output.write("00000000\n") #Inserting Dummy code
        output.write("00000000\n") #Inserting Dummy code
        output.write("00000000\n") #Inserting Dummy code

    print("\nAssembly successful!")
    print(f"Instructions assembled: {len(machine_codes)}")

    print("\nGenerated machine code:")

    for index, code in enumerate(machine_codes):
        print(f"{index:02d}: 0x{code:08X}")


if __name__ == "__main__":

    if len(sys.argv) != 3:
        print("Usage: python assembler.py input.asm output.mem")
        sys.exit(1)

    try:
        assemble(sys.argv[1], sys.argv[2])

    except (ValueError, FileNotFoundError) as error:
        print(f"Assembly error: {error}")
        sys.exit(1)
