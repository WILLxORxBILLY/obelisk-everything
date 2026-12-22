# What survives a return?

Obelisk • A synthesis of the crossing investigation • 16–18 December 2026

Two operations bring the fields back to the same visible place. Have they returned to the same state? The first question in this session was how to tell. The last was what the answer implies about the boundary that composed them.

The most revealing example takes four writes. Apply the block twice and both visible records are back in place, while all four persistent high bits have changed. Apply it twice more and even those bits return. Every future visible readout in the specified language misses the halfway change. A comparison of two histories can expose it as a relative sign. Whether that sign belongs to the boundary itself or to a program built on top of it is the question that finally connects the whole investigation.

**The mathematical object to carry forward is a space of composable histories together with its permitted tests, its identified generating operations and the comparisons between ways of composing them.** For a fixed future question we can often prove exactly which parts may be forgotten. A different future operation can require a finer record. Even the complete set of attainable operations can forget where they came from.

That last claim is now a theorem for the rational model. The two bulk classes can give exactly the same set of coefficient maps, including every program obtained by arbitrarily many compositions. The native crossing and the admissible one-site fold still distinguish them. This is an exact instance of the recovery problem with which the session began. [S01] [S40] [S42] [S43]

## 1. The smallest useful starting point

There are three levels of starting data. Treating any one as if it supplied the next was the main source of overstatement.

| Level | Data being supplied | What can be asked |
|---|---|---|
| Relational premise | Two roles or fields, a distinction and a possible interaction at their boundary | Which laws are compatible with the premise? |
| Operational model | Allowed preparations, updates, compositions, reusable records and observable replies | Which histories can a sufficient record identify? |
| Decorated boundary | A group, boundary subgroups, cochains, lines and comparison equations | Which composites exist, which comparisons are coherent, and what survives a change of representative? |

Even the first row is a description of the motivating premise. It specifies no cardinality, XOR law, quantum state space, positive extension to a partner, or particular cohomology class. Calling the other rows explicit models lets us use their strongest results without attributing their hypotheses to the premise.

### The irreducible record for a question

Let h be a history, r(h) a record and q(h) a required answer. The core Obelisk theorem says a decoder on attainable records exists precisely when

    r(h) = r(k)  implies  q(h) = q(k).

A failing pair is a collision. If a further reading repairs it, that reading must separate the pair. For a whole set of continuations, replace the target by the function sending each permitted context to its answer. The resulting equivalence is

    h ≡ k   iff   for every allowed context c,  answer(c[h]) = answer(c[k]).

When the contexts are closed under further composition, equivalent histories still agree after another allowed operation. The equivalence classes themselves give a sufficient summary. Any exact summary has to separate different classes. This proves minimality up to relabeling for that task. Include the empty test when today's answer matters. Include both left and right environments when separately stored pieces must be substitutable on both sides. With restricted legality, track which continuations are allowed too.

This explains why the session contains several different, correct minimum state counts. The questions differ. It also explains the limit of the method. If two devices implement the same answers in every admitted context, no test built from those contexts can establish that their internal memories are physically identical. [S09] [S18] [S26] [S28] [S30]

### The primitive comparison and the four-valued model

The collection's signed comparison on four counts uses, up to sign,

    H = [ 0   0  −1  −1 ]
        [ 0   0  −1   1 ]
        [ 1   1   0   0 ]
        [ 1  −1   0   0 ]      H² = −2I.

The complete double contrast is 4Hm. A second application of H gives −8m. For the binary construction, first extract the primitive comparison by dividing out four. Directly reducing 4H modulo two would lose everything. The primitive form reduces through x = m₁+m₂ and y = m₃+m₄ modulo two to the alternating pairing B(u,v) = xᵤyᵥ + yᵤxᵥ. [S01]

Use V = {0,A,B,C} = 𝔽₂², with C = A+B. On precisely this carrier, active otherness, meaning two different nonzero records, is B on all sixteen pairs. The transformations sₐ(y) = y+B(y,a)a are involutions. Two different active controls compose to a three-cycle on A,B,C. The cycle is generated internally. Whether it lifts through an extension is a separate question. [S10]

