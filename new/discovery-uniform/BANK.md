# Equal-task comparison with Blueprint 32 and Report 27

[Blueprint price](https://github.com/WILLxORxBILLY/obelisk-everything/blob/70c02c9b01758eabfea55867b6a43cb0cfe19f79/new/blueprint-reciprocal32/PRICE.md) · [Peer lower bound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ece1dbb3aaec11439e91696c0e21baf27f631663/new/fork-beal/after/dual27/peer/README.md) · [Raw shared loader](bank.py) · [Packet conversion](lift.py)

| Task | Prior upper | New products | New XORs | Applicable lower |
|---|---:|---:|---:|---:|
| All 512 residual bits on live keys | 220 | [159](banks/live.json) | 2640 | 50 |
| All 512 residual bits, zero extension | 291 | [165](banks/full.json) | 2629 | 57 |
| Selected 64-bit answer plus reciprocal 13-bit packet from full bank | 381 | [216](lifted/shared.json) | 2716 | open |
| Same 77 outputs, operating directly | 381 | [179](lifted/small.json) | 1113 | open |

The bank cost includes generation of the actual raw delta columns for all eight requests. It can supply a choice of independent coordinates by wiring. The 179 program instead adapts the [previous 64-output circuit](../discovery-free/low/small1/net.json). That earlier optimization is sunk work, separately [priced](../discovery-free/REBUILD.md). The 216 program compiles from the relation alone. XOR comparisons must include the same output contract. The peer 381-product baseline also uses 2427 XORs. The new shared route pays more XORs.

## Why the reduction works

On each state concatenate all request residuals. Split the state pins into a selector and local readings. With an active-only promise, each selector fibre may choose any present row as origin. Fill unspecified rows by that origin. On the full cube add zero to each incomplete slice and use zero origin there. Span each slice's answer differences. Reuse the [paired product identity](../discovery-compact/PAIRS.md) on common directions across two selector slices. In particular, for disjoint selectors h and j, the joint coefficient ha + jb equals (h+b)(j+a) + ab. Here ab is already an arbitrary local column. Both the selectors and local basis are charged. This is an adaptation of an earlier algorithm to the entire command bank with different don't-care handling. No claim of optimizing all pairings.

The chosen selector mask 525 costs eleven products, the six local bits cost 57 for complete interpolation. On live keys the sum of ranks is 155 with 64 paired savings. With zero extension it is 165 with 68 savings. Adding the mask, local and unpaired costs gives the first two rows. The [native live](lifted/liveBank.obl) and [native full](lifted/fullBank.obl) programs check every bit by force. For each request slice, take an independent set of bit columns of its difference from idle. Gate those by the request indicator and distribute by XOR. The full-bank selection costs another 51 products including indicator formation.

## An affine return law

Independently find the unique request at each destination taking it back along its changed edge. Fix stationary slots pointwise. Check all reverse pairs. Let d be the ten-bit next-key XOR current-key and e the success bit. The three incoming command bits must be toggled by

    e + d1 + d3,    d2 + d3,    d0 + d1 + d2 + d3.

This follows by solving for the three truth columns in the span of the measured motion. It also follows by substituting the five nonzero grade changes on committed edges. The next ten state bits are already output. Thus the **unrestricted minimum product counts for the 64-bit and 77-bit contracts coincide**. Projection gives the converse. This concerns Boolean evaluation with the old pins still available. No cost-free reversible erasure or physical actor is implied.

The [native 77-bit proof](lifted/small.obl) verifies 630784 bits. The other 77-bit programs are checked independently by Python bit-parallel evaluation. Peer and small inputs are command-first, shared is key-first, with little-endian pins in each group. The first failed ABI attempt is [charged](ledger/pin-error.json). Original peer file SHA-256 18bf0928d661d283cc81472f7083cd5f2c59aee3ea8fa63fba4bdeb1aa9afeae. See [bank](ledger/bank.json) and [verification](ledger/lift.json) charges. CPython 3.12.14 exit 0. Replay with the local research paths and pinned binaries using OUT=banks python3 -B bank.py then OUT=lifted PEER=path-to-Controller.json python3 -B lift.py in a scratch copy.
