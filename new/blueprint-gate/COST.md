# 22B · What the gate actually pays for

[Compiler ledger](ledger.py) · [All costs](evidence/ledger.log) · [Per-program records](evidence/jobs.jsonl) · [Version checks](evidence/versions.log)

## 1. Which version counts

The [Blueprint 21 theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5ec21ea5e56d0d3033bd7d0eaf99e1c52af72cce/new/blueprint-closure/REPORT-21.md) priced $N$ reusable **signed contact versions** at $k$ independent pairs of parent grades, with two free signs per version and constant cross blocks. The literal signature cost $2N-k+c$ bits for arbitrary simultaneous reuse and $N+c$ under orderly expiry with sufficient freedom of ordering. Here $c$ is the indicator for a nonzero constant cross block. Those formulas count a parity per token, an inversion contribution at each site with one redundancy per site if versions can interleave, and the cross-order bit.

Calling the eight successful writes eight independent signed versions would misprice this program. Here the five axes are dependent, the target is a **recipient**, its eight successful updates are constrained, and each held actor keeps its version until cleanup. A refusal binds a result but contributes no factor. The four independent parent pairs required even for four arbitrary contact sites are not supplied by four participating axis addresses. This receiver stores the actual incoming target and charges the straight-line versions separately.

### A sharper version theorem for these axes

Take $m_i\ge1$ signed versions of each of five fixed actors, $N=\sum_i m_i$. Let each version differ from the reference representative by an independent unknown **central sign only**. Assume a fixed start, arbitrary legal walks, arbitrary eventual calibration of these signs, and observation of the final row and complete signed product as a function of calibration. Exclude version pointers and unrelated counts. Either permit arbitrary use of each version or let versions advance independently at each site in chronological order. In the latter case compare at a common cut after all sites can have advanced. For the two models the number of distinct responses is the same,

$$
15\cdot 2^{N-4}.
$$

Consequently the exact packed requirement is $N$ bits, or $N-4$ additional bits given the current row. At $N=5$ this recovers the fifteen grades and one sign bit. At $N=10$ there are exactly 960 responses. This is a theorem for arbitrary lengths. A single specified gate has fewer continuations.

**Upper bound.** For each actor the parity of its total count is fixed by the endpoint row. Compare any two paths to it by following one and reversing the other, then apply the closed parity theorem. Thus $N-5$ version parities suffice, omitting one per actor. The [one-bit receipt](SPARSE.md) gives the base product with the specified endpoint section. If $x_j$ is the retained or reconstructed parity of version $j$, the orientation adds $\sum_j x_j h_j$ to the sign exponent. Two versions at one site commute. There is no additional within-site inversion field of the kind required in Blueprint 21.

**Lower bound.** From the starting row visit an edge of each actor and come back along a reverse path, then reach the desired endpoint. Prepend a triangle or its transported loop to choose either sign. Use enough immediate double traversals of each actor to make each count at least the number of its versions. Neither a backtrack nor its inverse changes the base sign under positive squares. For any parity pattern summing correctly within each actor, partition that actor's occurrences into successive blocks with those parities. Give each odd block one occurrence and put the even surplus into any block. Empty blocks are allowed, or add two traversals per version before distributing to make every block nonempty. Assign the versions in order within each actor. The proof does not require reactivating an expired version. Final pointers can be identical. Different parity vectors give different linear functions of the hidden signs. A change of the base sign changes the constant term. Rows are observed separately. This attains every counted combination. The [state enumerator](versions.py) separately checks six version inventories with both pointer policies.

For the actual two branches the exposed ordered actor counts, endpoint and ordered success vector are fixed. They need **one more bit** to distinguish the two literal results if the command has been forgotten. The issued suffix itself is one bit if charged and retained. With stable signs it already tells which formal sign to expect. With eight independently signed encounters $h_1,\ldots,h_8$, the actual central difference from the prediction is $\bigoplus_i h_i$. The graded history alone leaves both answers possible. One jointly measured parity would be information-theoretically sufficient. With only individual binary sign reads, eight are necessary and sufficient by varying an unread position. With arbitrary independent first-to-second orientation differences per successful actor, the corresponding prices are one joint bit or four individual differences. These are hypothetical access costs. The two actual formal reads in the program act on encoded words.