The native product F has three cases. A zero input gives zero, equal nonzero inputs return that value, and distinct active inputs return their XOR. Hence on distinct active pairs,

    F(F(x,y),y) = x,        F(x,F(x,y)) = y.

With just the two variables, zero, XOR, F and the specified equality and otherness branches, finite expressions on those pairs reduce to 0, x, y or F(x,y). The two legal next mixed responses are already present. A record of the encounter can still lose which field produces which response. [S19] [S20]

## 2. How order becomes memory

A four-write commutator compares two orders using the coupling itself. With P updating x by F(r,y) and Q updating d by F(x,y), PQPQ restores the other registers and changes d by r when y is active. The sign of an interference experiment requires coherent preparation and measurement. Register-only data also admit complete phase erasure. [S05]

An even smaller model exposes the group law. A port stores (m,s), and the two available components are

    M(m,s) = (m+1,s),       S(m,s) = (m,s+m)       over 𝔽₂.

Both are involutions. Their product has order four. Its square flips only s. The eight transformations form D₈. Closing a word asks whether it has a fixed port value. Allowing surrounding compositions gives eight distinct future profiles. Three bits store the result. Six fixed tests or four adaptive tests on fresh copies are sharp. Removing the marking operation can eliminate this memory demand. [S07] [S08] [S09]

The relation is reflection-symmetric. The placement of a change relative to a component can still be detected. This gives a direction relative to the interaction, while reversal of the entire arrangement remains possible. Neither an external clock nor a preferred arrow of time was derived.

### Three different group objects

| Carrier | Meaning | Where the sign enters |
|---|---|---|
| V of size 4 | Visible displacement | The alternating pairing detects active otherness |
| E of size 8 | Extension or transport classes | The square of an odd exchange may be central |
| G = Q₈ × C₂ of size 16 | Marked reusable history and the chosen ambient bulk group | Quaternion sign and extra history parity are different coordinates |

For clarity use τ for the extension parameter, t for the extra central history element, z for the quaternion sign and w for the normalized bulk bit. With the cyclic subgroup, cosets and inversion action fixed, the two normalized products are

    (i,e)(j,f) = (i + (−1)ᵉ j + 2τef mod 4, e+f mod 2).

For τ=0 an odd element squares to the identity. For τ=1 it squares to z. These are D₈ and Q₈ respectively. Any homomorphism from the original port D₈ into Q₈ loses the port sign. Transition to the second law changes composition. It is impossible to get it by merely relabeling the first. [S09]

Two tests select τ=1 in this family. The three-cycle must lift to an automorphism, or the endpoint from a known preparation must distinguish the same odd exchange twice from doing nothing. In D₈, one nonzero central coset contains order-four elements and two contain involutions. They cannot be cycled by an automorphism. In the round-trip test the zero branch has a collision repairable by one bit. Without the known starting point the test changes. [S10]

In the regular marked history, a=(i,1), b=(j,1), c=(k,1). The endpoint of ab is (k,0), so c(ab)⁻¹=t=(1,1). Reversing order can instead change z=(−1,0). This gives the two independent jobs of the central bits. One remembers order. The other distinguishes a direct event from its construction. The exchange U sends t to zt. It does not destroy the wall test. [S01] [S03] [S04]

### What actually selects regular history

The sixteen-state machine supplies two four-valued records, three visible translations, repeat and triangle tests and constraints on reuse. Under the stated tests, requiring a product of stored endpoints to determine the stored product forces reachability and reversibility even for initially arbitrary updates. Without that premise the two results ABC and BAC can differ and then merge under the next C. The carrier size and local tests were supplied throughout. [S18]

Within the reusable family, exactly one or all three direct-versus-composed distinctions can survive. Two successful tests force the third. The C₄ ⋊ C₄ example keeps a privileged one. The broader classification includes Q₁₆ and M₁₆ rivals too. Repeat persistence at every preparation matters in the triangle-versus-repeat criterion. Noncommutation of merely some pair admits a Pauli rival in the earlier group-count problem. These are tests on different families. [S02] [S10] [S14] [S15]

