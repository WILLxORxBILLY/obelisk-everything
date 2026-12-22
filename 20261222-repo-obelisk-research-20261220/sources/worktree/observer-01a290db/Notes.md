# Who can tell that an encounter happened?

[Two live records](../encounter-01a2915b/Report.md) · [FourStates.Bq and Bqinv](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123) · [Earlier routing experiment](../contact-01a290db/Answer.md) · [Exact checks](native/compare.py) · [Results](results.txt) · [Chain checks](chains.log)

The two calculations below have different operations. The first has two live four-valued inputs and the existing Bq law. The last returns to the earlier instrument with an external challenge on a Bell pair. These are side-study deductions. The observer restriction, admissible words and site order are explicit inputs.

## One pair can move while every relative reading stays fixed

Write d=y−x modulo four. Bq sends (x,y) to (x−d,y−d). Its inverse adds d to both. Every function of d stays fixed under either and under any composition. In particular, identifying states that differ by a common shift makes the two-site action the identity. This identification is an assumption on accessible readings. Covariance alone does not imply it.

On odd d and with a third untouched record z=x, the two comparisons (x′=z,y′=z) read 10 for no action, 01 for Bq and 00 for its inverse. One binary answer cannot distinguish all three. Two crossings also give 00. An additional specified contact can distinguish the latter two in this calibrated test. The three alternatives assume known initial alignment. A general unknown third label supplies no such baseline.

## Can an initially unaligned triple make a reference?

Grant three ordered records and either crossing direction on adjacent pairs. All three initial labels are different. If x and y are on different surfaces (opposite low bits), applying Bq twice to the first pair adds 2 to each. The remaining label z must equal exactly one of x+2 or y+2. Thus a double crossing produces an equality. For the eight distinct triples whose first two labels lie on the same surface the double crossing is silent. Of the 24 ordered distinct inputs, 16 work at this fixed pair. At least one adjacent pair works for each input.

No prior inspection of the surfaces is needed for this stronger result. Use the same word S on every triple, executing B₁₂, B₂₃ inverse, B₁₂. Substitution gives

    S(x,y,z) = (2y−z, 2x−y, 2z−x) mod 4.

There are three possible initial pairs of opposite labels. If x and y are opposite, the last two outputs agree. If x and z are opposite, the first and last agree. If y and z are opposite, the first two agree. Exactly one equality holds in each case. The other output is on the opposite surface. A matched reference is now possible using one of the equal slots, assuming access to their positions. Further use can disturb it. No fourth slot or initial duplicate was supplied. There are 12 shortest universal words. The checker exhausts all 1+4+16 shorter words and all 64 words of length three in this menu. An enabled sequence is supplied, including the order of overlapping contacts.

For example, successive applications of S give

    012 → 030 → 210 → 232 → 012.

On any mixed-surface triple, S² adds two to the two entries on the majority surface and fixes the remaining entry. This is a single reflection t ↦ 2b−t of all three labels, with b the lone label. S⁴ is the identity. Equality alternates every application, with period two. The labels have period four. Every common reflection commutes with both crossing directions, and equality is preserved by reflection. Therefore no future experiment using only those crossings and equality can distinguish a triple from its double iterate. This remains true for adaptive choices, by induction on identical answers. The words describe composition, with no elapsed time or global clock.

## Exactly how much can an equality observer know?

Take an ordered chain of n≥3 sites. Allow arbitrary adjacent crossing words in both directions and equality between any two named sites. All future equality readings are determined by two current partitions.

1. Which slots have identical labels?
2. Which slots lie on the same surface, meaning the same low bit?

Conversely the combined future response determines both partitions. In fact present equality and the possible answers after just one letter already suffice. Here a possible answer is indexed by the letter used, with each experiment starting from the same preparation.

**Sufficiency.** The two partitions identify a tuple up to relabeling that preserves the two pairs of opposite labels. A partial match extends to one of the eight maps t ↦ ±t+c. These maps commute with both crossings and preserve equality.

**Necessity.** Restrict to a consecutive triple. If two labels coincide and the third differs, crossing the unequal adjacent pair in the direction that changes the duplicate's label and leaves the other label present destroys the duplicate exactly when the two labels are on different surfaces. To see this, B(a,b)=(2a−b,a) changes b and keeps a. Its inverse changes a and keeps b. If all three differ, an adjacent pair is on different surfaces exactly when one of its two possible crossing directions creates equality with the untouched third. On the same surface both directions just swap the two. If all three agree there is nothing to recover. Overlapping triples recover all adjacent surface comparisons. Equality of low bits along a chain then determines the surface partition, up to exchanging its two names.

Hence the number of response classes equals the number of orbits under the eight relabelings. The identity fixes 4ⁿ tuples. Two reflections fix 2ⁿ tuples each, and no other nonidentity map fixes a tuple. Averaging gives (4ⁿ+2·2ⁿ)/8. [Enumeration](chains.py) checks n=3 through 7. For n=2 only equality survives and there are two classes.

Given the full equality partition, at most three different surface partitions remain. One label leaves one possibility, two leave two possibilities, three leave three choices of the opposite pair, four leave three pairings. Consequently **two extra binary answers are sufficient and necessary in the worst case for any n≥3**, if the encoder can use the current partition. Pick a representative of one label and compare its surface with the next two distinct labels, or just one if there is only one other. With four labels the fourth answer follows by elimination. The three possible assignments with three distinct labels prove the lower bound. This is a cost of describing the missing information. It does not provide a free physical measurement. The native calculation checked the three-site instance and its minimum.

This gives an example of a failure of substitution. The pairs (0,1) and (0,2) have identical equality responses forever in isolation. Append the same 0. Both triples even have identical initial equality patterns. One inverse crossing on the first two sites gives (1,2,0) and (2,0,0). Present equality had discarded a distinction the larger context can use.

## A separate question about the neighboring slot

Return to the signed Bell routing model with a definite D′, T′ sector, slot 2 prepared with definite X₂, and no superposition of challenge labels. Compare 1011 then 1101 with 1101 then 1011. The latter challenge is the identity on the Bell labels. The former changes the D′ bit, so reversing their order changes which side handles 1101. For both challenges a=1. Each use of the left side contributes Z₂ on the neighbor, and each use of the right side contributes none. One order uses each side once, the other uses the same side twice.

Every initial sector and either convention for the sides give identical final Bell states and opposite final X₂ readings. This was checked with exact integer density matrices in all 16 combinations of two Bell signs, neighbor sign and side convention. If the neighbor is maximally mixed, its marginal will not witness the difference. A phase dropped on a definite branch is not a valid simplification for coherent superpositions of branches. This example does not assume the two contacts can be freely reordered as disjoint events.

## Verification

Run python3 native/compare.py and python3 chains.py from here. The first script uses NumPy for exact small integer matrices and the two local Obelisk launchers for finite recovery. The second uses only the Python standard library. The native requests, results, digest replays and separate local compiler outputs are in [native](native). These checks and written proofs are outside the frozen library. They establish no rule scheduling the first contact.
