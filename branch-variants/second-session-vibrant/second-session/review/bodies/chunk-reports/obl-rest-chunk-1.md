# obl-rest, chunk 1 of 1: what 1-obl-language (session dossiers) holds that the thread lacks

Agent-written, 2026-12-23. Statuses are the sources' own. No proof was rebuilt and nothing from the collection was run. Items are most important first.

1. One memory reused versus one word at a time. Two damped reflections aS0, bS1. Every single word needs 3 classical states when ab<=1/sqrt3; one reusable 3-state memory exists only if a^-2+b^-2>=4, else 4 states (a qubit-like real cell: dimension 2). Written; Python checks reported.
   ids: [J-extra-001-036, J-extra-000-053] | date: 10 Dec (BM-001 to 005); dossier 21 Dec | kind: result | thread: lacks | section: 3.9 (memory) and bridge 1 (anticommuting readings)
2. Exact error of the best 3-state fake of that 24-entry table: delta=lambda*r_s/2, r_s=(4s+1-sqrt(4s^2+8s+7))/6, exactly while lambda<=1/(sqrt(D_s)cos15deg+1+r_s), D_s=(1+r_s)^2+r_s^2. At lambda=1/2 the law breaks at s*=0.753936165235. s in (1/sqrt2,1]. Written.
   ids: [J-extra-001-037] | date: 21 Dec (BM-006) | kind: result | thread: lacks | section: 3.9
3. Many anticommuting reflections: each word and each pair needs at most 4 classical states, but one memory serving all r needs 2^(r+1-nu(r)) undamped (4,8,16,16,32,32,32,32,64 for r=2..10; nu(r) is as the source writes it), against quantum dimension 2^floor(r/2). Written plus computer search.
   ids: [J-extra-000-053] | date: 21 Dec | kind: result | thread: lacks | section: 3.9, 'With the sign'
4. Cycle-chord rigidity: if row-stochastic U,V (k>=3) have UV=w0 I+w1 C_k with both weights positive, U or V is a permutation. So below angle pi/k a common memory needs at least k+1 states where each word needs k. The written proof contains visible mid-proof restarts.
   ids: [J-extra-001-038, J-extra-000-053] | date: 21 Dec | kind: result | thread: lacks | section: 3.9
5. A 24-entry one-step table cannot certify more than 5 states: an explicit 6-state model fits it with zero error for any contractions, using one-shot preparation tags. Two-step continuations are mandatory. Three generalisations to k states were refuted this way, by trace collapse at k>=4, and by a 4-kite above angle pi/k.
   ids: [A-obl-005-049, J-extra-000-053] | date: 21 Dec | kind: counter-model | thread: lacks | section: 3.9 (predicting is cheaper than running)
6. Fusion rules alone force no memory: fresh random bits, thrown away, realise the Ising fusion D^2=(I+G)/2 and an S3 one. Memory bounds need one reused state between preparation and readout.
   ids: [J-extra-001-036] | date: 21 Dec | kind: counter-model | thread: lacks | section: 3.4 (Ising line) and 3.9
7. Checked forgetting: states are equal when every action word gives the same permissions, effects and final observation ('permission to perform an action must itself count as observable'). A new-interface state update without extra data exists iff the old record refines the new equivalence; a fibre splitting into c classes needs ceil(log2 c) more bits. Lean by dossier's account.
   ids: [J-extra-001-044, A-obl-005-042, J-extra-000-052] | date: 21 Dec (design written from 10 Dec) | kind: named thing | thread: lacks | section: 3.12 and 3.9
8. Contextual full abstraction: under sealed boundary wiring, a component's local record is safe with every partner exactly when equal records have equal guarded futures, checked in O(|S1||A1|+|S2||A2|) without building the product. Lean by the dossier's account.
   ids: [A-obl-005-043, A-obl-005-047] | date: 21 Dec | kind: result | thread: lacks | section: 3.13 (meeting) and 3.9
9. Local compression does not compose: two real-cone cells each have 3 local coordinates but together 10, not 9, because Y(x)Y becomes visible. Per cell keep the parity pair (3,1); a connected block of m cells has (4^m+2^m)/2 coordinates: 3,10,36,136. Lean in part by the dossier's account.
   ids: [A-obl-005-047, J-extra-000-052, J-extra-001-036] | date: 10 to 21 Dec | kind: result | thread: lacks | section: 3.5 and 3.9
10. Approval example: six states; 2 classes for {approve,revoke}, 5 for {select,revoke}, 6 for all three, with two states split only at depth 2. My reading: this holds only in the Lean model, which drops the effect. The .obl spec has approve emit audit_log(target), which would split them at depth 1.
   ids: [A-obl-005-044, A-obl-005-045, A-obl-005-046] | date: 21 Dec | kind: counter-model | thread: lacks | section: 3.9
11. Signed words under a fixed finite menu of two-sided interactions W -> L W R, reading the high phase bit: least memory is exactly 1+rank over F2 of one row per interaction, at any width; two words that differ at all differ at once or after one interaction. Rank argument not formalised.
   ids: [A-obl-004-056] | date: 18 Dec | kind: result | thread: lacks | section: 3.9, 'With the sign'