## 2. Operational costs

Put $d$ equal to the supplied installation length, $u=1$ for a mandatory preparation pair and zero otherwise, $s=d+u$ and $M=2s+9$. In the main route there are $M$ explicit requests including one attempted refusal, $M-1$ successful grade writes, and $M$ further profile turns. The profile turns are a real second computation. There are nine occupied grade ports and no new port for a probe, a signed word or a saved version.

| Per complete program | General | Fixed E96 | U156 | Prepared E191 |
|---|---:|---:|---:|---:|
| Successful grade writes | $2s+8$ | 18 | 28 | 28 |
| Graph turns | $M$ | 19 | 29 | 29 |
| Profile turns | $M$ | 19 | 29 | 29 |
| Explicit comparison calls | $306+4s+8u$ | 326 | 346 | 354 |
| Word constructor calls | 10 | 10 | 10 | 10 |
| Word products via enact | $M+73$ | 92 | 102 | 102 |
| Word inverses | $s$ | 5 | 10 | 10 |
| Word sign reads | 12 | 12 | 12 | 12 |
| Binary list selections | $M+73$ | 92 | 102 | 102 |
| change | 9 | 9 | 9 | 9 |
| other calls | $57+2[U]+u$ | 57 | 59 | 58 |
| covers calls before judgments | $13+u$ | 13 | 13 | 14 |
| Vector positions checked | $335+2s+10u$ | 345 | 355 | 365 |
| Declarations before judgments | $257+11s+u$ | 312 | 367 | 368 |
| Judgment calls | 7 | 7 | 7 | 7 |

The table counts syntactic runs, not elapsed seconds or uniform physical energy. Each `word` literal is also accumulated into identity inside the runtime, adding ten internal four-cell multiplications if these are costed. Each `other` over an $l$-lane check contributes $l$ scalar XORs. [The ledger](evidence/ledger.log) gives the extra lanes beyond one, 182,370 for the 540. A profile sum instead acts over eight coordinates. Each program also has one constant bit constructor and zero `produce` calls even at unit price. In the 560 main programs the judgments are exactly seven `covers` calls on 24 positions in addition to the table.

Break down the explicit comparisons as 108 for dual coordinates and the original Gram, 72 for installation, 23 for the test entry, 8 for return, 72 for final grades, another 8 if checking the preparation inverse, $2M$ for live and stale comparisons, and five for the sparse sign predictor. The Graph and profile turns also evaluate their own guards internally. The five actor readings against the target at entry are diagnostics. Keeping them does not justify substituting them for later reads. The complete signed path costs 72 setup products, one masked word product per request and one conditional correction product on both branches. Two sign reads obtain the relative bit, one checks the corrected target and nine check restoration. The sparse sign calculation alone uses three actor sums, five comparisons, five Boolean products and five Boolean XORs. The receipt audit adds four products for pair counts. `read` is local selection among two explicitly present words. There is no free physical port dereference.

Across the 540 arbitrary routes, 13,296 attempts, 12,756 grade writes, 13,296 profile turns, 182,160 explicit comparisons, 52,716 signed `enact` products, 4,218 inverses, 6,480 signed reads and 540 refusals are executed. The ten designated paired paths add 380 attempts, 360 grade writes, 6,520 comparisons, 1,840 signed products and 20 refusals. These are sums over separate tests. No weighting or sampling law is used.

![Installation and reversal](visual/restore.svg)

## 3. Live data, retained evidence and issuance

There are four different bills.

