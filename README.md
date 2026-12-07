# 4-Bit Arithmetic Logic Unit (ALU) — Verilog RTL Design

A combinational 4-bit Arithmetic Logic Unit (ALU) implemented in Verilog HDL. The module accepts two 4-bit inputs (`a` and `b`) along with a 4-bit `opcode` to perform arithmetic and bitwise logical operations.

## Port Description

| Signal | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `a` | Input | 4-bit (`[3:0]`) | First 4-bit operand |
| `b` | Input | 4-bit (`[3:0]`) | Second 4-bit operand |
| `opcode` | Input | 4-bit (`[3:0]`) | Operation select signal |
| `x` | Output | 4-bit (`[3:0]`) | Primary result (sum, difference, or logic output) |
| `y` | Output | 4-bit (`[3:0]`) | Secondary output (carry/borrow for arithmetic operations) |

## Supported Operations

| Opcode | Operation | Expression | Description |
| :--- | :--- | :--- | :--- |
| `4'b0000` | Bitwise AND | `x = a & b` | Performs bit-by-bit AND on `a` and `b` |
| `4'b0001` | Bitwise XOR | `x = a ^ b` | Performs bit-by-bit XOR on `a` and `b` |
| `4'b0010` | Addition | `{y, x} = a + b` | Adds `a` and `b`; stores sum in `x` and carry in `y` |
| `4'b0011` | Subtraction | `{y, x} = a - b` | Subtracts `b` from `a`; stores difference in `x` and borrow in `y` |

## File Structure

- `alu_4bit.v` — Combinational RTL design module for the 4-bit ALU.
