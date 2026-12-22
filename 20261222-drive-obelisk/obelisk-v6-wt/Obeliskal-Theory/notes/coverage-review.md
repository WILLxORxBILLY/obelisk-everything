# A second count of the record

**Scope.** 10 December 2026 at 19:04:17.319 through the instant before 12 December at 19:04:17.319, Chicago time. The current compilation thread is excluded. Its initial setup started 115 milliseconds before the request. The first prior v6 activity in the window occurred on 11 December at 14:28:25.992 Chicago time. Files can have earlier modification times.

## Session coverage

I checked the thread registry and turn database against the local active and archived session directories, including compressed records. I recomputed the counts and SHA-256 digests of each selected file’s in-window event bytes after its header. All 208 segment counts and hashes agreed with the source index. They cover 142,002 records, including event and infrastructure records that would double-count the conversation if read as messages.

| Check | Observation |
|---|---|
| Prior v6 threads | 203, comprising 18 substantive interactive roots, 2 side shells and 183 delegated threads. Both side shells contain infrastructure only. One also records an interruption. |
| Rollover | Four roots have additional segments. The root starting 01a26737 has three files. Roots 01a26729, 01a267c5 and 01a267ee have two each. The five apparent extra identifiers in the turn database all match these segment suffixes. |
| Compressed history | All 298 compressed active files and 30 compressed archived files were streamed. None has a record in the window. Their latest dates are 5 December UTC. A separate legacy summary covers 24–25 November UTC. |
| Other working directories | One v2 session and one v5 session each recorded a single settings change. Neither contains an in-window question, answer, tool result or new research event. |
| Turn counting | 972 distinct thread-and-turn pairs, with 215 main and 757 delegated starts. There are 705 distinct turn IDs without the thread. Repeated IDs across branches make a bare turn count ambiguous. |
| Message counting | 239 interactive inputs, 264 delegated input records, 1,913 visible progress records and 917 final-answer records. The 208 main replies have 208 hashes. The 709 delegated replies have 543 distinct hashes. Repeated records carry provenance but add no independent confirmation. |

The final sourcebook matches all 3,333 message locations to scrubbed, searchable records. The 264 inherited inputs have the same hashes as 60 distinct researcher texts. They add locations, not independent proposals. The original 26 collections contained 299,325 rows. The separate archive audit added 12,280 rows. A subsequent Git comparison added four commit records and 14 theorem entries. The final count is 311,623 in 32 collections. Some locate the same source from different directions.

The 972 count describes **recorded starts**. The turn database also associates an interrupted parent turn with a shell that had no independent task start. The same turn ID is present in the source index. No further substantive v6 session or missing rollover emerged from these cross-checks.

## Files reached through conversation links

The initial inventory of 22,957 paths is scoped to the chosen research directories and selected references. A second pass searched for named files beyond those directories in messages, tool inputs and tool results, including Downloads, older Obelisk locations and temporary proof files. I retained existing files with in-window modification times and earlier sources explicitly linked in a main question or reply. I excluded generated dependency trees, private runtime records and unrelated older inventory listings. A path appearing in a directory listing establishes a reference only. Authorship and execution require separate evidence.

| Supplement | Contents |
|---|---|
| supplemental-artifacts.tsv | 35 paths and SHA-256 digests. Of 32 in-window files, 11 match indexed file bytes, one matches an archive entry and 20 add content. Three earlier references also add content. One linked upload is identified by its research title and digest only. |
| supplemental-links.tsv | 262 references to those paths. Each identifies its thread, segment, line, event kind and timestamp. No commands or tool results are reproduced. |
| supplemental-members.tsv | 55 archive members. All 18 files in the f474a64 boundary archive already occur in the primary inventory. The 37 entries of the externally listed SymTFT archive add new member hashes. Its editorial index and prior transcript are separate from v6 turns. |
| supplemental-formulas.tsv | 551 additional delimited TeX occurrences in three research notes and 83 native Word equation locations in the Foundations document. The native locators use one-based paragraph and equation order in the main document XML. |

