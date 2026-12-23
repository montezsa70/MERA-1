# MERA Gen-1 Engineering Prototype v0.3

**Purpose:** executable RTL reference model for a two-tier, binary-memory controller.
**Status:** pre-silicon behavioural prototype. This is not an RRAM macro, transistor schematic, foundry-ready design, or performance claim.

## Locked design choices

- Logical storage: binary words
- Intended physical storage research: RRAM
- Integration research direction: monolithic 3D
- Controller prototype: synthesizable-style SystemVerilog
- Default configuration: 2 layers × 256 words/layer × 32 bits/word
- Addressing: 8-bit word address within each layer
- Interface: one request at a time; synchronous request acceptance
- Read response: valid during the cycle immediately after the accepting rising edge
- Writes: accepted on rising clock edge; no read response
- Reset: synchronous active-high reset
- Storage initialization: none in synthesizable RTL; contents are undefined until written

## Important physical-design boundary

The RTL models the digital controller contract. `mera_bank_model.sv` uses a behavioural array so that the architecture can be tested before a real memory macro exists. It does **not** model RRAM resistance, analog sensing, set/reset pulses, retention, endurance, sneak paths, or monolithic 3D fabrication.

Those require a separately characterized RRAM compact model and transistor-level SPICE netlists. Do not interpret the behavioural array as a fabricated memory cell.

## Project structure

```text
MERA_v0_3/
├── README.md
├── SPECIFICATION.md
├── Makefile
├── rtl/
│   ├── mera_bank_model.sv
│   └── mera_stack_model.sv
├── tb/
│   └── mera_stack_tb.sv
├── spice/
│   ├── README.md
│   └── mera_1t1r_placeholder.sp
└── docs/
    └── verification_plan.md
```

## Run the RTL test

Requires Icarus Verilog (`iverilog` and `vvp`).

```bash
make test
```

Expected final output:

```text
PASS: MERA stack tests completed
```

If Icarus Verilog is unavailable, install it and rerun. The Makefile does not silently claim success if compilation fails.

## Interface example

A request is accepted when `req` is high at a rising edge and `reset` is low.

- `we=1`: write `wdata` to `layer, addr`.
- `we=0`: read `layer, addr`; `rvalid` is asserted for one cycle and `rdata` is valid.
- `busy` is asserted during the one-cycle response interval.
- Requests presented while `busy=1` are ignored. The requester must wait for `busy=0`.

This is a deliberately simple single-request interface for v0.3. It is not yet a pipelined or multi-port controller.

## Next engineering gate

Before any transistor-level or fabrication claims:
1. Pass RTL tests.
2. Add assertions/formal checks for address and layer isolation.
3. Replace behavioural storage with a technology-specific memory macro interface.
4. Characterize an actual RRAM device and obtain its compact model.
5. Simulate 1T1R read/write circuits and array parasitics in SPICE.
6. Compare 1T1R, 1T2R and 1T4R with realistic selector and routing overhead.
