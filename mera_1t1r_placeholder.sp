* MERA 1T1R topology placeholder — NOT A RUNNABLE DEVICE MODEL.
* Do not use these node labels as a foundry-qualified schematic.
*
* BL -- RRAM_DEVICE -- drain(MN_ACCESS)
* WL ----------------- gate(MN_ACCESS)
* SL ----------------- source(MN_ACCESS)
*
* Missing by design:
* - RRAM compact model and model parameters
* - CMOS PDK model include
* - bias/pulse specifications
* - parasitic interconnect model
* - process/voltage/temperature corners
*
* The RRAM device and access transistor must be instantiated using
* technology-qualified models before transient simulation.
.end
