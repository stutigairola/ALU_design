# 4-Bit Arithmetic Logic Unit (ALU) — Verilog RTL Design

A combinational 4-bit Arithmetic Logic Unit (ALU) implemented in Verilog HDL (`alu.v`). The module takes two 4-bit operands (`a` and `b`) and a 4-bit `opcode` to perform bitwise logical and arithmetic operations.

## Ports

| Signal | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `a` | Input | 4-bit (`[3:0]`) | First operand |
| `b` | Input | 4-bit (`[3:0]`) | Second operand |
| `opcode` | Input | 4-bit (`[3:0]`) | Operation select code |
| `x` | Output | 4-bit (`[3:0]`) | Primary output (logical result, sum, or difference) |
| `y` | Output | 4-bit (`[3:0]`) | Secondary output (carry or borrow for arithmetic operations) |

## Operations

| Opcode | Operation | Expression | Description |
| :--- | :--- | :--- | :--- |
| `4'b0000` | Bitwise AND | `x = a & b` | Bitwise AND of `a` and `b` |
| `4'b0001` | Bitwise XOR | `x = a ^ b` | Bitwise XOR of `a` and `b` |
| `4'b0010` | Addition | `{y, x} = a + b` | Adds `a` and `b` (sum in `x`, carry in `y`) |
| `4'b0011` | Subtraction | `{y, x} = a - b` | Subtracts `b` from `a` (difference in `x`, borrow in `y`) |
| `4'b0100` | Bitwise OR | `x = a \| b` | Bitwise OR of `a` and `b` |
| `default` | Invalid opcode | `$display("Invalid")` | Displays `"Invalid"` for unmatched opcodes |

## Repository Structure

- `alu.v` — Combinational RTL design module for the 4-bit ALU.
