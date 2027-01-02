# Returning each signed reader to its own slot

[Actor table](signed_table.py) · [Exact join](signed.cpp) · [Result](evidence/signed.log) · [18-turn construction](slot18.py)

Require the original **ordered signed** frame at the end. Use positive native actors. The inverse maps used in the search traverse a specified positive program backwards. They are never offered as free instructions in the forward program.

| Turn budget | Least readings |
|---:|---:|
| 0–11 | Impossible |
| 12–13 | 48 |
| 14–17 | 40 |
| 18 or more | 38 |

The [set-return bound](HOME.md) excludes budgets up to eleven. An odd number of charged turns cannot give identity on the grades. Every one of the eight grade transvections exchanges the two classes of maximal singular spaces. This is checked on all 270 supports. Returning all ten readers fixes a spanning set, hence all grades and supports. Thus only twelve, fourteen and sixteen require an exhaustive test before the 18-turn upper witness.

## Restore both halves

A reader carries grade v and sign s. Under positive actor a the grade becomes T(a,v) and the sign changes by B(a,v) times the ordered crossing parity of a with v. The inverse adds another B(a,v) to the sign because q(a)=1. [Checker](signed.cpp) verifies inverse composition on all 512 signed grades for all eight actors.

For length 2h, enumerate **every** word of length h in both directions, including moves stationary on unordered chart sets. Match the ten ordered signed grades exactly at the midpoint using a 90-bit key. Retain one representative per identical signed endpoint and identical exposed set in each half. These are sufficient statistics for both gluing and deciding which fixed records can be kept. Join every compatible pair. Test the 4,050 sign differences on the union, and apply minimum repair to every surviving representative. [The digest](evidence/loops.sha256) commits to all emitted words in their deterministic order.

| Length | Distinct entries per direction | Joined pairs | Successful joined pairs |
|---:|---:|---:|---:|
| 12 | 80,415 | 118,313 | 8 |
| 14 | 526,853 | 1,898,411 | 1,808 |
| 16 | 3,467,399 | 37,020,720 | 89,268 |

[12 repairs](evidence/slot12.log) · [14 repairs](evidence/slot14.log) · [16 repairs](evidence/slot16.log)

## A two-turn sign correction

Search the 16-step chart-return witnesses, inserting two identical consecutive turns at every gap and trying each actor. On grades this is identity. On signs it adds the linear functional B(a,·) at that gap. Thus all prior grade availability survives. The first successful signed correction occurs on trial 5,951. The resulting word is `667473070174606013` in zero-based actor indices. [Minimum repair](evidence/slot18.log) keeps 38 readings. No search at length 18 is required for the lower bound.

The signed price frontier has three supported points. With positive scalar price r and per-turn price t, (12,48) wins when t > 4r, (14,40) when r/2 < t < 4r, and (18,38) when t < r/2. Adjacent choices tie at the corresponding boundaries. These results concern the fixed signed lift and exact reference. A pure relabeling or costless frame correction changes the contract.
