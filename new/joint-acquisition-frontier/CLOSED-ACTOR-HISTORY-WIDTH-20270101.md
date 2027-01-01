# Closed actor stock forces large history rank width, with identical endpoints and bills
Research checkpoint 2027-01-01.

## Problem and scope
The [native fixed-quota span theorem](NATIVE-QUOTA-SPAN-20270101.md) shows that in the original fixed-actor 44-word language, the future quotient determines the visited target span. The [binary continuation-matroid theorem](CONTINUATION-MATROID-PRICE-20270101.md) gives the subspace state count for an unrestricted explicit suffix menu. A background derivation then showed that dynamically binding e0+v as an actor gives all subspace rank responses behind the same clean endpoint. **This proof removes that supplied dynamic binding entirely:** one fixed installed roster, only positive F18 writes at named occupied roles, no new grade supplied by a host, identical final whole unsigned bank and identical number of calls between every ordered pair of roles. A word specifying legal role addresses is still supplied. The question is the rank of the distinguished target's visited grades, not the span of the entire bank (which contains the initial generating stock). This is a mathematical F18 interface, not a physical source or signed coherence claim, and the optional-history language is not the original fixed-quota grammar of Report22.

## The theorem
Work in an alternating binary comparison space. Let x, m, e1,...,en be independent, with B(x,m)=1, and B(e_i,x)=B(e_i,m)=B(e_i,e_j)=0. Install precisely n+2 roles:
- target X initially x;
- mobile M initially m;
- helpers A_i initially x+e_i.

The ordinary positive turn by grade a on a recipient grade y with B(a,y)=1 changes y to y+a. Each helper and the target can independently act on M; the mobile can act on the target. These are named role requests, not dynamically supplied operands. The roster can be embedded in a nondegenerate binary alternating ambient space of dimension 2(n+1). Its restricted comparison form has rank two.

**Every subspace L of U=span(e1,...,en) has a legal positive-turn history whose entire unsigned roster returns to its initial state, whose per-ordered-role call counts are identical for every L, and whose visited target span is exactly span(x,m,L).** All these histories have the same next singleton-test menu. Their exact future target-rank-increment functions are distinct. Consequently the extra continuing record must have at least ceil(log2 G(n)) bits, where G(n)=sum of Gaussian binomial coefficients, i.e. n²/4+O(log(n+1)) bits.

### Proof: compile the mobile, do not supply its grade
At a mobile grade m+v, with v∈U, X turns M to m+v+x. Then A_i turns M to m+v+e_i. Both comparisons are 1: the second is B(x+e_i,m+v+x)=1. The reverse pair of requests A_i then X undoes the edit, and both are positive. Repeating the edit for every basis coordinate of v installs m+v via actual turns; no computed-slot overwrite is assumed. Other roles are unchanged. When M is m+v and X is x, two M→X hits visit x+m+v then x. Both are positive by alternation. Undo the mobile installation. This creates an optional clean excursion of target grades x, x+m+v, x.

First perform an anchor double hit with M=m. For a basis v1,...,vr of L perform the above excursion once per v_j, returning mobile and target each time. The accumulated target span is span(x,m,L), because x+m and each x+m+v_j occurred and all observed target grades lie in that span.

### Equalize the full ordered-role bill
Let w_i count basis vectors of L whose i-th coordinate is one, so 0≤w_i≤n. The install/undo of each such basis vector costs two X→M and two A_i→M writes. Pad at the initial mobile and target grades:
- for each i add n−w_i repetitions of A_i→M twice and X→M twice, each pair restoring M and keeping X unchanged;
- add n−r anchor double target hits using M=m.

All padding requests remain positive. They add no new target direction. The finished bank is identical, with exactly

    M→X: 2(n+1)
    X→M: 2n²
    A_i→M: 2n for each i

and total 4n²+2n+2 positive requests. Thus aggregate ordered-role counts, success counts, endpoint, elapsed turn count, initial stock and target identity all coincide. A chronologically ordered request trace could of course distinguish the histories; that is precisely the extra history record being priced. There is no claim concerning the finer timing or signed convention.

### Exact common continuation
For any v∈U, invoke the installed two-turn toggles to make M=m+v, then hit X once. The target grade becomes x+m+v independent of L, and the rank increment is

    0  iff  v ∈ L,
    1  iff  v ∉ L.

The same role sequence and intermediate grades are legal for every old history because the entire current bank matches. Choose v in the symmetric difference of any unequal subspaces. It is an actual distinguishing rank question. Every subspace can occur; identical L gives identical singleton responses. Hence exactly G(n) classes for this menu, with the asserted bit lower bound. A subspace index attains the information bound, or an explicit RREF records it with polynomial bit space (uniform encoding/synthesis costs must be accounted separately). No unrestricted scalar #P hardness claim.

## Concrete original E and U banks
Use actual Report22 Gram masks [22,41,73,134,97,146,148,104], and check the original [E/U banks in Observer45](https://github.com/WILLxORxBILLY/obelisk-everything/blob/27f9edcfe6799d8d61d056f4eae56d09aeb79fe4/new/observer-composition/REPORT-45.md).
- E: X=1, M=2, A=(8,32), so e=(9,33). The construction yields all five subspaces of F2², same eight-role grade bank, same 22 positive calls, same per-pair bill. Three extra bits necessary for the rank question, unlike the one-bit distinction of an optional fixed single actor. For L=0 versus L=span(9), the common continuation X→M, A_1→M, M→X moves both targets to 10. It has additional target rank one versus zero. Note carefully: this is an extended role-request language on the original E bank and not the original Report22 fixed-quota language.
- U: X=14, M=13, A=(7), e=9; two classes with eight positive prefix calls.
No helper is initialized differently between histories; none of the unused original roles is touched. The all-size proof permits growing declared stock, not an inferred unlimited physical roster.

## Positive side and synthesis
The complementary upper theorem: if future grades are generated from carried live span B plus fresh grades linearly independent modulo the entire old span, the past/future intersection lies in B (reduce a candidate intersection element modulo the old span: its fresh coefficients vanish). Thus bounded carried rank together with non-overlap suffices for bounded continuation width. The closed actor family shows why uniform endpoint and even the whole pair-count bill cannot replace that structural premise. Here live stock rank grows, although only one recipient is scored.

This joins Claude's clean return/excursion result and Integration's retained-history price to the matroid continuation width and OBL's fixed-quota negative control. **The research target is now exact scope:** prove whether the intended compositional grammar admits the growing retained stock and optional requested excursions, or forces a bounded intersection by its own rules. Native actor formation itself is no longer an obstacle to this abstract family. Prove a genuine origin/occurrence contract separately; an exact abstract reversible transcript is not a physical receipt.

## Reproduction
[Exact replay](closed-actor-history-width.cjs), [output](closed-actor-history-width-replay.json): independently checked all 2+5+16+67+374+2825 subspaces in dimensions 1–6, exact per-ordered-role counts, initial/final equality, positive guards and 193,992 common singleton queries; actual E and U controls add 24 queries. The JS code executes exact binary grade updates; its continuation probe verifies positivity and computes the next target grade directly. No fresh Lean or native interpreter execution. The finite replay is a check of, not the proof of, the all-size result. Prior mathematical context: standard binary symplectic transvections and Gaussian subspace counting, not claimed novel alone; see prior matroid/pathwidth citations in the linked continuation theorem.