Every reusable group history can act by conjugation. A stronger operation changes each letter X of an already stored word to dX, where d=(AB)(BA)⁻¹. If C=AB in the record, descending this substitution to endpoints would require dAB=dAdB. Cancellation would give d=1. No amount of subsequent computation on that endpoint can repair the missing distinction. [S16] [S17]

| Storing the endpoint and the changed word's endpoint | Minimum joint states |
|---|---:|
| Regular marked quaternion case | 16 |
| Asymmetric case with a central involutory order difference | 32 |
| Remaining asymmetric case | 64 |

Under the formation hypotheses, disabling mixed encounters disconnects a previously reachable transition precisely in the regular case. A nonconstant report invariant under nonmixed steps then carries one bit. This is a way of testing whether mixed participation matters to reachability. The premise that it has to matter remains independent. [S18]

## 3. When two descriptions genuinely share a law

One of the most important checks in the session was to run the same commands through different multiplications. With the regular return machine fixed, take any three legal boundary transports in the classified model. A shared binary observation that detects an order change forces a common eight-class quotient. An equivalent test asks for exactly seven different outcomes among the nine ordered two-letter products. The quotient is, up to relabeling, (q,e) ↦ q · z^(ke) for one of k=0,1. Each quotient forgets one bit. Together they recover all sixteen histories. [S11] [S15]

This resolves a seeming contradiction. History can distinguish C from both AB and BA, even though its compatible transport quotient must identify C with one of them. In the regular return setting, a shared order-sensitive reading forces quaternion transport. In the larger reusable family one asymmetric history can support a compatible reading. Two inequivalent readings of the same decorated boundary characterize regular history together with C76. Alternatively, the constituent substitution and one shared reading suffice. [S14] [S15] [S17]

With independent transport laws, AABB can restore the return record while flipping the transport sign. Among 336 order-sensitive assignments per branch, none of the dihedral assignments and only 48 quaternion assignments fit in sixteen states. The others need 32. A fifth bit can store the discrepancy if it reads the fields. No collection of separately command-driven registers of size at most three suffices in the independent model. An independent four-state register can work. The way memory is updated matters as much as its cardinality. [S11] [S12]

In the one-bit repair model six command probes detect a differing update. Coherent execution can reduce interference while the stored classical value remains unreadable to later field-only tests. A local change of basis can expose it even at zero twist. Thus feedback, value readback and bulk selection answer three different questions. [S13]

### The state, the transition and the living pair

Strict handoff replaces one active participant by the mixed result. In a fixed preparation sector the endpoint alone has sixteen values. The actual write, observed through its two endpoints, has 48. A specified field's next reply together with that write takes 48 states in the regular machine and 96 in its rivals. BACB and BABAB in the explicit rival reach the same transition (0,2) → (2,2) with opposite participant assignments. Arbitrarily long finite sliding windows can fail. [S19] [S20]

If both commands exchange the output slots, both machine families can achieve 48. If only one does, both require 96. Within the tested device language, a local return plus a restriction of joint reachability singles out the in-place routing and regular history. Absolute field names cannot be recovered when both initial orders are hidden. A field identified by what it initially carried supplies a relative reference.

A sufficient record for one experiment can be an insufficient record for another. That is why the 48-state result and the earlier sixteen-state composition theorem coexist.

## 4. The geometry that became a junction

Write the rational depths as (a,b). The meridian chart has radial coordinate b and height 1−a. For 0<a<b≤1 the exterior cell P=(a,b) and the interior point I=(b,a) share feet A=(a,a) and B=(b,b). Here A and B name feet, independently of the command alphabet. Preserving both feet as an unordered pair and changing fields forces coordinate exchange. The geometric period is two. [S35] [S36]

A faithful sixteen-point chart need not encode who is currently participating. In an explicit C76 model a seven-handoff loop returns the observed write and both transport classes while exchanging the live pair. Seven is minimal for that preparation. Closure marked at a particular start differs from closure at some start. If uv fixes y, then vu fixes v(y). This change of cut explains why the unmarked condition, with faithfulness and at least three interface points in the specified joint model, rules out silent exchange. [S21]

There are also two genuinely different depth charts on the same regular machine with the same compatible C76 kits. Under the faithful chart, both projections, product closure and cut-invariance hypotheses, their properties are as follows. [S22]

