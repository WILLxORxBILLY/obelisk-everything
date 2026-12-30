# Report 06 · What a joint answer retains

[Seven-view offline atlas](atlas.html) · [Data](atlas.json) · [Proof and replay index](README.md) · [Source ledger](SOURCES.md) · [Report 05](../exclusion/REPORT.md)

The two expressions can force a joint distinction even when each local answer varies and the original coordinates are unrecoverable. At a fixed exterior record, once the **entire** shared boundary is fixed and private completions combine freely, the two bits must nevertheless encode a common boundary predicate up to complement. This logical constraint requires no observer. It says nothing about whether either expression stores a trace or acts on the predicate.

For disclosed circuits, the local integer construction extracts one witness. Even an optimal packed width can have many witnesses. The new reduction needs only polynomially many distinct **sampled** certificates. The obstruction is sharp for a procedure required to keep the seed it started with. A procedure allowed to replace that seed is the remaining issue.

## 1. Exactly when the joint bit is forced

[Full proof](FUTURES.md) · [Native fixtures](native/README.md) · [Plate](figures/join.png)

Incidence cancellation removes the middle of two legs. In the Boolean version let $x=i\oplus j\oplus p$ and $y=i\oplus j\oplus q$. At fixed offsets, both bits vary and $x\oplus y=p\oplus q$. Flipping both hidden bits preserves even the joint tuple with its offsets. Neither hidden coordinate is identifiable. The parity of those coordinates remains identifiable.

For any number of ports, take the union of the products of possible left and right answers **at the same port**. A forced XOR requires a nonempty union. Each contributing product must consist of a single pair on the same diagonal. If both marginal answers vary, the ports where the left bit is 1 give the requisite nonconstant predicate. Throwing away the port separately instead gives every pair of local answers. This is exact iff each pair has a common port. Of 256 one-bit relation pairs, 94 gain spurious rows and 18 have nonempty local sides with empty join.

| Question | Evidence that suffices | What can still fail |
|---|---|---|
| Is the experiment legal? | Its declared continuation and interface rules admit it | No joint completion may exist |
| Is a value possible? | One compatible joint run | Another answer may occur |
| Is a value forced? | Attainment and exclusion of all alternatives | There may be many realizing runs |
| Is the answer certifiable? | A sound specified check, with exclusivity if the proof relies on that promise | The certificate may be hard to obtain |
| Can the witness be selected efficiently? | A clocked algorithm returning a valid witness on the promised domain | The expressions need not have that algorithm, its inputs or an admitted action |

No implicit fallback is added to an empty fibre. The F16 checker can separately report Unknown. Neither count, parity nor a weighted law replaces nonemptiness.

## 2. The exact future congruence

