# When does the response at a shared port return?

[Interactive study](Study.html) · [Lean source](proof/Probe.lean) · [Proof dependencies](proof/check.log) · [Previous classification](../substitution-01a290db/Report.md)

**The static laws leave the answer open. Even actual reversible asymmetric contacts can fail to give the starting side a reusable result. In the three-record chart, the answer becomes yes if the comparison profiles on the receiving side really are its own generated F8 space and the same asymmetric rule admits either placement of the silent leg in both directions.** No direct write of an asymmetric result into the starting family is assumed.

## 1. What was supplied

The [invariants](../../obelisk-v7/core/Obelisk/Primitives.lean) specify the two fields, Γ and two-setpoint admissibility of a site. The [shared port cross](../../obelisk-v7/core/Obelisk/SharedPorts.lean) is 2[a,c][b,w]² for edges (a,b),(b,c). For distinct outside directions it locates the shared projective root. Neither definition specifies a set of executable profile updates. Neither a cell's two setpoints nor the interior field have been identified with extra ports.

The official [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) and [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) give fusion and a nondegenerate alternating comparison on the generated profile space. The last condition has a specific domain. If a profile is nonzero it answers positively at some underlying item, whose generator is a witness. This need not hold within a restricted set of usable actors. It also need not hold for labels in an ambient chart that still distinguish two identical rows of a local comparison table.

[F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) puts admissible interactions in the formulation. [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) supplies the turn as a transformation. [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) gives the factor-preserving crossing identity. [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) distinguish an admitted trace from an expression. The locked primitives alone therefore cannot require this interaction to execute. The stronger test below grants actual execution.

Use the earlier [four-state chart](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean). Write E = is = 0, Z = neither = 1, M = is not = 2, F = both = 3. In (mark, sign) bits these are (1,0), (0,0), (1,1), (0,1). Addition means fusion. Its digit formula is x XOR y XOR 1. The zero triple is 111. Use d(p,s)=(p,s+p), B the alternating determinant summed across positions and

    σ(a,b,c) = a + d(b) + c
    W(a,b,c) = (T_b a, b, T_b c),     T_b a = a + B(b,a)b.

W is the simultaneous shared action tested in the preceding study, an additional use of F18. It is an involution. For a given triple the same comparison-preserving map acts on all three positions, fixing b. W need not preserve comparisons between different triples with different actors.

