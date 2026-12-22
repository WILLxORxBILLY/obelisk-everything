# A shared distinction with reversible local access

[Lean](Mutual.lean) · [Enumeration](mutual.py) · [Replay](mutual.log) · [Previous encounter](ENCOUNTER.md)

Fix a nonzero s in a finite nondegenerate alternating binary space. Let H consist of x with B(s,x)=1. Write P(x)=(x,s+x). Each ordered pair sums to s and has mutual comparison one. Both evaluators use the same roles. All pairs of slots x,z in H are admitted. A turn about q sends v to v+B(v,q)q. The schedule and permission to couple the two evaluators are assumptions.

## Acquire a local answer

1. In each pair turn the second charge about the first. This gives (x,s) and (z,s).
2. Turn each second charge about the other pair's first charge. The states become (x,s+z) and (z,s+x). The controllers remain fixed so either order works.
3. Each side tests its own constituents. Both read 1+B(x,z). Equivalently the change from the initial local comparison is B(x,z). The marked pairs may temporarily be silent. Both have aggregate s+x+z. They remain equal in aggregate to each other, though that charge need not be s.
4. Repeat the cross turns and then the local turns. Both exact ordered pairs return. There is no retained outcome register in this protocol.

For fixed z, reversing x to s+x toggles the answer. Reversing z does the same for fixed x. Thus the bit tests each arrangement relative to its partner. An isolated comparison protocol has the constant transcript property proved in Encounter.blind and the accompanying induction. Nothing here identifies an absolute private attribute. In particular simultaneously reversing both leaves the bit unchanged.

## Make the bit a record of an event

Distinguish reading a relation from writing a history. Prepare P(u),P(z) with B(u,z)=0. Either skip a specified coupling or have the second pair expose s by its local turn, turn both constituents of the first pair about that s, then undo the local turn on the second. This latter operation exchanges the first pair's constituents. Both aggregates return to s. Call the occurrence bit e. The ending slots satisfy x=u+e s and B(x,z)=e. The earlier read protocol now reveals e to each side and restores the post-event states.

Every (x,z) arises since u=x+B(x,z)s gives the unique initial slot with the required zero comparison and event. This is an asymmetric optional write followed by a symmetric read. It assumes an initial calibration and permits two histories. It does not derive the occurrence of either or require the second party as the only way to implement the exchange. Without calibration the final bit is the initial bit plus e. In particular skipping the operation at (x,z) and applying it at (s+x,z) give identical final pairs and opposite events.

## What must survive?

Every claim below uses [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) with the event as target. One auxiliary symbol costs zero bits. The calibrated histories are parametrized by their final slots as above.

| Reading | Targets in a fibre | Minimum auxiliary symbols |
|---|---|---|
| Either marked local comparison | One, its complement | 1 |
| Both restored ordered pairs | One, B(x,z) | 1 |
| Either restored ordered pair alone | Both, for every local state | 2 |
| Both final pairs without initial calibration | Both, for every joint state | 2 |

For the local collision fix one slot, vary the other between that same slot and its reversal. The two values are zero and one. One saved event bit attains both two-symbol bounds. Conversely, holding the local state fixed, any surviving record of the partner that supports recovery must separate partners producing opposite bits. The minimum is for one known question. If the partner must summarize its arrangement independently for every possible later counterpart, Encounter.exact_record and Encounter.minimum require all |H| symbols. Neither bound forces persistence of a particular physical individual.

A readable private copy cannot simultaneously require the partner for decoding at the same instant. The two properties occur at different phases. The only surviving record after restoration is relational under the specified boundary. If the two states persist but cannot interact, the information still exists jointly. If either is erased without a replacement, exact recovery from the survivor fails on the full domain.

Run bash check.sh in this directory. Lean proves the local values, restoration, exchange, reachability, joint recovery, local failure and sharp local repair. The uncalibrated example and marked-bit decoding follow algebraically above. Enumeration checks every calibrated event history in dimensions 2,4,6. Equal counts in local fibres imply independence under uniform sampling of these histories only.
