# Two charged residents suffice for signed reciprocal feedback

[Executable words](data/machine.json) · [Native specimen](data/Contact.obl) · [Compiler and replay](build.py) · [Lean components](Proof.lean) · [Test totals](logs/build.log)

## 1. What is forced

**Theorem.** On the [original eight closure bank](SWITCH.md) there is a fixed-word F18 machine with two changing grade residents and 13 named fixed actors from production. Starting with the second resident at grade 1, its attainable command boundaries are exactly the 304 oriented cases of the minimum signed lift. It realizes the two consultations A,C and the new command K. The latter performs A then C exactly on a joint grade hit, otherwise identity. It uses a live comparison in both directions, restores the borrowed bit before the final orientation correction, and is reversible on every admitted start. No precomputed nonlinear column is supplied. Two mutable grade slots are minimal. On these boundary coordinates both contact directions are necessary. An independent reversible hit meter needs one additional reusable slot. An irreversible perfect record of every elementary hit makes the same K impossible on this encoding, however many initially fixed helpers are used.

### Cases and commands

Write a=B(1,x), c=B(7,x), f=B(2,x), r=B(34,x), s=f+r=B(32,x), J=ac. Store the **raw** odd grade x and the marker

    y = 1 + 2t + 6e,    t=0 unless a=c=0.

Here scalars multiply masks and addition is XOR. The four marker values in order (t,e)=00,01,10,11 are 1,7,3,5. The [search](build.py) enumerates the odd roles, two-turn pairs and readers, finding e=B(39,y), t=B(1,y). Pair V=(2,4) flips e. Pair F=(2,27) flips t. Pair H=(1,7) adds t to e. This follows by evaluating each turn on the four grades. These are bit operations internal to the derivation. Only F18 acts during execution.

The [switch lemma](SWITCH.md) compiles products of comparison bits as controls of these pairs. Concatenating controls on the same involution implements their XOR. Compute the following increments from the *incoming* values. All omitted coordinates are unchanged.

| Command | x | Δt | Δe |
|---|---|---|---|
| A | T₁x | (1+a)(1+c) | f+ar |
| C | T₇x | 0 | t+(1+c)f |
| U | x | 0 | J |
| D | apply H to x if e | 0 | 0 |

For A,C update the marker first, then turn the grade. C uses H on y once. U is the reversible joint test. D uses the marker as an actor on x through the switch with reader 39. These words have no scheduling branch or lookup of the running state. The hit bits a,c are constant under every listed boundary action, and under H on x. Only the intermediate machine states of complete commands are private. The formulas agree with the [Master II optimal loader](../routed/LIFT.md) by substituting θ=c, i=t+(1+c)f and j=f+ar. A toggles i by 1+c, C toggles j by c. A adds j to e, C adds i. Thus both square to identity and their two orders differ by the sheet flip Z. The two operations are permutations of the full 304 cases. The replay compares every image with the independent prior native release.

One fixed grade x with a=c=0 cannot itself supply a second value of t at that grade. Here the A command **creates** the other value from the blank by an actual specified excursion of y. On any grade ACAC flips e. On a silent grade ACAC and A give both t values on both sheets. Breadth-first expansion from the 120 blank-marker starts finds all 304 cases in at most three commands, with some requiring three. This is reachability from the set, not a common initializer selecting an arbitrary unknown state. The 120 odd values of a single slot cannot inject 304 cases. The second grade is a genuine supplied resource. Even allowing a single arbitrary eight-bit mask would give only 256 values.

### Reciprocal contact and the correction it forces

The following is the program for K, in time order.

1. Apply U to write e+J.
2. Apply D using that changed bit.
3. Apply U again. The same J is still available, so e is restored.
4. Apply D using the restored bit. The two return contacts have together applied H exactly when J=1.
5. At the new x′ add J(1+s′) to e by the two switches J and J·B(32,x′).

