import re
p='FRAMEWORK.md'; s=open(p).read()
key = """
**Drive files, read in full on Dec 23.** Cited as `DRIVE:<name>` with the file's Drive modified time (UTC). None is in the repo yet. Newest first:

- `DRIVE:GAMMA` = `GAMMA-FROM-RETENTION-TO-SELECTION.md`, Dec 23 18:56 (with `Codex-Obelisk-gamma-retention-selection-and-growth-20261223.zip`).
- `DRIVE:CROSSINGS` = `CROSSINGS-CONTINUITY-AND-ADMISSION.md`, Dec 23 18:42.
- `DRIVE:WITNESS` = `WITNESS-TO-AUTONOMY-AND-COST.md`, Dec 23 18:19.
- `DRIVE:RECEIVER` = `RECEIVER-HANDOFF-20261223.md`, Dec 23 11:20.
- `DRIVE:PROOFBANK` = `PROOF-BANK-AND-MEMORY-LAW.md`, Dec 23 03:49.
- `DRIVE:TRAJECTORY` = `RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md`, Dec 23 02:52.
- `DRIVE:EXECUTION` = `EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md`, Dec 23 01:28.
- `DRIVE:PREHISTORY` = `HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md`, Dec 23 00:50.
- `DRIVE:SPINE` = `THE-OPERATIONAL-SPINE.md`, Dec 22 23:06.
- `DRIVE:MAP` = `BREAKTHROUGH-READING-MAP.md`, Dec 22 21:15.

All ten are readings of archived source files from Billy's sealed research repository (`obelisk-research-20261220` at `9eed5b7d`), checked by hash, plus fresh finite replays. They add many exact results, listed below under each dimension as **Drive, Dec 22–23**. The four Dec 23 afternoon files are the newest material in the whole record.
"""
anchor="## Contents"
assert s.count(anchor)==1; s=s.replace(anchor, key.strip()+"\n\n"+anchor)