| | Full grid | Restricted pairing |
|---|---:|---:|
| Depth values per field | 4 | 8 |
| Attained pairs | 16 of 16 | 16 of 64 |
| Coincident points | 4 | 8 |
| Nonzero directions at coincidence | 1 | 3 |
| States predicting every future coincidence | 4 | 2 |
| Depth count times prediction count | 16 | 16 |

A missing pairing is equivalent here to two independent nonzero coincidence directions. Two force all three. In the restricted chart the depths agree on a common four-valued displacement. The attained pairs form four complete two-by-two blocks. Minimizing an individual alphabet favors the full grid. Minimizing prediction memory favors the restricted one. These recommendations depend on different objectives.

When both fields can detect order, a faithful chart can be refined to exhibit all three directions while preserving the old coincidences and allowing each field to recover its old depths. Sixteen parity functions on four displacements are available. Exactly four compose. A one-direction coincidence subgroup has two graph completions whose intersection recovers precisely the original predicate. A refinement need not describe the chart already in use. [S23] [S24]

### The order bit and the limit of communication arguments

Two independent projected single writes calibrate a family of common references. The original feet coincide exactly when every compatible reference accepts. One reference by itself may falsely accept depths 3/8 and 1/8. In the six full-grid patterns the same one-bit repair both resolves that ambiguity and lets each field determine its depth under every future write. [S25]

One named-depth question sustained under composition can force eight distinguishable states on one arm and sixteen jointly. The record must actually mediate the relevant future updates. An external route to the answer defeats this argument. In the full-grid controls each depth contains a reusable bit supplying its partner's deficit. Their XOR is the unique shared binary repair up to relabeling. Each arm has one locally executable write and two needing the partner contribution. Strict successive writes differ, so any two require information in both directions. A depth trace can determine the middle transport and still leave the newest one ambiguous. [S26] [S27]

The first challenge about going in circles was justified. Given a common stream, each side can maintain a synchronized private copy. Even when the fields generate their own next command, duplicating a presentation can preserve all future observations. A logical need for joint information therefore does not identify a physical transmission mechanism. [S28] [S29] [S30]

Under strict replacement, separation of the three live inputs over an endpoint, preservation of a two-configuration family over each endpoint and participation by both slots, exactly six autonomous laws survive. These are the three nonzero graph characters and their complements. A successful orbit has sixteen endpoints and four future command phases. One example repeats ABAC while the updated slot repeats 0011. The preserved pair is equivalent to preservation of the excluded singleton. The second challenge about repetition was also justified. Existence, construction from a complete run and independence from the other premises had already been settled. [S29] [S30] [S31]

### The same six patterns have a second job

Let φ range over the four characters 0, x, y, x+y of Q₈ through its visible quotient. Put Hφ = {(q,φ(q))}. Two character graphs intersect where (φ+ψ)(q)=0. For distinct characters the kernel is cyclic of order four. Two independent character differences leave just the quaternion center.

    Four graph boundaries        Hφ                       ≅ Q₈
    Six pairwise intersections   Hφ ∩ Hψ                  ≅ C₄
    Three distinct graphs        Hφ ∩ Hψ ∩ Hχ             = {1,z}

The six one-direction coincidence subgroups are exactly those six pairwise stabilizers. The obstruction that made a chart inadequate for one purpose is precisely what lets it describe where two richer boundaries meet. This also explains the two completions and the need for unanimity. Each endpoint of an edge in this four-vertex graph gives a completion. The common edge is their intersection. The six autonomous laws have a different enumeration, three choices times two assignments. No identification follows from the matching counts. [S24] [S25] [S30] [S32]

## 5. Which information is topological?

Fix G=Q₈×C₂ and work in turns modulo one. The first two coordinates x,y factor through the visible quaternion quotient. The third p is the extra history parity. The registered representative is

    ω(g,h,k,l) = x(g)x(h)y(k)p(l) / 2    mod 1.

The comparison theorem is used for a rational cocycle f trivial on the two specified local subgroups Mᵢ and Mⱼ. This is the study's Blind hypothesis. Within that family its normalized class is zero or C76. Write w=0 or 1 accordingly. The construction does not reduce every possible physical bulk to a bit. [S02] [S04]