On 11, H sends x to x+6 and s′=s+1. The last increment is s, precisely the orientation of A followed by C there. Off 11 the whole word fixes the case. Therefore K²=U and K⁴=I. Omitting step 5 keeps **all 304 grades correct** and gives **24 wrong oriented answers**. For instance x=2,t=e=0 returns grade 4 and needs e=1. The joint test is readable from U at a prepared e=0. Reading an arbitrary unknown e instead is a different experiment.

There is an independent topological lower bound here. On the specified encoding suppose there is only one-way traffic, even through further work residents starting at constants. If y cannot influence x, then x undergoes a fixed linear map by the [Papers 18 triangular argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/Feedback.md) **on an acyclic graph**. But the odd hot triple 2,32,34 with 2+32=34 goes to 4,32,34. If x cannot influence y, then starting from marker 1 the two grades 1 and 2 cannot produce different markers. Hence no acyclic graph works and on two slots both arrows are necessary. No assertion that a cycle solely within an expanded work system is insufficient follows from this argument.

### Spectral closure

Now additionally allow normalized differences of the two sheets, arbitrary input states in this signed sector, and the [Master II sharp terminal menu](../routed/LIFT.md). The sector has dimension 152. J is a diagonal profile projector in the observed algebra, since comparing f before and after the two generators gives a and c. It commutes with both. In ordinary operator convention K=(I−J)+J C A, and U=I−2J. Thus K, U, all their spectral projections and all word pullbacks already belong to the algebra. The original tests are still present, so the optimal sharp service remains D=12. A fully resolved audit raises the price to [152](scale/SCALE.md). D as a temporary return contact in the program is not itself an offered terminal spectral test.

Supplying a marker read in the classical oriented experiment and simultaneously treating it as a nondisturbing read on the negative sector would be invalid. In the latter experiment evidence of the central sign needs a prepared relative phase and interference-sensitive test. Equal-weight mixtures are not primitives. Forgetting the physical sheet sectors also admits a commuting lift with the same grade updates.

## 2. What is supplied

The device is a finite reversible mathematical machine. Give each permitted role the listed address and supply copies of needed actors from the [three production layers](../routed/LIFT.md), fixed command order, launch values and actual actuation. The core uses fixed grades 1,2,3,4,5,7,8,16,27,32,34,35,39. Optional instruments have their own actor union within the same 120 grades. Availability alone does not install an independent copy. A command in progress excludes unlisted concurrent consultations. An interrupted prefix can be reversed if its instruction position and current state are available. Neither issuance, power, duration, continuous physical identity nor noise-free contact is obtained from these equations. Work below is counted in attempted single-target turns including misses.

## 3. Minimum repair and matching costs

### A meter whose own output can be removed

At a monitored primitive Tₓy require an independent bit m on its own resident 1+6m. It must equal m+B(x,y) at the recording cut, with both operands unchanged. Execute the primitive, then invert the recording word. Because B(x,Tₓy)=B(x,y), m returns for either old value. The recording cut is real in the mathematical trajectory. The bit can control a reversible consultation. It cannot have been permanently copied to an arbitrary environment.

A fixed actor uses the single-comparison switch. For two live operands the original basis eᵢ has odd B-duals dᵢ with masks (22,41,73,134,97,146,148,104). The native table verifies B(eᵢ,dⱼ)=δᵢⱼ. Hence

    B(x,y)= Σᵢ B(eᵢ,x) B(dᵢ,y).

Switch V on the meter for each product. This uses exactly eight separable binary products, optimal for XOR sums of terms g(x)h(y) on the full 120 by 120 bank. Indeed the comparison matrix has rank eight over the binary field, already on the eight axes. Each term has rank at most one. This is not a lower bound on arbitrary F18 programs. The meter takes 1,912 turns before reversal. We check both starts on all 14,400 pairs. A universal independent meter with both old bit values requires at least three odd slots by 120²·2>120². The construction uses exactly three. With a blank meter only, the bound is for the declared separate-address interface.