add = {
2: """**Drive, Dec 22–23.**
- **The crossing rule is forced among XOR-and-substitution terms.** "The pure two-variable language of XOR and substitution has 16 possible term functions. Independent exhaustive replay finds exactly two obeying repeated-question preservation and invertibility in partner: passive exchange and $F(x,y)=x\\oplus s(x\\oplus y)$. Only the latter is active." This "yields the existing crossing rule $2x-y$ modulo four in the designated chart." (`DRIVE:GAMMA` §1). Plain words: once a step must keep the repeated question and be undoable, only one active rule is left.
- **Limit.** "No signed exchange phase follows from the field predicates alone." (`DRIVE:GAMMA` §1). The half-law pair "is a construction from the supplied contact and strict function substitution, not a consequence of bare positivity or a forced emission."
""",
3: """**Drive, Dec 22–23.**
- **Force on a tuple fixes its joint support.** "all Boolean force answers on a tuple exactly characterize its joint attained support, provided singleton predicates are available. Marginal {free,free} can't distinguish support {00,11} from {01,10}; XOR is forced 0 versus 1." (`DRIVE:CROSSINGS` §2). Plain words: Force on each bit alone loses correlations; Force on the pair keeps them.
- **Knowing, being able, gaining.** A Lean file separates `Knows`, `Can` and `Gains`: "L98 proves gain iff sender knows and occupied receiver does not". Knowing which keys an actor knows "suffices to detect new knowledge in the stated family, but is not sufficient to preserve admission." (`DRIVE:PREHISTORY` §4).
""",
6: """**Drive, Dec 22–23.**
- **Merge law, Dec 17 source.** "Two histories can merge iff their profiles P(h) of all permitted future answers agree; minimum exact memory states = card(image P). No entropy, physical price, encoding or probability enters this count." (`DRIVE:PREHISTORY` §1).
- **The memory law with a frozen record.** "The minimum unrestricted labels are max over attained r of the number of distinct T rows at r" and "A new label computed solely from r can never distinguish an already-collided pair." (`DRIVE:PROOFBANK` §2). This is F24 restated with the full future row T.
- **All loss happens at the first step.** For returns along positive paths: "All transport loss is already in the initial projection; the images of these projections transport reversibly." (`DRIVE:GAMMA` §2).
- **Fusion versus history, counted.** On the three-point plane, of 4,096 assignments, "Exactly 12 crossing-compatible assignments: eight retain history and reject fusion, four accept fusion and erase history." (`DRIVE:GAMMA` §2). Plain words: in this finite model you can keep history or fuse, not both.
- **Common core.** Path updates factor as $P_{xy}=e_y d_x$; "a positive return on M_x equals identity iff the embedding e_x is onto." (`DRIVE:CROSSINGS` §2).
- **The crossing quotient, by depth.** For the guarded crossing on six slots, classes grow 1, 32, 317, ... to "26,282 classes" at depth 16; "Inputs 712 and 728 coincide through depth 14, first separate at depth 15". "Depth 15 and width 15 are different quantities." (`DRIVE:CROSSINGS` §1).
- **Two closures for quantum records.** $L_0\\subseteq V\\subseteq C^*(V)_{sa}$: "a physical device may require coherence that no present observation explicitly asks for." (`DRIVE:PREHISTORY` §2).
- **Partition versus cover.** "exact single answer admits a partition, shared legal choice can require a cover." (`DRIVE:WITNESS` §2).
- **Unbounded futures from a supplied law.** The countdown oscillator: "Distinct diagonal states therefore have different future words." It "is a supplied transition law and unbounded state" (`DRIVE:WITNESS` §3).
- **Fixed rank, unbounded futures.** "A stationary finite full state carrier cannot have infinitely many distinct deterministic future words." Growth needs a supplied allocation: "no free rank-only infinite memory." (`DRIVE:GAMMA` §7).
""",
8: """**Drive, Dec 22–23.**
- **Reversal clock.** For a legal edge, a reversing polynomial exists "exactly by absence of an odd zero-sum dependency". The quadratic "fails exactly 36→123 and 48→111, and the cubic reverses all 70." For amplitudes on reversing edges, "grade operator Γ and transfer T anticommute" (`DRIVE:PROOFBANK` §3).
- **Six readings with an error bound.** "Equality of six scores iff w=±v; exact error certificate 3D ≤ S ≤ 6D where D=‖v−w‖²‖v+w‖². Both constants attained." (`DRIVE:TRAJECTORY` §4).
- **Set retractions are not projections.** The common-core factorization "is a meaningful earlier link to the overnight projection/return compression defect, but set retractions are not orthogonal Hilbert projections." (`DRIVE:CROSSINGS` §2).
""",
9: """**Drive, Dec 22–23.**
- **A positive-turn selector cannot be injective.** On a rank-eight frame, with $c(x)=\\sum_{i<j}M_{ij}x_ix_j$ and $q=c+\\mathrm{parity}$, "Each basis positive turn flips c and preserves q." Maximum matching "gives exactly 240 of 255 distinct outputs. Deficit 15 preparations, **not 15 bits**." (`DRIVE:GAMMA` §3).
- **Degree four.** For one extra recovery bit in the live controller, "exact recovery with one extra bit has **minimum raw Boolean degree four**." (`DRIVE:GAMMA` §4).
- **Costs depend on the task.** Simultaneous Boolean task costs "2,5,12,22 for n=3,4,5,6 in the stated access model" (`DRIVE:TRAJECTORY` §3). HC₄ slot model: "minimum 18 slots, six optimal unions" (`DRIVE:CROSSINGS` §4). A restricted HC₄ continuation needs six products: "not a general lower bound for arbitrary circuits or for P versus NP." (`DRIVE:PROOFBANK` §5).
- **Order-convex differences.** For records that are order ideals, $\\{A\\triangle B\\} = \\mathrm{Conv}(P)$, so "all 2^m difference patterns are attained iff height(P)≤2". "State count, difference saturation, and weighted entropy must not be equated." (`DRIVE:PREHISTORY` §6).
""",
11: """**Drive, Dec 22–23.** These are the sharpest results on what happens next.
- **One continuing actuator needs 29 classes.** In the live seven-port controller, "29 classes suffice and are necessary for **one indefinitely continuing actuator**. 24 classes have a unique action, five have two: 32 policies. This is conditional compulsion when a record identifies two cases, not universal nature choosing minimum memory." (`DRIVE:GAMMA` §4).
- **A larger reversible record cannot choose.** "The branch-independent reversible supplement advances identically whichever allowed action is taken. Hence a larger record of that type cannot select between the alternatives" (`DRIVE:GAMMA` §5).
- **Selection follows a declared criterion.** With the extra obligation to keep source identification, one stationary policy remains; "That preservation obligation was extra, not D4 alone." And: "selection follows only after declaring the criterion." (`DRIVE:GAMMA` §5).
- **Uniqueness of the actor is a symmetry statement.** "actor uniqueness iff the only hidden translation d is zero." (`DRIVE:EXECUTION` §IV).
- **Complete present state does not fix the act.** A Lean file "proves even complete present state (machine, observation and all future response data) cannot determine which enabled action occurs if enabled directions differ." (`DRIVE:PREHISTORY` §4).
- **Every query can be enacted by some trace.** $Q_h(g_i)=B(x,i)=q(i)$ for all i, "$\\forall q\\,\\exists h\\,\\forall i$". "This is a concrete query-enactment theorem, not a theorem that an autonomous execution selects h." (`DRIVE:PREHISTORY` §3).
- **Concurrent moves.** "only three of 924 interleavings of six alternating turns per side work" (`DRIVE:GAMMA` §6).
- **A takeover needs a past witness.** In the seven-participant relay, "H was the unique qualifying witness at E's earlier action", and three added vertices are necessary "for this fixed old graph, chosen prefix and immediate takeover predicate" (`DRIVE:WITNESS` §1).
- **A derived profile does not admit itself.** "This derived ninth profile is already algebraically present in the first eight-dimensional space." "A roster supplied by the compiler is not a derivation of enlistment." (`DRIVE:CROSSINGS` §5).
- **The crossing opens a later request but does not choose it.** "a crossing opens a later request that was not readable from immediate permissions. It does not choose the request or create a new independent variable." (`DRIVE:CROSSINGS` §1).
""",
13: """**Drive, Dec 22–23.**
- A receiver replay checked recovered `.obl` programs with an independent parser: "Across 175 recovered .obl paths it verified 525 force judgments", matching "the original reported **33,492 output bit comparisons**, in 168 force judgments." No native interpreter was run there either (`DRIVE:WITNESS` §4).
- Compiler defect, preserved: a historical certificate "widened budget zero to budget one"; "The emitted certificate is evidence of a failure, not a proof of the false statement." (`DRIVE:WITNESS` §2).
""",
15: """**Drive, Dec 22–23.** "when an ambiguity subspace H of dimension k is in the radical of the internal alternating pairing U, every generated comparison probe using only U is blind to H." Separating it needs "at least k independent comparison directions." (`DRIVE:PROOFBANK` §2).

""",
18: """**Drive, Dec 22–23.** Dec 20 release contract: "require W→L, (R,L)→Q, (R,Q)→L. If R can be lost, substitute constant R, giving L↔Q". Minimum storage rose "from 87 to 102 bits" under that rule (`DRIVE:PREHISTORY` §8).

""",
20: """**Drive, Dec 22–23.** "At the cited three-bit weak signal 0.0001, Wyner cost ~0.000291 bits; running that optimizer with arbitrary selectable labels costs ~1.859151 bits/update, while a different generator gives a feasible execution upper bound 0.004664." (`DRIVE:EXECUTION` §VI).

""",
}
for n,txt in add.items():
    m=re.search(r'^## %d\. '%n, s, re.M); assert m,n
    i=m.end()
    j1=s.find('**6. Open.**', i); j2=s.find('**2 to 6.**', i); nxt=s.find('\n## ', i)
    cands=[j for j in (j1,j2) if j!=-1 and j<nxt]
    if n in (15,18,20):
        j=s.find('**2 to 6.**', i) if (s.find('**2 to 6.**', i)!=-1 and s.find('**2 to 6.**', i)<nxt) else nxt+1
        if n==20: j=nxt+1
    else:
        j=min(cands)
    s=s[:j]+txt+("\n" if not txt.endswith("\n\n") else "")+s[j:]
# what could not check: update drive bullet
old="- **The five Drive syntheses** (Dec 22 to 23) are not in this repo. I used them only through the checked quotes in WRITE-UP (Q98 to Q168) and the prior tests."
new="- **The Drive files** were read in full through the Drive connector on Dec 23 (ten Markdown syntheses, listed under the citation key). Their zips, the v11 master (15 parts, 11.3 GB) and the verification kit were not opened."
assert s.count(old)==1; s=s.replace(old,new)
open(p,'w').write(s)
