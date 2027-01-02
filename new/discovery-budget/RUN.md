# Executable six-turn witness

[Image](evidence/packed.bin) · [Little-endian reader](../discovery-internal/dispatch.h) · [Image hashes](evidence/images.sha256) · [Transfer proof](../discovery-internal/SIGN.md)

Use the historical 1, 2, 4, 8, 16, 32, 64, 128 actuator order and historical ten positive reader slots. Preserve one 12-byte actors::State per device. Controller::run updates the physical slot mapping and the reference signs and returns the signed bank ID. Callbacks take zero-based indices. read returns 0 for negative, 1 for absence or 2 for positive. move turns all ten reader slots together. There is no preloaded privileged frame or hidden reset.

The [existing compiler with new caps](deploy.sh) builds 77 templates including the cold start. The binary is 1,623,608 bytes with decoder versus 984,280 on the previous policy. [Physical simulation](evidence/physical.log) checks 77 × 48 × 4,320 trials under varied reader order and orientation, including redundant symmetry presentations. Dropping incoming orientations corrupts 14,909,216 simulated identities. A chain of 200,000 trials also passes. The [paired test](evidence/sample.log) uses the same 500,000 IDs with both controllers.

[Exact stationary accounting](study.py) finds all 76 warm types recurrent. The sixth turn occurs on **1.1263063%** of warm trials. It appears at 12 through 18 readings. Warm cap equality occurs on 0.4803544% of trials. The former worst cap of 19 reads and five moves is never summed with six moves on a single warm run. The new limiting distribution uses two turns on 49.9398% of trials. The improvement comes from the distribution of the entire stream, including which starts remain feasible.