Eleven of the in-window files occur directly in main user or final-answer messages. Nine are exact copies. The other two are [the Foundations document](codex://threads/01a266e7-3e80-7882-aeef-aa69f9fac4bc), line 1080, and the same thread’s earlier f474a64 archive, line 712. The document connects sharp erasure, local Pauli lifts, the three-level storage example, graded locality, simultaneous pairing assignments, and classical response polygons. The archive provides an independent packaging of existing proof files.

## Three mathematical links worth retaining

These are source claims from linked notes dated 10 December. The search establishes their provenance. It does not upgrade the arguments to Lean certificates or settle historical priority.

**Hidden response and the shape of a cone.** In *boundary-orthogonality-theorems.md*, lines 18 and 219 onward, let \(U,V\) be sharp binary involutions and \(C=(UV+VU)/2\). With \(\|C\|<1\), let \(c_0\) be the midpoint of the spectral range of \(C\) and \(\Delta\) its half-width. The support function of the positivity cone obeys

\[
N(x,y)^2=x^2+y^2+2c_0xy+2\Delta|xy|.
\]

The same \(\Delta\) is the supremum of the total variation in the next binary response between preparations sharing the present outcome. Thus the extra term in the cone has a direct operational meaning. The note uses projective updates and universal preparation quantifiers.

**What three shared ports remember.** In *boundary-composition-theorems.md*, line 327 onward, three rank-\(r\) codes have pairwise scalar transition probabilities \(0<p_{ij}<1\) and loop unitary \(H\). Define

\[
q=\frac{p_{12}+p_{13}+p_{23}-1}{2\sqrt{p_{12}p_{13}p_{23}}}.
\]

The block Gram matrix is positive exactly when \(\operatorname{Re}H\succeq qI\), and its minimal realization dimension is \(2r+\operatorname{rank}(\operatorname{Re}H-qI)\). Three fair transitions on a carrier of dimension \(2r\) therefore force \(\operatorname{Re}H=I/\sqrt2\). The rank condition is essential to the phase conclusion.

**One predictive bit can cost many coordination bits.** In *stochastic-boundary-information.md*, lines 5, 86 and 110 onward, the noisy parity law is \(P_\lambda(x)=2^{-n}(1+\lambda\prod_i x_i)\) for \(n\ge2\). Set \(f(a)=1-h_2((1+a)/2)\) and let \(G_n\) be the lower convex envelope of \(n f(z^{1/n})\) on the unit interval. The note gives \(C_n(\lambda)=G_n(|\lambda|)-f(|\lambda|)\) for the least mutual information with a common variable that makes coordinates conditionally independent. At perfect parity this is \(n-1\) bits. The corresponding nontrivial predictive parity state has two values. Each cost refers to a different task.

## Limits of the search

The supplement is a second index of available linked files. It cannot recover deleted scratch files, external service state, references without usable paths, or data outside the local records. The [BM archive audit](BM.md) resolves the original size exclusion in gaps.tsv. Its 8,107 formula locators and 292 statement openings are separate from the main files. The internal ZIPs are indexed by digest as direct entries. The inventories preserve repeated paths and formula locations because they answer provenance questions. They should never be summed as if each row represented a separate result.

## The second Git snapshot

The session cutoff and local working checkout remain fixed. The local reflog shows origin/main advancing from b52ee004 to bccd86d3 at 19:18:45 Chicago time, after collection started. The [four added commits](../checks/Bisector/commits.tsv) themselves have committer timestamps inside the research window. This is why two sets of counts occur in the edition. The earlier 10,990 statements all retain the same text and printed axiom labels. The [14 extra statements](../checks/Bisector/delta.tsv) bring the later registry to 11,004. The definitions locked by the registry increase from 5,703 to 5,708. The supplemental snapshot adds no session.

### A single edge determines a global symmetry

The new argument concerns a polygon with complex vertices $v_i$ indexed cyclically modulo $k$. A unit complex number $\eta$ gives a reflection. Put $j=c+1-i$. Each edge has a supporting line given by $\operatorname{Re}(\bar p_i z)=1$. Assume that the endpoints and the two contacts $a\bar v_{c-i},a\eta^2\bar v_j$ lie on the line and that the contacts also lie on the edge segments. Assume each edge turns counterclockwise about the origin. The additional restrictions are $\operatorname{Im}\eta>0$ and $0<a\le\operatorname{Re}\eta$.

Read two numbers at each vertex,

$$
D_R(i)=|v_j|^2-|v_i|^2,\qquad D_I(i)=\operatorname{Im}(\eta\bar v_j\bar v_i).
$$

Relabelling by $i\mapsto j$ reverses the first sign and preserves the second. Away from a mirrored pair, the one-edge calculation carries either closed same-sign quadrant into its strict interior at the next step. On a finite circuit that persistence conflicts with the reversal. The full argument includes the mixed-sign case. Thus a mirrored pair exists. An earlier theorem promotes one such pair to the entire orbit. For some $\rho$,

$$
v_{i+1}=\rho v_i,\qquad \rho^k=1,\qquad |\rho|=1,\qquad
a^2(1+\operatorname{Re}(\rho\bar\eta^2))=1+\operatorname{Re}\rho.
$$

The recovery question asks for the truth of *one rotation generates all the vertices*. The hypotheses force that answer on every admissible input. They do not specify a unique initial vertex. A common positive dilation of all vertices and inverse dilation of the supporting normals preserves the premises. Bare reflection signs without the contact hypotheses have no such guarantee.

[Mirror argument](../checks/Bisector/ObeliskV6/Analysis/Information/MemoryBisectorCone.lean) · [Edge theorem](../checks/Bisector/ObeliskV6/Analysis/Information/MemoryBisectorEdge.lean) · [Repository check](https://github.com/WILLxORxBILLY/obelisk-v6/actions/runs/48992484765/job/150692647750)
