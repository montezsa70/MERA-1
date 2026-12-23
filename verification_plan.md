# MERA v0.3 Verification Plan

## RTL tests included
- Write and read back a word in layer 0.
- Write and read back a different value at the same address in layer 1.
- Confirm layer isolation.
- Confirm address isolation.
- Confirm read-valid deasserts after the response.

## Required additional tests before v0.4
- Reset during idle and reset around a request boundary.
- All-zero and all-one data patterns.
- Walking-one and walking-zero patterns.
- Every address in each layer.
- Back-to-back writes.
- Read-after-write.
- Requests while busy (confirm ignored).
- Invalid layer selection for configurations with spare layer encodings.
- Parameter checks for legal configurations.
- Randomised reference-model comparison.
- Assertions for one-hot bank selection and response timing.

## Electrical tests not covered by RTL
- RRAM state switching and variability.
- Read current margin and sense-amplifier offset.
- Half-select and unselected-cell disturb.
- Wordline/bitline parasitic RC.
- Retention, endurance and temperature.
- Layer-to-layer coupling and thermal limits.

## Acceptance
RTL passes only when the simulator compiles the design and the testbench prints:
`PASS: MERA stack tests completed`

A passing RTL test is not evidence that a physical RRAM device or monolithic 3D process works.