For this ω the restriction is nonzero exactly on the full group. Every proper subgroup, including the nonabelian ones, loses it. The nineteen subgroups produce sixteen different future profiles for unrestricted additions. Their images in 𝔽₂³ are the zero space, seven lines, seven planes and the full space. A prospective addition can complete one span without completing a different one. Hence four bits suffice and are necessary here. These sixteen subspaces are different mathematical objects from the sixteen marked histories. [S01] [S02]

On every quaternion graph the central wall test gives zero on 1 and z, and 1/2 on t and zt for C76. All four entries vanish for zero. This explains why exchanging t for zt preserves the measurement. The odd central crossing can join previously inequivalent boundary phases exactly for C76 in the gluing model. Eleven particular comparisons suffice and every deletion permits a repair. This is minimality within that family. The 345-write restored-field circuit works in both bulks. [S03] [S04]

### Computing a cocycle and requiring it in composition

The ten-write nested comparison computes the displayed representative when its marked inputs are routed appropriately. Of 27 routings, the 18 using exactly two different probes carry C76. The other nine are trivial. Running the circuit on an untwisted device does not change its intrinsic composition. A single globally reusable scalar table for triple reassociation generates a coboundary. [S05]

For a binary memory deposit R and two exterior actions χᴸ,χᴿ, comparing the routes round the pentagon after their records agree forces the correction

    K(a,b,c,d) = χᴸ(a)R(b,c,d) + R(a,b,c)χᴿ(d)    mod 2.

Only eight of 256 tested Boolean deposit laws satisfy the memory equation. In normalized readings they have form ux+vz+w′xyz. With the prescribed one-sided propagation a genuine middle dependence gives the C76 correction. Both exterior contexts can be active symmetrically and admit a zero-class repair. The clock-free port test derives relative side sensitivity under its wiring. It does not compel a universal temporal orientation. [S06] [S07]

### Where the scalar fusion construction actually gets to

The rank-one transport calculation, under its wall and decoration hypotheses, relates the extension parameter τ to w. This is the content of the end-table bridge. The ambient group G remains fixed even when a transport endomorphism group changes. [S09] [S10]

For compatible full junctions through three distinct graphs, the product has two sites and four simple endomorphism lines in either bulk. The exchanging lines square on the central stabilizer to (−1)ʷ. Thus the four-line multiplication group is V₄ at zero and C₄ at C76. This is a different endomorphism problem from the earlier eight-class D₈ versus Q₈ calculation. With unknown initial line and a single fixed exchange, four consecutive identity readings are necessary and sufficient. Alternating with the inverse destroys the diagnostic. [S32] [S33] [S34]

The scalar work constructed balanced products, associators, pentagonators, naturality and changes of representatives, including the five-input coherence check. On three junctions the two prefix bits name two copies by their sum. Either adjacent exchange changes copy. Together they preserve the copy and move within it. Four closed junctions yield two copies in each of two blocks. Agreement of all 15,360 sampled bracketings at object level alone would not give these maps. A raw displayed pentagonator phase can move under a change of representatives. The central exchange square survives. General matrix-valued multiplicity maps across all grades and semisimple completion are outside these proofs.

## 6. Crossing, mediation and coherent forgetting

For a decorated triple of distinct graphs, a full contact requires a label difference 2w modulo four. Two adjacent full contacts have total difference zero. The direct third contact is full exactly at zero. On the exterior cell and its feet, independent local offers can therefore produce the reversed pair (b,a) on that closing contact. Requiring exterior admissibility on every full contact selects C76 in that realization. But sorting the offers repairs the reversal without retained state. Allowing only overlapping intervals gives the largest safe symmetric contact relation under the local rule and hides the distinction in the guarded experiment. The uniform assignment also fails beyond two depths with fixed graph decorations or three with point-dependent decorations. [S35]

The reversal is itself a valid interior point. A better question is what happens on crossing and returning. [S36]

| Recurrence of a fixed crossing | Zero | C76 |
|---|---:|---:|
| Original geometric point | 2 | 2 |
| Comparison with identity | 2 | 4 |
| Cancellation compatible with overlapping repeats | 2 or 4 by lift | 8 |

