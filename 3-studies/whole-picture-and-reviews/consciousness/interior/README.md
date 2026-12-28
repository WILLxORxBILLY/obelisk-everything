# How much history fits inside a restored evaluator?

[Lean](Interior.lean) · [Exact enumeration](test.py) · [Replay log](check.log) · [Earlier routing model](../feedback/ROUTING.md)

## Identity and access

Work in a finite nondegenerate alternating binary space of dimension d ≥ 2. A positive ordered pair (x,y) has B(x,y)=1. Its evaluator is x+y. Identical answers on every fixed probe are equivalent to identical sums. Keeping the same evaluator permits changes in its constituents. Requiring the identical ordered pair is stronger. The boundary here includes both constituents and their roles. Auxiliary storage means any distinguishable states beyond that boundary, including correlations accessible to a joint readout.

All collision and minimum repair statements below apply [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) directly. For history h, reading R and target D, recovery holds exactly if R(h)=R(k) implies D(h)=D(k). On a fixed readout fibre, different targets must get different auxiliary labels. Conversely, indexing distinct targets separately within each fibre attains the maximum fibre target count, for unrestricted finite coding. A one-symbol alphabet costs zero bits. This is an information bound, not a guarantee of a particular physical gate.

## Same start, two different intermediate evaluators

Take B(a,b)=1, s=a+b. Let L(x,y)=(T_y(x),y) with T_y(x)=x+B(x,y)y. This is an involution. Starting from (a,b), choose L or exchange the roles then use L. The same L repairs both branches.

| Branch | Start | Intermediate | Intermediate sum | Restored | Restored sum |
|---|---|---|---|---|---|
| 0 | (a,b) | (s,b) | a | (a,b) | s |
| 1 | (a,b) | (s,a) | b | (b,a) | s |

Even the exchange can use only turns. Apply left, right, left to a positive pair to exchange it. The two histories are alternatives, not a derivation of spontaneous branching. No persistent branch label is used. With the start fixed the bit determines the entire specified path.

By Obelisk.recovery_iff_constant_on_fibres with target branch and reading restored ordered pair, every fibre is a singleton, so zero extra bits suffice. Reapply L to reconstruct the intermediate state. With reading restored sum, unordered pair or the mutual comparison alone, both branches lie in one fibre. The minimum repair is two symbols, one bit. The order is usable by role-sensitive operations. A device restricted to mutual comparison sees 1 on both. The theorem does not supply an internal naming convention or a conscious observer.

## Exact limits at fixed nonzero origin s

Put H=2^(d−1). There are H restored positive ordered pairs (x,s+x), since B(x,s)=1 selects half the space. Translating by any positive partner of s exchanges the two halves. Every nonzero intermediate sum likewise has H realizations. Consider the previous one-step return domain, the H active r with B(s,r)=1 and optionally r=s. Distinct silent r are outside this domain.

Each row applies Obelisk.recovery_iff_constant_on_fibres to the indicated target and reading. The minimum counts auxiliary symbols including the trivial alphabet.

| Target | Restored reading | Minimum | Fibre argument |
|---|---|---:|---|
| Active r | sum s | H | One constant fibre with H targets. Save r. |
| Active r | ordered pair | 1 | L sends (s,s+r) to (r,s+r). First component recovers r. |
| Active r or idle | sum s | H+1 | One constant fibre. Save r including s. |
| Active r or idle | ordered pair | 2 | H+1 targets in H readings. Reuse any one active output for idle with an idle flag. |
| Every pre-repair ordered pair, including idle cases | ordered pair | H+1 | H(H+1) targets in H readings. Each output has one predecessor per r under the common turn below. |

For the fourth row the flag construction is an encoding bound with a specified idle alternative. It assumes one idle target, not H distinct idle arrangements to preserve. For the last row apply the same turn about r+s to each constituent. It preserves their pairing by bilinearity and alternation. For each r, it exchanges r and s (identity for idle), so induces a bijection between their pair fibres. Saving r and repeating the turn inverts the map. The minimum still holds for any redesigned encoder by counting. The required auxiliary alphabet H+1 costs d fixed-width bits. A controller already holding r may supply it. The result does not force a newly created physical object.

## Arbitrary histories

By Obelisk.recovery_iff_constant_on_fibres, for N distinct histories to be recovered exactly at the same origin, H ordered realizations and K auxiliary symbols permit an unrestricted code iff N ≤ HK. Necessity is injectivity. Sufficiency is any injection into the product. Thus a finite pair cannot preserve arbitrarily many independent path distinctions at fixed identity. Unlimited elapsed time alone does not imply growing N. If all paths are determined by the same recoverable bit, the bit suffices. If exact constituent identity is also fixed, replace H by one.

## Verification scope

Run bash check.sh here. It compiles the read-only v7 Recovery source into local obj with Lean 4.36.0, uses existing dependencies and invokes no Lake build. Interior.fork, active, undo and internal prove the native pair construction. collision, constant_min, capacity, idle_min and full_min prove the abstract fibre and cardinality results. The dimension count and general simultaneous-turn application are derived above in prose. The Python test checks them in dimensions 2, 4 and 6 with the existing charge implementation. The model grants ordered roles and a restoration step. It does not prove preference, valence or compulsory occurrence.