[Proof and definitions](FUTURES.md#23-which-tests-suffice-for-every-later-gluing) · [Lean](Context.lean) · [Plate](figures/tests.png)

Keep whole possible transcripts for each admitted continuation, plus the legality information required by the interface. A visible test asks if the support meets a specified set. After a prefix and a peer interaction, pull each new test back to the original transcripts that could pass it. **Equality of current test answers is stable precisely when every pullback is a union of retained tests at the extended word**, for arbitrary set-valued profiles. To see necessity take a point of the pullback outside every such included test. Its addition to the complement of the pullback preserves every old answer and changes the new one. On a restricted class of reachable machines the union condition suffices. A counterexample must then be reachable to establish necessity.

Repeated pullbacks give the coarsest stable equivalence for the supplied tests and operations. With all point tests it is equality of the full future relation. Two separate time marginals fail even for a hidden bit emitted twice versus emitted then complemented. No reset or extra transition was used.

## 3. How much dependence can a shared port transmit?

[Proof, circuit counts and anchors](DENSITY.md) · [Lean](Dense.lean) · [Equality cases](Third.lean) · [Coverage plate](figures/density.png) · [Recovery plate](figures/recovery.png)

Take a complete exterior grid and a finite nonempty port domain of size $N$. Each port is available on a Cartesian rectangle of inputs. Every exterior pair has at least one port and all its ports agree on the XOR $K(a,b)$. Subtract the local terms by XOR with the corresponding base row, base column and base corner. Call the resulting matrix $D$.

| Number of compatible ports at **each** pair | Sharp conclusion |
|---|---|
| Strictly above $N/2$ | $D=0$. Three corners determine the fourth. |
| Strictly above $N/3$ | Binary rank of $D$ is at most one. At a nonzero pivot $D(i,j)$, $D(a,b)=D(i,b)D(a,j)$. |
| Exactly $N/2$ | AND can survive with two free marginals and four ports. |
| Exactly $N/3$ | Rank two is possible with six ports. |

Majority makes opposite corners share a port. For the second bound a failed pivot produces a three-by-three array with six distinguished cells. Each rectangle respecting its parities can reach at most two of the six. The six required coverages would sum to more than $2N$. Both strict bounds classify the possible functions when the finite alphabet can be chosen.

Known base values and a nonzero pivot with its cross entries give recovery using at most one further shared product. Explicitly supplied reference ports, or suitable checkable sampled anchor words under $D_m$, are enough. The [partial-entry test](DENSITY.md#32-fully-disclosed-circuits-and-recovery-from-incomplete-records) decides exactly when centered observations alone suffice. Every exact-half binary sampler embeds uniformly into the fourth cell of an actual circuit grid with three known zeros and both local outputs free. Thus those anchors alone cannot solve it. The program sees the circuit description throughout. There is no hidden-oracle lower bound here.

## 4. Integer extraction and selection have different costs

[Blueprint cross-read and derivation](LIFT.md) · [Lean](Population.lean) · [Circuit plate](figures/lifts.png) · [Population plate](figures/population.png)

Report 05's $D_m$ is deterministic polynomial-time exclusion of a wrong colour from $m+1$ choices on disclosed circuits. On the promise, at least half of all seed words enable and all enabled outputs are identical. $D_1$ recovers the bit by complementation. The tagged CNF fixes exactly one extendible prefix. Its full models are in bijection with successful seeds.

At Blueprint pin `03294f532db060bcbb99ffbab4b83e7472f317d8` opposite signs test equality **modulo** $M$. The separate entry guards give the strict magnitude bound needed for ordinary equality. For consistent subset tables at depth $\min(n,3+j)$ with positive integer mass at most $2^j$, every positive singleton lifts to a model. Full multiset extension for **all** tables of mass $k$, depth $2\le d\le n$, holds exactly for $d=n$ or $d\ge k+1$.

On the specified cutoff schedule, $U$ forces one token encoding an entire successful seed. At $8U$ a 1,124-bit circuit with 265 of 512 seeds enabled gives a 4,992-bit tagged formula. A seven-token table passes 16,472 split checks on the eight live bits and all 233 clause checks. No global population fits it. In fact **no seed** agrees with all its tested projections. The mass bound precludes whole-population failure at $U,2U,4U$. The proof counts the large controller symbolically.

## 5. A weaker route to deterministic recovery and a sharp obstruction

[Filter proof and exact encoding](FILTERS.md) · [Lean](Filters.lean) · [Plate](figures/retention.png)

Assume $D_m$ for one fixed $m$. If a uniform polynomial sampler has inverse-polynomial success and only polynomially many distinct nonblank words, all checkably valid, a deterministic algorithm finds a valid word. A small modulus isolates a frequent word. Try all the specified residue filters and amplify. One branch has a legal single-word sampler. Report 05 gives a list containing that word. Verify all candidates on the original input. The code of the total program may run on illegal branches. No off-promise reply is trusted. An interface requiring every call to be legal would need more.

* Applied to proofs of the correct bit, existence of such a sampler with a sound verifier is equivalent to $D_1$ under $D_m$.
* Applied to tables or allocations on every promised circuit, existence is equivalent under $D_m$ to deterministic dense seed search, already for constant payload. This is a stronger demand on the output object. No strict separation of the computational tasks is asserted.
* Require the sampled table to keep its starting seed, meaning every tested seed projection has positive count. At $8U$ one table can keep at most **$\ell+3$** of the $\ell$-bit words for $\ell\ge7$. The bound is attained by a uniform constant-answer circuit family. For any fixed extra budget the number retained is polynomial in $\ell$. Even with full syntax, polynomially many tables therefore cannot retain an inverse polynomial fraction of the input seeds on this family. Replacing the seed is easy on these particular circuits.

The [prior cap equivalence](../sensitivity/COLOURS.md) retains its separate NP = RP premise. There is no proof here of an unrestricted $D_m\Rightarrow D_1$, a collapse of the cap hierarchy or a complexity-class separation. A remaining sufficient target is a uniform, verifiable, polynomially ambiguous **replacement** certificate. Choosing a particular extension on a failed restriction and inferring a bit from its absence are both unjustified.

## 6. Verification scope

[Replay instructions](README.md) · [Lean log](rebuild.log) · [Obelisk log](native/verify.log) · [Enumeration log](build.log) · [Browser log](render.log)

Seven Lean modules include the unmodified Blueprint proof. The 38 new dependency reports cover the mathematical lemmas identified in the replay index. The complexity reductions, size calculations, whole-population induction, least-common-multiple estimate and extremal compression argument are written proofs. Native Obelisk checks 54 Force, 16 coverage and 8 construction judgments plus their individual reversals. The pinned dictionary's unused missing import and both certificate replay paths are documented. No new foundational rule was added.