Moving a four-step cancellation past a fifth crossing in C76 changes the phase by a half-turn. Both bulk choices admit coherent finite strings. The period distinguishes cyclic trivialization inside other strings. If an order-two coherent lift is required, the choice actually favors zero.

For an outside permutation T with T⁴=1, the scalar face sum obeys A(Tx)−A(x)=w/2 modulo one. A compatible scalar crossing exists exactly when w=0 or T has no fixed site. For a finite action on n sites with k fixed, n+k is the minimum size of a fixed-point-free refinement. A change of gauge can move the discrepancy among four entries. Comparing the complete sums for equality costs one bit. [S37]

**The meaning of “generated” changed the answer.** Projection paths must visit a foot. With copies and phase equivalences alone in the sector where z fixes the sites, every admissible scalar junction comes from such routes precisely at C76. With the constructed separable matrix splittings, both bulks generate every scalar orbit they admit. The untwisted stationary channel can itself be obtained from a boundary route. [S37] [S38]

What survives enlargement is the obstruction to a compatible single block. Four or two sites allow the indicated splittings in both bulks. One site works only at zero. Some comparisons require thirty-seconds rather than sixteenths of a turn. Coarse coefficients can manufacture a false obstruction. Requiring every equivariant merger to preserve compatibility would select zero. The opposite conclusions about generation and merging have distinct quantifiers.

## 7. The microscopic return and the response of a partner

In the persistent mixed-write model, vacancy observations on the full register space give a sequence of minimal joint summaries as the continuation horizon grows. The counts are 16, 31, 42, 44 and then 44 forever. Requiring each field to work independently with other partners instead needs sixteen visible records per field. On the paired active preparations, two writes can reveal relative orientation and one cannot. A specific clean one-bit update on an occupied record takes eight writes. Those are three different tasks. [S39]

The word dry → yrd → rxy → xry uses one extra reciprocal route beyond the original six. Call that block L. On the opposite-orientation family, including dirty initial records, L²=Z toggles the four persistent high bits and L⁴=1. From one clean example we get

    0    AB | BA    0000
    1    BA | AB    1331
    2    AB | BA    2222
    3    BA | AB    3113
    4    AB | BA    0000

Visible continuations commute with the hidden translation. The average (1+L+L²+L³)/4 projects to an invariant image. Averaging alone does not supply the sixteen individual absolute matrix units. With cyclic shifts, rational sums and binary tests, those units are available exactly when some test distinguishes a row from its opposite. In this equipped model the one-site phase-compatible fold needs both that access and zero twist.

Identify the four returns with the four homogeneous crossing rows and use the same registered exchange line twice. For every compatible comparison cell the difference c(x,x+2)−c(x,x) is 4w modulo eight. The global offset cancels. With an active half-turn representation the sign is visible in the symmetric versus antisymmetric output. A passive representation is coherent too. The construction of a relative comparison supplies neither absolute row selection nor an explanation of why the physical signal must carry that action. In the original paired language, an oriented reference set U needs U disjoint from ZU in addition to relative sign access to unlock the absolute target. An inverse exchange cancels the signal. Independently chosen inequivalent lines can manufacture it in either bulk. [S40]

### The hardest zero control

Use a rational matrix V with row and column in the four lifts. Let P₀ mask to equal sites, J shift both indices by two, X transpose V, and M return the diagonal with entries V(x,x)+V(x+2,x+2). Let T agree with P₀ on the diagonal and negate opposite-lift entries within each site. The normalized registered response with the specified scalar action is P₀ at zero and T at C76.

The two-site product and separability split, with an identity attachment and trace, give M. Enabling that coefficient operation yields

    D = M − P₀J = T X,          D X = T.

So D agrees with T on every symmetric matrix, including all real rational vector outer products. Comparing isolated real inputs of arbitrary richness cannot separate them. A partner can. Apply the map to one half of the unnormalized pair |00⟩+|22⟩ and test against |02⟩+|20⟩. The resulting quadratic form W is −2 for D and zero for T. For g(V)=Σ Aₖ V Aₖᵀ it is the sum of (Aₖ[0,2]+Aₖ[2,0])². A negative value is evidence against positivity of that extended map. It is not a negative probability. [S41] [S42]