1. **Installation.** The original nine named addresses and their 9 by 9 static table are inputs. The table has 36 off-diagonal symmetric positions, stored by the evaluator as nine packed rows. The seed and choice of E/U are admitted. The invariant needs a moving nine-column bank. A direct implementation can keep nine eight-bit grade coordinates, a current symmetric graph, and nine signed values of four X bits, four Z bits and two phase bits each. These duplicate information deliberately. A real section has only one independent sign beyond a known grade. A distinct signed physical installation is not thereby provided.
2. **Temporary data.** The test uses one actual target address, not a second live occupant. A destructive stream can overwrite that address given its current value and distinct fixed actor. A functional update also materializes the new target, Graph and word. The program issues nine target bindings during test, including one zero-change alias. The live sign comparison carries a one-bit baseline, the predictor another bit. The explicitly emitted two-bit counts per actor take ten bits, including a constant high bit for E. The three eight-bit tap profiles and eight dual profiles are paid generated values. The diagnostic start mask, ten pair checks, original role table and other intermediate results are retained in the actual program.
3. **Actual native storage.** The interpreter retains all declarations. For each main job this is $M$ returned Graphs, $M+11$ profiles, $83+M+s$ SignedWords, two bit lists of lengths 10 and 9, and $134+4s+u$ scalar bits. These sum to the declaration count above. They exclude the original environment, expanded expression provenance, transient argument copies, test metadata, names and output serialization. A logical packing assigning 36, 8 and 10 bits respectively to these three structured types costs $36M+8(M+11)+10(83+M+s)+19+134+4s+u$ bits for the declared values. This is a representation bill, not process RAM or an optimal allocation. The runtime's rows, dynamic vectors and profile representatives occupy more. The [per-route inventory](evidence/jobs.jsonl) records the semantic values digest, source bytes, leaf count, tally, target grade history, wrong static steps and expression counts. The stored packet has nine bits, including two views of the sign and seven audit flags. A successful reply can retain just one sign bit when everything else is implied. Keeping a transcript or identifying the request has separate costs. No scratch deletion or history erasure is inferred from restored banks.
4. **Control.** The two suffixes are distinct externally issued programs. An index into 270 plans takes nine bits, a suffix one more. Jointly selecting one of all 560 labelled programs takes ten bits. These counts describe selection from a known inventory, not wiring or the effort to issue a command. A normalized address stream can use seven bits per ordered pair of distinct addresses (72 possibilities). Reversing setup reuses the path in reverse. A sequential machine indexing $M$ attempts plus its end fits five phase bits here. The actual implementation instead unrolls the program. The 540 primary bodies comprise 10,256,142 bytes and 777,984 measured leaf occurrences. Source size ranges from 17,877 to 20,156 bytes. No clock, arbitrary index-to-Port operation or hardware price is assumed. The desktop viewer separately keeps a list for its Undo button.

## 4. Waiting can cost more

Let $L_0,L_1$ be the initial and installed matrices whose rows are $(v,1+q(v))$. The eight original roots have independent grades and last bit zero. The singular seed gives the ninth pivot. A positive installation turn is a binary row addition in this lift. Thus the installation matrix on discrepancies is forced by the endpoint banks, $M_{\mathrm{ins}}=L_1L_0^{-1}$. A single omitted central correction at target $t$ becomes $M_{\mathrm{ins}}^{-1}e_t$ when undo ends. The nontrivial **local** corrections required then are exactly its Hamming weight. One early correction is always sufficient and necessary on ABC with this repair primitive. The code still issues a unit product on CBA.

| Nontrivial corrections, 270 ABC requests | Total | Maximum |
|---|---:|---:|
| Immediate | 270 | 1 |
| Delayed, specified target | 441 | 4 |
| Delayed, best permitted target with same grade-write budget | 360 | 4 |
| Delayed, also permit one H preparation and inverse where beneficial | 310 | 2 |

Only the first row is the executed repair policy. The other three are independently checked sensitivity analyses. U231 and U240 each require four local corrections after delay under the original targets. See the [endpoint proof and limits](audit/README.md) for the exact tradeoff and the assumptions on admissible substitutes. The result for early correction makes no assumption of a free physical sign actuator.