12. Three participants give the quaternion group: composite encounters P=LRR, Q=RRL (difference coordinates over F3) satisfy P^2=Q^2=(PQ)^2=-I and PQ=-QP, with no sign register or table supplied. Internal comparisons see 4 futures; one retained original comparison gives 8.
   ids: [A-obl-005-036] | date: 18 Dec | kind: result | thread: lacks | section: 3.3, 'Does the comparison force the sign?'
13. The crossing from one demand: the actor passes through x with the total effect on every probe unchanged. Then T_a T_x = T_y T_a forces y=T_a(x), so R(a,x)=(T_a(x),a). The braid rule need not be posited; the pass-through demand is still a real assumption.
   ids: [A-obl-005-036, A-obl-005-034] | date: 18 Dec | kind: result | thread: holds partly | section: 3.11 (the crossing is an identity between turns)
14. The composition law is not forced: infinitely many continuation laws keep the same comparisons, fusion, reversal and substitution, and one experiment returns N_k=1+2(2+k)^2 classes for even k: 1, 9, 33 at k=-2,0,2. One probe question picks the original law inside that family.
   ids: [A-obl-004-046] | date: 12 Dec results, restated 18 Dec | kind: counter-model | thread: lacks | section: 3.11 and gap list (section 7)
15. No deterministic, commutative, single-valued merge on is / is not / both / neither respects both dualities: merging is with is not must be both-or-neither by one and is-or-is-not by the other. A two-output merge (meet, join) escapes; it is a choice, not forced.
   ids: [J-extra-001-017, J-extra-001-018] | date: 10 Dec | kind: counter-model | thread: lacks | section: 3.4
16. A 10 Dec chat chose the braid B(x,y)=(s_x(y),x), where s_x keeps x's pair and swaps the other: the four-element dihedral quandle, (2x-y mod 4, x), 'not uniquely forced'. It is the same law that [ST-B014-047] (19 Dec) derives from five conditions. The match of the two is my reading of the formulas.
   ids: [J-extra-001-019] | date: 10 Dec | kind: join | thread: lacks | section: 3.11 (crossing law) | later: ST-B014-047 derives the law under five named conditions
17. What compaction may forget depends on the allowed future. Two occurrences, 16 pairs, meet-join record: 9 states suffice for repeated full twists; single crossings need 13, with witness (is,neither),(neither,is). 'The static ontology alone cannot determine it.'
   ids: [J-extra-001-020, J-extra-001-021] | date: 10 Dec | kind: result | thread: lacks | section: 3.9 (the list of later questions sets the count)
18. With n occurrences and full twists on any pair, least exact states for n=2..7 are 9, 56, 233, 972, 3981, 16144, against field totals (n+1)^2. Addressing every occurrence leaves almost no compression. The 21 Dec dossier calls these braiding counts; the source says arbitrary-pair full twists.
   ids: [J-extra-001-022] | date: 10 Dec | kind: counter-model | thread: lacks | section: 3.9
19. Privacy is not isolation: separate computational sovereignty, informational privacy and environmental isolation; only the first two were required. If A can encode into the shared surroundings what B reliably recovers, a channel exists although no message is sent.
   ids: [J-extra-001-013, J-extra-001-015, J-extra-001-024] | date: 10 Dec | kind: formulation | thread: lacks | section: 3.13
20. Pairwise meeting graphs lose the wiring: a star {ab,ac,ad} and a triangle {ab,bc,ca} give the same triangle of who meets whom, but tr(A[B,C]) is 0 on the star and -8[a,b][b,c][c,a] on the triangle.
   ids: [J-extra-001-016, W5-L05-e1] | date: 10 Dec idea; 21 Dec ledger | kind: counter-model | thread: holds partly | section: 3.13 (ports as hyperedges)
21. Boundary as nilpotent cone: A(x,z,t)=[[z,x-t],[x+t,-z]] has A^2=(x^2+z^2-t^2)I, so inside, boundary and outside are the sign of A^2, and ports are the lines A keeps. The finite cylinder needs an extra boundedness rule.
   ids: [J-extra-001-033, J-extra-001-034, L07-obl-language-058] | date: 10 Dec | kind: formulation | thread: holds partly | section: 3.5 (ports)
