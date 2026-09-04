# VHDL Newspaper Vending Machine

A synchronous RTL design of a coin-operated newspaper vending machine using
VHDL and a finite state machine (FSM).

The machine accepts nickel (5 cents) and dime (10 cents) inputs. When the
accumulated amount reaches the newspaper price of 15 cents, the controller
generates a newspaper dispense output.

## Project Overview

This project demonstrates the complete digital design flow from RTL
implementation and functional verification to logic synthesis and
gate-level schematic generation.

### Main Features

- VHDL RTL implementation
- FSM-based control logic
- 5-cent and 10-cent coin inputs
- 15-cent newspaper price
- Synchronous state transitions
- Asynchronous reset
- VHDL testbench for functional verification
- VCD waveform generation
- RTL simulation using GHDL
- Waveform analysis using GTKWave
- VHDL-to-Verilog netlist generation
- Logic synthesis and optimization using Yosys
- Gate-level schematic generation using Yosys and Graphviz

## FSM Operation

The controller uses four states to represent the accumulated amount:

| State | Amount |
|-------|--------|
| S0 | 0 cents |
| S5 | 5 cents |
| S10 | 10 cents |
| S15 | 15 cents / Vend |

### Coin Inputs

| Input | Value |
|-------|-------|
| Nickel | 5 cents |
| Dime | 10 cents |

### Example Transactions

```text
Nickel → Nickel → Nickel
   5c  →   10c   →   15c → Newspaper

Dime → Nickel
 10c  →   15c → Newspaper

Nickel → Dime
  5c  →   15c → Newspaper
