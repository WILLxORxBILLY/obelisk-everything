# Two readings during an encounter

[Lean](During.lean) · [Replay](during.sh) · [Receipt](during.log) · [v7 criterion](../../obelisk-v7/research/v7/topological-twist/Privilege.md)

One fixed transport assignment can realize both word comparisons. The only change is which of two contacts lands first. This is an implementation with a supplied schedule in the persistent quaternion model. The two-field table alone leaves the allowed schedules, the history update and the detector unspecified.

## A circuit with a single change of order

Use the strict mixed instruction in [Permissions](Permissions.md). Sources are on opposite sides and the destination is distinct. Use left source B, right source A and one visibly idle borrowed register on each side, e and d. Their hidden bits are arbitrary. The transport output p starts anywhere. Each command supplies an active mixed result on read-only command ports. The command word is also the input to the unchanged history machine. The transport output is separate from that record.

1. For each command write its result to p and write F(B,A) = C to each of e,d.
2. Write F(e,d) into p. Let the contacts F(B,d) and F(e,A) write into p in whichever order occurs.
3. Undo each pair of scratch writes by three more pairs. Every repeated write has fourth power identity. The preset program for n commands costs 9n + 3 writes including the command writes on p.

On even length both scratch labels are idle. All three contacts are silent. On odd length both labels are C. The resulting chronological sequence is C,A,B or C,B,A. Nothing tests the hidden signs, compares a count, or changes the detector. The two scratch registers return exactly and sources are read-only. This is five field registers including two fixed sources and the output, plus the command interface. The proof does not cover arbitrary nonidle scratch or a physical scheduler.

The batch protocol uses the input length in the prescribed cleanup schedule. A streaming alternative runs the one-command block for each command, 12 writes per command, restoring scratch before the next command. It needs the same contact order at each block to implement one consistent reading. The batch protocol uses the order once. Neither protocol derives the order of arrivals.

## Actual transport

In v7 products AB act B first. The detector keeps the visible label and high hidden bit in the fixed eight-class coordinates of ClosureMemory.H. A,B,C have labels 1,4,5. The two triangles contribute 0 (identity) or 2 (central minus sign). Thus one schedule gives the ordinary result and the other multiplies it by the central sign once per odd word. A common unconditional triangle would cancel out of every comparison, as fixedTail verifies.

| Chronological contacts on odd input | C equals AB | C equals BA |
| --- | --- | --- |
| C,A,B | yes | no |
| C,B,A | no | yes |

During.clean checks all six port presentations. During.restored and test compare the two schedules on identical ports. During.exactResult proves the all-word law with any start. During.oneKit uses v7's realizations theorem to represent both results by one legal kit on the emitted words, given Table A H. During.readings identifies the effective comparisons as legal readings on the same decoration and same machine satisfying Machine.Test. This is equality up to the v7 gauge, without a microscopic device for producing rational phases. The code imports the live v7 theorem read-only.

## What the original record must supply

In the reusable four-slot v7 machine, the following are equivalent.

- Command-count parity can be decoded from the endpoint at the given preparation.
- The machine has marked regular quaternion history with an independent binary factor.
- A reversible involution using only the endpoint and a parity bit can clear that bit while leaving the endpoint unchanged.

An odd singleton differs from both even compositions of the other two. This gives all three direct tests and hence regularity by v7 classification. Conversely every generator toggles the independent binary coordinate. For cleanup, invert the reset map on an endpoint with a cleared bit to recover its old bit. Conversely XOR with a parity decoder supplies an involution. That last construction allows arbitrary mathematical decoders. The native circuit avoids this assumption by uncomputing from the command schedule.

During.parityIff, clearIff and repair invoke Obelisk.recovery_iff_constant_on_fibres directly. If regularity fails, two words share an endpoint and differ in parity. Every repair for parity must separate that pair and one additional binary answer suffices. This minimum concerns information for parity, not the number of physical registers. The nonregular witness in v7 Privilege.readings_witness shows why persistence and reuse alone do not force two readings.

Run sh during.sh from this directory. This is a local study outside the v7 registry.
