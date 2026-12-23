# MERA Gen-1 v0.3 — Functional Specification

## 1. Scope

This specification defines the digital reference model used to validate MERA's bank/layer addressing. It makes no claim about physical RRAM density or performance.

## 2. Parameters

| Parameter | Default | Meaning |
|---|---:|---|
| `LAYERS` | 2 | Number of independently selected logical layers |
| `ADDR_W` | 8 | Address bits per layer |
| `DATA_W` | 32 | Bits per word |
| `DEPTH` | 256 | Words per layer; must equal `2**ADDR_W` |
| `LAYER_W` | 1 | Layer-select width; must be at least 1 |

For non-default configurations, `LAYERS` must be at least 1, `DEPTH` must be `2**ADDR_W`, and `LAYER_W` must represent all layer indices.

## 3. Request protocol

Signals:

| Signal | Direction | Description |
|---|---|---|
| `clk` | input | Rising-edge clock |
| `reset` | input | Synchronous active-high reset |
| `req` | input | Request valid |
| `we` | input | 1 = write, 0 = read |
| `layer` | input | Logical memory layer |
| `addr` | input | Word address within selected layer |
| `wdata` | input | Write data |
| `rdata` | output | Read result |
| `rvalid` | output | One-cycle read response valid |
| `busy` | output | Controller is returning a read response |

A request is accepted only when `req=1`, `reset=0`, and `busy=0` at a rising edge. A write completes at the accepting edge. A read response is presented during the cycle immediately after the accepting edge, with `rvalid=1` for one cycle.

Requests while `busy=1` are ignored. The requester must hold off until `busy=0`. The controller does not queue requests.

## 4. Reset and storage semantics

Reset clears controller status and output registers. It does not erase the behavioural memory arrays. Unwritten locations are unknown in simulation. This reflects the fact that physical non-volatile storage must not be assumed to clear when controller logic resets.

The testbench writes every location it reads.

## 5. Error handling

An out-of-range layer value is rejected: no bank is selected and no read-valid response is produced. The default layer width can represent only layers 0 and 1.

## 6. Non-functional properties not yet specified

No physical limits are asserted for:
- access time or clock frequency;
- read/write voltage, current, pulse width or energy;
- retention or endurance;
- bit error rate;
- cell area or bits/mm²;
- thermal limits or fabrication yield.

These require a selected RRAM process/device, compact model, parasitic extraction and measured silicon.