H and G denote families of triples available for reuse on the starting and receiving sides of the proposed interaction. They are operational types. The chart does not assert that the interior field itself has port coordinates. H is closed under whole fusion and both adjacent Bq crossings and contains a mixed seed. G is closed under whole fusion. No crossing on G is needed for the main theorem. Whole-profile turns by members preserve either family automatically. By the previous classification, rechecked in [Lean](proof/Probe.lean#L257), H is the inverse image under σ of a binary subspace S. In particular H contains K = ker σ. The target is membership of 103 and 123 in H as operands of all these operations. By the [two-response equivalence](proof/Probe.lean#L301) this is equivalent to H being the full 64-element space, and it gives the earlier [compiled substitution](proof/Probe.lean#L364).

## 2. An actual interaction that fails to return

Admit W between the two sides in either direction on pairwise distinct triples with comparison pattern (0,1). The left leg is silent and the right positive. Take

    H = K,       G = span{103,123} = {111,103,123,131}.

Both spaces are internally nondegenerate. The exhaustive [control](audit/asym.log) checks the domains. The eligible inputs in H are precisely 102 and 120. They produce 103 and 123. The eligible reverse inputs in G are 103 and 123, which give 102 and 120. No other permitted operation leaves its own space. Hence every length of composition stays within these families. Neither response belongs to H.

This is a current-state model. The side and triple specify every permitted successor. The two responses are available on the receiving side. Imposing equality of the two carriers at the outset would assume much of the desired conclusion. This example is a control for the restricted menu, independent of the question whether any particular physical realization adopts it.

## 3. Main theorem under asymmetric contacts alone

Change just the contact rule in the preceding test. Admit W whenever the three directions are distinct and exactly one incident comparison is positive. Either leg can be silent, with the same rule in both directions. This grants no doubly positive interaction.

**Theorem.** If every nonzero element of G has a positive comparison with another member of G, both responses must be reusable in H. The three specific positive-witness tests at 313, 030 and 232 already suffice. All three are necessary in the menu asking for each fixed chart label whether some receiving comparison is positive.

### Constructive proof

1. The known kernel K contains 102, 120, 201 and 021. The four forward responses are 103, 123, 301 and 321. Their span L has eight elements. In particular 103 + 301 = 313. For every receiving triple x,

       B(313,x) = p₁(x) + p₃(x).

   This is also the sum of the adjacent toric link bits (p₁+p₂, p₂+p₃). If 313 is a genuine nonzero receiving profile, F8 supplies a witness whose outside marks differ.

2. There are 32 such witnesses. Adding members of L partitions them into four sets of eight, with representatives 102, 201, 120 and 021. The [explicit expression](proof/Probe.lean#L716) constructs the appropriate representative by fusion. Each admits an asymmetric return. The first two bring σ = E into H, the last two bring σ = M. The comparison values with 030 and 232 are respectively (0,1) on the first two sets and (1,0) on the last two.

3. Either newly available value is enough to **generate both remaining tests** in G. With E, the starting family contains 301 and 132. Send these to obtain 201 and 130. Fuse the two with 301 or 103, already in G, obtaining 030 and 232. With M, send 321 and 130 to obtain 021 and 132. Fuse those two with 123 or 321. This gives the same two tests. [Kernel proof](proof/Probe.lean#L763)

4. The three labels obey 030 + 232 = 313. They are exactly the nonzero elements of one two-dimensional space. The receiving comparisons on these elements are linear functionals. A proper subspace of the dual leaves some nonzero element silent. Thus F8 on these three elements forces both independent readings. Explicitly, if a witness to 030 is silent to 313, add an existing witness to 313 that is silent to 030. If that existing witness already sees 030, use it. Repeat for 232. Step 2 now supplies both E and M on the starting side.

5. Thus S is the whole plane. Every triple in H is available, including both original responses. Sending all eligible triples also spans all of G. The direct outputs were never assumed reusable in H.

[Lean conclusion using only the three tests](proof/Probe.lean#L803) · [Lean conclusion from receiving F8 separation](proof/Probe.lean#L812)

### Sharpness and enumeration

L has dimension three in a six-dimensional space. All possible receiving families containing L arise from the 16 subspaces of the three-dimensional quotient. Testing all five possible H against these 16 candidates leaves exactly 13 reciprocal pairs. Only one has a nondegenerate G. The following three admissible rivals have just one nonzero silent direction each.

| Starting σ space | Size of G | Only missing witness |
|---|---:|---|
| Zero | 32 | 313 |
| Span of E | 32 | 030 |
| Span of M | 32 | 232 |

Each rival is a hyperplane. The only nonzero chart query that is silent on the entire hyperplane is its displayed direction. This proves the lower bound even among all fixed nonzero chart tests of this form. The [native minimum](native/detectors7.receipt.json) is three. Each two-test deletion fails. This counts questions for an unknown closed pair, not independent bits stored or operations executed. [All pairs](asym.json) · [Enumeration](asym.py) · [Log](audit/asym.log)

The actual remaining condition can now be stated more narrowly than unrestricted nondegeneracy. No member of this particular generated plane may survive as a distinct label that is silent to every receiving probe. A test outside the receiving domain is insufficient.

## 4. A different contact rule exposes the exact failure of recovery

For this section only, admit distinct triples with a positive right comparison, including doubly positive inputs, in both directions. The two admissibility rules are incomparable. The receiving side necessarily contains 032 and 230. Their difference is again 313. Under return, 032 becomes 230 and 230 becomes 032. Comparison of these returned triples with 102 gives 0 and 1 respectively.

The [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md) record is the complete receiving comparison row against G. The target is the single comparison after return. On those two cases the following are equivalent.

- The target is constant on the record's fibers.
- Some receiving test distinguishes 032 from 230.
- Some receiving triple has unequal outside marks.
- Both original asymmetric responses are reusable on the starting side.

[Lean equivalence](proof/Probe.lean#L645) · [Collision](native/collision1.receipt.json) · [One extra comparison](native/completion.receipt.json)

The forward images of K span 16 triples. Translating a witness of unequal outside marks by them gives either both 130 and 320 or both 132 and 023. Reversing those two eligible contacts supplies independent σ values. Conversely full H sends such a witness. With this menu **any nonzero σ already in H suffices**, since one of 132, 130 or 023 is then available to send. [Proof](proof/Probe.lean#L681) All 288 earlier positive paths meet that hypothesis. Their initial split was 144 full and 48 on each line. The newly added reciprocal permissions are the reason the other 144 now succeed.

A countermodel with H = K and G consisting of all 32 triples with equal outside marks admits these reciprocal interactions and fails the comparison test. [Lean countermodel](proof/Probe.lean#L664) Its only silent nonzero direction is 313. Its 16 current comparison rows become 32 distinguishable mechanical states if all translations by G and the partial return with observable rejection are admitted. For the smaller 16-triple receiving model the counts are 4 and 16. Translate one candidate to 103. Any distinct candidate then either fails the return or returns a different triple, separable by K. The sharp memory supplements are one and two bits respectively. [Native results](audit/logic.log)

This is the distinction between F8 and [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md). A machine may keep the extra state while its restricted comparison rows are identical. Purely Markovian evolution does not require the complete current state to equal a local F8 row.

## 5. Three independent ways to close the gap

**One transient turn.** For any t with unequal incident answers, B(Wt,t)=1. Therefore T_(Wt)(t)=t+Wt. If the transient may act once on its still available source and the changed source is retained, fusion with the original recovers Wt. This relies on that use and the source's availability. [Lean](proof/Probe.lean#L474)

**One intervening crossing.** If the inverse right crossing is allowed on the other side, with both shared actions at pattern (0,1), two completed excursions are

    102 → 103 → 132 → 130       102 + 130 = 123
    120 → 123 → 130 → 132       120 + 132 = 103.

The composite W β₂⁻¹ W agrees with the right F19 crossing on precisely the two inputs needed here. All displayed contacts have three distinct directions. Each completed excursion fused with its input gives the opposite response. Without the intermediate crossing the excursion is identity. The inverse right crossing is the unique signed single adjacent crossing preserving that pattern on both routes. [Lean](proof/Probe.lean#L485) · [Four alternatives](audit/exact.log)

**Return only at neither.** For a separate menu admit four forward right-positive contacts, fusion in G and two identity transfers through a neutral middle. First send 230, 102, 120 and fuse 032 + 103 + 123 = 012. Return 012. Fuse 012 with 120 to obtain 023. Send it and fuse 320 + 123 = 312. Return 312. The two returned invariant values are F and E, which span the plane. All contact triples are distinct within each triple. No asymmetric result travels back directly. In the specified menu of 12 possible forward and six neutral reverse inputs, four forward permissions and two reverse permissions are minimal from K. Eight sets attain the bound. These are permission types. Actual uses may be repeated. [Proof](proof/Probe.lean#L518) · [Search](audit/neutral.log)

## 6. The cost of imitating a return with old profiles

A separate test drops the two-sided transfer laws. Ask if each output can be represented by a member of H with the same comparisons against H. In K, 032 perfectly imitates 103 and 230 imitates 123. After one left crossing, comparison with 102 exposes either substitution. For any triple x,

    p(σ(x)) = B(230,x) + B(102,β₁x).

The extra answer forces an odd invariant in any representative of 103. As soon as any nonzero invariant is present, both outputs being representable already forces full H. Indeed J(q)=(q,dq,q) belongs to H if q belongs to S, and B(J(q),t)=B(q,σ(t)). On a line, J(q) is silent to H and distinguishes at least one missing response. Thus current representability of both together with just this one continuation on the first is necessary and sufficient. [Lean proof](proof/Probe.lean#L449) · [Exact imitation](proof/Probe.lean#L555) · [One-bit repair](native/one_future.receipt.json)

## Verification

[Reproduce](reproduce.sh) · [Final audit](audit/final.log) · [Obelisk language source](proof/Bridge.obl) · [Language certificate](proof/Bridge.cert.json) · [Viewer checks](audit/visual.log) · [Static view](preview.png)

The [side protocol](../SIDE_STUDY_PROTOCOL.md) was used. New work is confined to this folder. The script uses the read-only current caches and zero Lake builds. It checks the 33 earlier classification theorems again and adds 37 theorem checks in PortReturn. The language certificate has 24 checks on the elementary charge operations. The frozen native engine and local core_compile agree on 26 current requests. Earlier request replays total 544 across [the starting series](audit/replay.log), [otherness](audit/more.log), [adjacent work](audit/adjacent.log), [order](audit/new.log) and [substitution](audit/last.log). The graph of admissible pairs, permission minima and path counts are finite enumerations. The unrestricted consequences within each named model are proved above. The viewer separates the two main menus and the neutral transfer example.