22. The exact 45 degrees needs one added assumption: equal information weight for the radial and height channels (c1=c2), for instance by the Fisher/Bures metric. The four distinctions alone fix neither the cone nor the angle.
   ids: [J-extra-001-029, J-extra-001-027, L07-obl-language-058] | date: 10 Dec | kind: formulation | thread: holds partly | section: 3.5 and the 45 degree cone row of section 5 | later: v6: the locked file names no angle (thread's own index)
23. Permanent problem: largest dimension of a space of total-sum-zero n x n matrices with perm(J+X)=n! throughout. 2n-3 <= max <= 2n-2 (quadratic form of signature ((n-1)^2,2n-2)); excluding 2n-2 is open. A claimed cubic Tr(X^3) is false; six citations for it were fabricated.
   ids: [J-extra-001-050, J-extra-001-049] | date: 10 Dec | kind: result | thread: lacks | section: 3.15 or a new row of section 5 (outside targets)
24. Tip of the cone as a physics question: a conical defect's angle and flux are protected data; the boundary condition at the tip is a separate choice. At 45 degrees a Dirac field needs none while the flux is within 0.1464 of an integer (order test a=|j|/alpha<1/2). Scalar rows checked once.
   ids: [02-obl-language-00136] | date: 10 Dec session | kind: result | thread: lacks | section: 3.15 and 3.5 (what sits at the tip)
25. A fork left open: the plan makes contact vanish at cosine 1/2. Singlet pairings of four spins overlap at exactly 60 degrees; Majorana pairings, whose pairing operators anticommute, at 45 degrees. Which models the cell is undecided.
   ids: [J-extra-001-059] | date: 10 Dec | kind: formulation | thread: lacks | section: 3.5 (the angle) and 3.4
26. A boundary in the fusion-3-category sense is not fixed by a Lagrangian subgroup alone: extra refinement data is needed, and with it Z2 has more than three topological boundaries. A link from the 45 degree cone to Ising sqrt2 is analogy only.
   ids: [J-extra-001-052, J-extra-001-053, 02-obl-language-00137] | date: 10 Dec | kind: route that failed | thread: lacks | section: 3.6
27. Three 56s checked: 216 ordered three-letter Pauli expressions give 56 likelihood functions, 20 independent, 3 source parameters; at length k the counts are C(k+5,5) types and C(k+3,3) independent. No bijection to the 56 productive operations is known.
   ids: [A-obl-004-055, W5-L05-e1] | date: 18 Dec (from 11 Dec); 21 Dec | kind: result | thread: holds partly | section: section 5, row '56 word types'
28. Half the polar rank of a function's quadratic part does not bound its AND count: a six-input function has rank six and needs only two ANDs. A later recursive cost theorem uses another argument and survives.
   ids: [A-obl-004-051] | date: 18 Dec | kind: route that failed | thread: lacks | section: 3.10, bounds as audited
29. Four-valued force logic and no clock: in Belnap FOUR, negation reverses truth order but keeps knowledge order; resetting a forced or infeasible status to free goes down in knowledge and breaks order-independence. So clock-free confluence holds only upward in knowledge; reset needs a barrier.
   ids: [W5-L05-e1] | date: 21 Dec | kind: join | thread: lacks | section: 3.7 (four force results) and 3.11 (order without a clock)
30. Open questions of the 31-word design: can an agent exist whose two ports nobody shares; can `change` be removed as a primitive by encoding arbitrary inputs into four boundary marks without smuggling in a product. The first is allowed by the current code; neither is settled.
   ids: [A-obl-004-065, W5-L05-e1] | date: 18 to 21 Dec | kind: formulation | thread: lacks | section: section 7 (gaps)

## Names that the section 5 tables lack

- Checked forgetting (guard-completed congruence; theorems C1, M1, C2, C3; oblc)
- Boundary memory BM-001 to BM-006: wordwise against common reusable memory
- Minimax phase transition s*=0.753936
- Sub-harmonic cycle-chord rigidity
- Clifford memory staircase (Bott periods)
- Val4 boundary seals and the rank-3 chirality obstruction
- One-port monotone trap and the two-port branch diamond
- R4 dihedral quandle braid
- Meet-join merge compaction
- Shared-port commutator theorem and the nilpotent cone
- Harmonic quadruple lift
- FortyFive.lean: quartic bulk and fold kernel
- Constant-permanent subspace problem
- Conical defects and the apex boundary condition
- Singlet 60 / Majorana 45 fork
- Three-encounter quaternion construction
- Signed compiler (1 + GF(2) rank)
- Star against triangle hypergraph invariant
- NoIdleState (no state without two distinct active ends)
- Single-port Borel trap (composing two wires needs degree four)
- The 31-word sealed-session design (name is in a section 5 row only as not taken up)

## Where the thread is wrong against this body

Nowhere found. Several rows hold the point only in part (marked above).

## Not read

- Every line of the chunk index (462 passages) was read. Records with an empty summary were printed only to their first 420 characters.
- Source files opened only in part: the two 21 Dec dossiers (conjecture and counterexample chapters, section 03 of the second one, part of its full dossier), the two upstream transcripts (short passages), the Gemini PDF and the example-9 PDF (passages found by search), approval_full.obl, a few lines of CheckedForgetting.lean.
- Not opened: foam.pdf (beyond one search), frontier.pdf, emergent_cone.pdf and lang.pdf (relied on their records and the dossier's account), the flagship monograph PDF, the HTML atlas, machine indexes, screenshots, verification scripts, the other Lean files.
- No proof of BM-001 to BM-006, the cycle-chord theorem, or the permanent bounds was checked.
- The merge argument (item on is / is not) was followed by reading it; the Approval caveat is my reading of the spec against the Lean text.