### Four preparations, one fixed map

Test preservation of 0 and 2 twice each, then exchange of their equal superpositions + and − once each. Pool the retained weight in the 0,2 block. If A counts correct basis weight, B incorrect basis weight and P correct superposition weight, the weighted totals are wins=2A+P and retained=3(A+B). For additive maps preserving the two ordered mixed half-turn sectors,

    P + W = 2B,       2 retained − 3 wins = 3W.

Hence a finite real rational Kraus map in that sector cannot exceed two thirds when the retained total is positive. The ordinary mask attains four of six. Equal-sign adjacent pairs can be inserted and removed at arbitrary finite width without changing the alternating sum of sign bits. This preserves the bound for the specified path support. With interchange alone a separate no-mixing argument gives the same ceiling. The sign map achieves six of six. Requiring valid net Kraus form excludes D even though D passes the isolated outputs. A separate five-input uniqueness result assumes Kraus form at the outset.

For the calibrated mixture rT + (1−r)M/2 and contraction available, three prescribed input matrices force W=1−3r on an ordered imitation. At or below r=1/3 the imitation rD+(1−r)M/2 has an explicit rational Kraus realization and works for all symmetric inputs. This visibility threshold belongs to that noise law. The two-thirds score uses no such law. Neither is a finite-shot experimental confidence interval.

## 8. New result from putting the whole session together

The last answer left a question. Two coefficient algebras can have equal dimension yet contain different maps. Can an observer given every generable map, with no labels telling which was the original generator, recover the bulk?

For an admissible repeated route let 𝒜(w,c,x) be its full predicate of generable rational coefficient maps. The optional permissions c and x allow M and X respectively. The base operations are translations, site masks, the native comparison, rational sums, scalings and composition. All axes of this table are fixed in the same coordinates.

| w | c | x | M generated | X generated | Dimension | Can beat 2/3 |
|---|---|---|---|---|---:|---|
| 0 | No | No | No | No | 64 | No |
| 0 | Yes | No | Yes | No | 96 | No |
| 0 | No | Yes | No | Yes | 96 | No |
| 0 | Yes | Yes | Yes | Yes | 128 | Yes |
| 1 | Either | Either | Yes | Yes | 128 | Yes |

**The entire inclusion order is determined by the pair (w OR c, w OR x).** One generated set is contained in another exactly when each of its two bits is at most the corresponding bit of the second. The four distinct generated sets form a diamond under inclusion. The two 96-dimensional sets are incomparable. The five ways to reach dimension 128 yield literally the same set of maps. The proof uses the same codomain for both bulks and compares every map, including arbitrarily long programs. [S43]

The proof has two halves. First, M is generable exactly when w or c holds. From M one obtains the shadow D and hence the isolated-state imitation. Conversely the native sign supplies the relative units and hence X, so M=TX+P₀J. Second, X is generable exactly when w or x holds. Without either, the two mixed sectors stay separate and X exchanges them. If both M and X are generable, T is generable by DX. The unsigned mask is always available. Replace generators by their implementations and induct on programs. This gives the inclusion theorem. Testing M and X themselves gives its converse.

### What the recovery theorem now says

For fixed declared permissions c,x and any two registered repeated experiments u,v,

    menu(u) = menu(v)   iff   w(u) = w(v) or (c and x).

Both normalized branches have actual witnesses. Applying Obelisk's recovery theorem now gives an exact result about the *whole menu*, an ideal mathematical observation that need not be finitely obtainable in a laboratory.

    The unlabelled menu decodes the bulk bit   iff   not (c and x).

When both operations are enabled, the menu is constant. Intersecting that same set with any common predicate, such as finite rational Kraus form, preserves equality. Any supplemental feature that repairs recovery must do the entire job by itself. Every successful one-bit feature equals w or its complement on all these experiments. Two concrete choices are whether the native comparison equals T and whether the stationary scalar fold exists. These answer opposite ways.

This is the strongest cross-session connection. In the depth model one extra bit repaired the future of a lossy projection. Here a different bit repairs the loss of the identity of a generator after closing under operations. The shared logic is factorization through fibres. There is no justified identification of the two bits.

