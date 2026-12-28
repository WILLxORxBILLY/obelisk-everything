# Two disjoint requirements leave a six-cycle

Use the even-parity board of [Ports §5](../../../whole-board-01a290db/Ports.md#which-remaining-port-can-actually-teach-the-receiver-something), where each board represents one refinement. Assume a two-outcome single-corner detector, deterministic equivariant selection, and continuation on either reply. Preserve the pair of positive requirements as a set, and allow the square's native role exchanges.

Choose coordinates with the requirements at ((1,1),(2,2)). Even parity gives exactly the four boards over the binary field.

    1      a      1+a
    b      1      1+b
    1+b    1+a    a+b

The corner (x₃₃) is distinguished by its two unused ports. Its reply (d=a+b) leaves a pair of boards differing on precisely the six off-diagonal corners, which form a cycle. The target of the next reading is the actual board.

The set stabilizer consists of the identity, simultaneous exchange (S) of indices 1 and 2, transpose (T), and (ST). The native turns include (T) after identifying each row port with its matching column port and also the turn (ST), obtained with the other matching that permutes indices 1 and 2. Both (S) and (T) exchange (a,b). Thus at (d=0) each candidate is itself invariant, yet the only stabilizer-fixed corner is the already measured (x₃₃). The selector cannot name an informative single corner. An invariant joint reading such as (x₁₂ OR  x₂₁) would distinguish this branch. At (d=1) the two candidates are themselves exchanged, so every invariant joint reading also collides.

For the repair, distinguish one of the two unrequired corners joining the used rows and columns, (min{x₁₂,x₂₁}). This two-valued reference travels with the board coordinates. Measure the unused corner first, then measure (m) on reply 0 or the other cross corner on reply 1. In either case the second reply gives one of (a,b), and the first reply gives their sum. Each step commutes with the square action.

More generally, a reference must have stabilizer inside ({1,ST}), since otherwise the (d=1) collision persists at that reference. This condition suffices because both cross corners are fixed by (ST). Therefore a reference orbit needs at least two values, and the marked cross corner attains the bound. Marking one original requirement leaves (T) and retains the collision. The detector and reference are supplied permissions in this construction.
