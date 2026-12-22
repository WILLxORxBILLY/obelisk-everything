# The last invisible direction

**At ten bins a single reading sees 10 combinations of 110 signed site amounts. Eleven more orders of measurement leave exactly one invisible direction. Order 12 recovers it.** At every size from 2 through 25 the same count holds with last order `n+2`. This is an exact statement about the specified linear model. The data are the powers `R L^k v`, including order zero. For continuous dynamics `v′ = L v` these are successive derivatives at one time. No result here promises recovery from that many arbitrary time samples or stable inversion under noise.

## What changed

At commit `996aee5510195f25c271736a74e0aa4a9e0d9e0d` on `claude/track-t-s2-n7`, the branch has Lean source for disjoint nonzero spectra of the two sheets and consequent observability through size 10. `KrylovPBHCertTen.lean` lines 7090–7100 give the two statements at ten. The older status text at `OPEN.md` lines 2113–2127 and `engine/arena/certs/s2/REPORT.md` lines 1–31 predates these modules. The numerical range of the sheet check was already 2–25. The change is in the proof artifacts. Our checks below independently test their arithmetic and the sharper finite-order statement. This independent arithmetic check reads source data. For the separate Lean builds and the abstract lower bound see the [follow-up ledger](../Audit.md).

The sealed generator `L = L0 true n` has exchange `g=0`. The two triangles, exterior `0 ≤ j ≤ i < n` and interior `0 ≤ i ≤ j < n`, retain separate diagonal sites. The pooled response `R` at bin `m` is half the sum of the two marginals there. This makes the two sheets hard to distinguish initially. Motion along the radial coordinate has rates `2(i+1)/(2i+1)` outward and `2i/(2i+1)` inward. Motion along depth has unit rate. Only valid neighboring sites participate. Outgoing rates double on a diagonal. Every transfer subtracts at its source what it adds at its destination. Swapping coordinates between sheets therefore preserves the instantaneous reading but generally changes the later response.

## Exact counts and optimality

Let `N = n(n+1)` and stack the blocks `R, RL, …, RL^k`. For every integer `2 ≤ n ≤ 25` the rank is

    min(N, n + k(n−1)).

Summing the n sensor rows gives total amount. Since transport conserves it, every positive-order block has row sum zero. Thus the displayed formula is an upper bound for all n. At `k=n+1` it gives `N−1`. Even the best use of these consecutive powers must leave something unseen. A modular elimination reaches the upper bound at every order through `k=n+2`, after which rank cannot increase. This proves optimality for each checked size. The all-size equality remains open here.

| n | sites | rank through n+1 | rank through n+2 | last power | full minor mod 1,000,003 | full minor mod 1,000,033 |
|---|---|---|---|---|---|---|
| 10 | 110 | 109 | 110 | 12 | 974668 | 29133 |
| 25 | 650 | 649 | 650 | 27 | 601381 | 139721 |

**Why modular arithmetic suffices.** We use `2R` to clear the sensor half. All possible denominators of the generator are odd integers at most 49. The two listed primes are checked by trial division. Neither divides any denominator, including denominators arising under products. A nonzero modular minor therefore lifts to a nonzero rational minor, giving the same lower bound over the reals and complexes. The conservation bound supplies the opposite inequality. A failed modular minor alone would be inconclusive.

## Two independent checks of the sheet argument

1. **One auxiliary row.** Each sheet's characteristic polynomial has a zero factor by conservation. Write them as `x f_E` and `x f_I`. If a nonzero complex eigenvalue were shared, `h = lcm(f_E,f_I)` over the complexes would have degree at most `N−3`. Cayley–Hamilton would give `L h(L) = 0` on both blocks. For any row w, the `N−2` rows `wL, …, wL^(N−2)` would then be dependent. The saved minors show independence at every checked size. This directly excludes any shared nonzero eigenvalue. The auxiliary row is a mathematical witness, separate from the pooled sensor.

2. **Branch integer data.** `packed.py` decodes 15,592 polynomial entries in the six modules `KrylovPBHCertFive` through `Ten` and verifies all 400 matrix rows coefficient by coefficient over the integers. On each sheet it checks `A(z) P(z) = z f(z) I` for the doubled density pencil `P`. If a nonzero eigenvalue z makes P singular, multiplying a null vector shows `f(z)=0`. Each size also passes a polynomial identity `S f_E + T f_I = c` with a nonzero integer c, excluding shared roots. At ten, each sheet has 55 cells and degree 54 after the zero factor is removed. The integer c has 4,000 decimal digits.

For the branch's inference to observability, each sheet separately has no unseen eigenvector. Disjoint nonzero spectra preclude cancellation between sheets at a nonzero eigenvalue. A separate kernel argument handles zero. Any nonzero space invisible under every power would be invariant under L and would contain a complex eigenvector. The direct pooled rank test establishes the conclusion at the listed sizes without needing these intermediate lemmas.

## Replay and sources

Run `sh replay.sh` from this folder with a C++17 compiler. It recomputes both rank tables and all 96 determinant witnesses. To check the exact source hashes and integer certificates as well, run `sh replay.sh /path/to/local/git/repository` with Python 3 and a repository containing the pinned commit. Both modes use only local files. The full replay passed.

- [Definitions and source hashes](sources.tsv) include paths, line pointers and Git blob IDs. In `core/Obelisk/Readings/ProductChannel.lean` see lines 62–68, 311–325 and 520–591. In `ObeliskV6/Analysis/KrylovPBH.lean` see lines 49–77, 421–425, 517–619. In `KrylovPBHCert.lean` see lines 70–77, 252–296 and 350–364.
- [Verifier](verify.cpp), [first prime](rank.tsv), [second prime](rank2.tsv), [integer checker](packed.py), [certificate ledger](certificates.tsv).
- [Minor selections for 1,000,003](minors-1000003.tsv) and [for 1,000,033](minors-1000033.tsv) give the exact row and column order used for each determinant. All indices start at zero. Columns are valid sites in lexicographic order on `(sheet,i,j)` with exterior first. Pooled row `kn+m` means row m of `2R L^k`. Orbit row j means `wL^(j+1)`, with `w_i = 17·48271^(i+1) mod p` for the prime p in that record.