The proof concerns a set of maps. A named circuit, its cost, a physical implementation, the phase data on a junction and an equivalence of fusion 2-categories are richer objects. Equality of map sets proves none of those equalities. Transposition on the coefficient indices has not been identified with categorical interchange or with the four-write register exchange. Signed sums used in the synthesis need not be executable channels gate by gate.

## 9. What should be retained in the construction

The session's most durable object is a **marked composition law**. Retain the source and target boundary, the decoration, the balanced grade, the actual exchange line used, and the comparison maps through reassociation. Then specify which probes and auxiliary operations an implementation can use. This is my recommendation for the next construction, not an extra axiom declared at the beginning.

1. Start with the four graphs, six junction stabilizers and the common sign. Use the closed four-junction product with two copies in each of the identity and odd blocks. Construct the inclusions and projections of these multiplicity spaces and the actual matrix-valued associators. Test units, invertibility, naturality, changes of representative and pentagon coherence on those maps.
2. Follow the same marked exchanging line through both bracketings. Establish whether the categorical operation proposed as X acts as literal row-column transposition on the paired coefficients. Type its source and target first. Track any dualization, phase, ancillary channel or change of grade. A permutation of the sites is insufficient evidence.
3. If X and contraction are both available in the intended implementation, retire the unlabelled score as a bulk identifier. Use the native square on z or the existence of the compatible stationary fold. If X is excluded, prove exclusion for the actual generators and allowed auxiliary wires. A score strictly above two thirds then selects C76 within the stated model. A low score for one device does not exclude the availability of a better one.

The logical alternatives are sharp. There is an explicit zero example with two fields, coherent crossing, reusable records and compatible decoration. Those premises cannot force C76. There is also a specific obstruction, the nontrivial square of the native exchange, which survives every permitted representative change in the registered calculation. What could force the choice is an independent reason that this particular lift or obstruction must occur. Rephrasing an equivalent criterion as a new postulate would simply choose the answer.

## 10. Research record and limits

The original convergence review linked persistent distinctions, quantum memory, four-phase and public-record studies, GHZ and Maudlin comparisons, biological aggregation, geometry and fusion. Their common question is whether a coarse observation preserves later answers. Their experimental assumptions are different. The public-record example compared 16.82944% with about 23.79997% retained interference under a particular eight-position, 20% noise model. Neither number is the four-state crossing bound. The GHZ recalculation checked a correction, not an advance prediction. The null-line calculation did not establish a gravitational holonomy. The Claude and Gemini reviews overlap, so agreement between them cannot be counted twice. Under the checked convention there are 32 generating triples with fixed visible labels and 192 with all label orders, correcting the reported 128. [S01] [S02]

The original audit reported 1,846 matched archive declarations, 160 collected Lean files and 105 then-present research sources. These are historical checks on particular snapshots. Later standalone successes and interrupted repository-wide checks are recorded separately. In particular, the broader smoke passes in the autonomous and scalar junction rounds were interrupted. A later theorem count often includes earlier proofs. I have not summed those counts or treated historical smoke reports as current passes.

This edition covers the conversation through the request for this synthesis. The 42 previous execution segments include four interrupted ones, each followed by a continuation. There are 41 user messages, 354 progress messages and 38 final answers before the request, totaling 48,997 whitespace-separated words including mathematical markup. Seven machine-supplied user-context records are separately labeled. The verbatim reader also includes the current request. It uses the original message records, preserving repeated statements, mistakes and corrections. Tool traffic, hidden reasoning, system and developer material, and attachment bodies are outside the conversational count. The attachments are represented by their original references. The previous cross-session surveys remain historical evidence, not a new survey of every other thread.

The new Lean file imports the last study and proves 16 named results with strict standalone checks. Its main statements are inclusion, same, fixedMenu, recovery, repairs, anyRepair, oneBit, incomparable and synthesis. The numerical dimensions come from exact rational elimination, which independently checks the 64 directed inclusions on the eight flag settings. Four native Obelisk tests check the finite recovery table. The finite repair check finds two binary solutions among 256 on eight instances. The Lean theorem covers all registered experiments. Selected compiled dependencies were reused. This pass did not rebuild the full historical library or change the frozen registry.
