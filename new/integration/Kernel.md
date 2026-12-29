# The kernel of the action on profiles

## Objects and question

Work over the binary field. Let V be spanned by a finite list of named seeds with connected positive comparison graph. Allow dependencies, repetitions and a degenerate alternating bilinear form B. Write R for its radical, π for projection onto P = V/R. Equivalently π records comparisons with the seeds. Let S start with the seeds and close under adding a pair whose comparison is one. Set H = {h in R | S+h = S}. Use chronological words of seed turns Tₐx = x + B(x,a)a, acting on **every** x in V, including unrestricted sums outside S. We compare whole transformations, allowing different lengths and preparations.

[Orbit.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e47ca4646f9bf6a8bd90a4cf8c014cb293dafe9b/new/report-parity/before/Orbit.lean) supplies two ingredients. Every turn by a member of S is a word in seed turns (conjugate at each positive join). Two elements of S with equal profile differ by an element of H (transport their common difference through the transitive seed action). Its loops theorem allows a word returning **one seed's** profile. It does not require the other profiles to return.

## Simultaneous theorem

Let G be the group generated on V and G₀ its image on P. Then
$$
1 \to \operatorname{Hom}(P,H) \xrightarrow{d\mapsto I+d\pi} G \to G_0 \to 1
$$
is exact. [Integration.kernel_iff](Kernel.lean) proves the characterization in coordinates without choosing a basis.

**Upper bound.** Every word W acts linearly and fixes R pointwise. If it acts trivially on P, W+I factors through P. On every seed its value belongs to H, since W preserves S. The seeds span, so the entire image lies in H. The indicated shears compose by addition since πH = 0.

**Realization.** For any seed a and h in H, both a and a+h belong to S. Their turns can therefore be performed algebraically by seed words. They have the same firing test and are mutually silent. Applying both adds precisely B(x,a)h to any x. The seed rows span the dual of P by separation in finite dimension. Compose these changes to realize any d. In Lean, eliminate recursively drops redundant tests. When a test is essential, choose y invisible to the remaining tests with d(y) nonzero and subtract the pulse B(−,a)d(y) before dropping the test. No independence assumption enters.

**Splitting (written).** Choose a linear projection p from V onto H. For W above g in G₀ the map pW+p kills R and factors through P. Precompose W with the unique shear adding that map. This gives the unique lift preserving p, since W fixes H. These representatives form a subgroup by uniqueness and closure. Conjugation by W sends d to d composed with g inverse. The splitting depends on p.

## Reading the result as a memory theorem

In the formal seed space V with one basis vector per name, W(x)+x is the vector of per-name firing parities. This follows by summing the increments on the moving target. With dependent seeds the identity gives only their weighted sum in V. Equal total profile actions have lifts W and W+dπ for every d, by precomposing with a shear. In particular an arbitrary hidden change can be prescribed on each of a basis of initial profiles independently. On dependent inputs the changes must have exactly the same linear dependencies.

Supply the profile action as a retained record. A later request selects x from X and asks for L(W(x)+x), for a fixed linear readout L. If the span of πX has dimension t and L(H) has dimension k, the exact supplemental capacity is **tk bits**. Within any fibre the differences are precisely all maps from that span into L(H), by extending a basis and lifting outputs. Count their distinct answer rows. The same size suffices under common appended words, because subsequent turns commute with H translations and the update adds the known next firing contribution. This uses a known appended letter and the retained action. The count is a worst-case alphabet size. No frequency distribution was used.

The case k=0 says exactly when a linear firing statistic depends only on the total profile action for unrestricted inputs (assuming P nonzero). For comparison, a single fixed nonzero profile costs k bits. Requiring individual ordered firing slots is a different question.

## Replay

Run `bash lean.sh` here with Lean 4.36.0 and the indicated Git object available. The upstream module is read byte for byte. No adapted certificate or other source substitution. The files in attempts preserve two rejected drafts as inert text. Their compiler errors and placeholder dependencies in logs/kernel-first.txt and logs/kernel-second.txt belong only to those drafts.