| Core command | Turns | Min–max actual hits | Complete hit labels | With each core turn metered and unmetered |
|---|---:|---:|---:|---:|
| A | 615 | 205–383 | 120 | 797,059 |
| C | 281 | 103–179 | 48 | 362,421 |
| K | 1,384 | 462–886 | 124 | 1,743,616 |

The time figures are upper bounds, computed from the actual lists. Per-contact metering uses a private reversible coupling, with no further escaping outputs from its own substeps. The count is one level of instrumentation. Requiring every instrument instruction to have its own strictly later recording instruction permits no finite nonempty completion. The same obstruction applies to cleanup instructions. This separates a closed reversible interaction from postulating a source of permanent memory.

### A universal no-go at this boundary

Consider the C-linked pair (x,y)=(2,1),(5,1). They agree on the marker and their only nonzero resident difference is 7. K must send them to (4,7),(3,1). Their new marker difference is 6. For a common fixed F18 transcript every fixed-actor hit translates both cases identically and every resident hit adds one difference row to another. The span of resident differences therefore stays fixed. This is the [logged span invariant](../routed/CLEAN.md), with its [Lean projection lemma](../routed/Logged.lean). Since 6 is outside the span of 7, some hit must distinguish the two. The same argument applies to the opposite sheet representatives.

For a perfect irreversible recorder, even a sheet-sensitive implementation cannot preserve the intended pure negative-sector output on each basis ray unless its two sheet logs agree. Under that necessary condition the split above destroys coherence across a required C edge. The outputs remain connected by C up to sign, since AC anticommutes with C on 11. Their two opposite superpositions have distinct ideal C spectral answers but identical dephased answers. No output-only recovery can distinguish them. Extra work initialized to constants cannot alter the argument. A selector fed by the input, other preloaded varying slots or a reversible storage device changes its premises.

### Joint service on one installed machine

Reserve four further binary residents for the [16-state public return detector](return/RETURN.md), and one serial bit for the [64-symbol robust audit](scale/SCALE.md). All use 1 and 7. Launch the tracker (z,u,p)=(0,1,0) and compute J into the fourth slot with U on a blank. A toggles u by p and z by one. C toggles p and then z by u. K performs the two instructions conditionally on J. Each toggle is a fixed word from the switch lemma. No external data-dependent skip occurs. The tracker is readable with B(39,·). Its three-bit identity and odd tests select return or refusal. No output measurement is included in the slot count.

The compiled monitor adds 52,52,588 turns per A,C,K. Launch and unload cost 232 each. The word (AKCK)⁴ gives AC four times on each sector, since on 11 each K substitutes AC. The first common reset among these four blocks is the fourth. On all 304 cases the oriented source, tracker and blank return together after **20,240** attempts including launch and unload. This counts the seven-slot configuration without the separate hit meter. The serial reader uses 3,576 additional turns per full exposure. It computes R=(1+a)r, then toggles the output by one of six invariant comparisons at each step of a cyclic Gray ordering, finally undoing R. Only the 64 specified endpoints can escape. The replay checks each emitted symbol at all 120 grades, each monitor update on all 16 states, and the combined reset. Since the symbols are orbit invariant and the public tracker depends only on J and the issued word, this composes after every prefix. The meter can use an eighth slot with the earlier elementary wrapping rule, relabelling its operands and output. No protected comparison leaves it. The classically executed return detector, detector samples, optional quantum read and the physical receiver are separately charged.

## 4. Next irreducible reduction

An honest sealed interaction is enough for the mathematics. To infer occurrence from observed endpoints would require excluding omitted misses, hidden substitutions and stopped histories. The [return proof](return/RETURN.md) gives the exact privacy boundary and the conditional root schedule. The [detector proof](scale/SCALE.md) supplies a calibrated signal requirement. A physical law must say which receiver is actually coupled through all cuts, with what minimum gain and when the next pulse is committed. No finite truth table about allowed acts decides that.
