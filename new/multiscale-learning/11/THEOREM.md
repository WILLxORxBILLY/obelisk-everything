# XI · Borrow an unknown distinction and return it intact

## Admissible experiment

Three independently chosen grades in the eight-port Banks model. Let A have rows 22,41,73,134,97,146,148,104 as binary masks, low bit first. Write B(u,v)=uᵀAv over F₂. The ordered interaction is

    Tᵤ(v) = v + B(u,v)u.

A lap means A through B in actor→target notation (A→B), then B→C on the live result, then C→A. All labels refer to the same material registers each lap. We also allow signed words of pair turns on specified positions at the algebraic level. The installed cam order is fixed to those three forward interactions. Grades and the spectator are promised at completed turns. During a turn the spectator can change. We make no simultaneous independent access promise.

X implemented a special orbit by indexing it. Here the same layout takes every initial triple, including zero, duplicates and linear dependencies. No phase of that orbit occurs in the layout. A shaft phase sequences *which contacts can occur*, independent of data. Supply of directed work and the mechanics of engagement are additional assumptions.

## Collision and sharp repair

Pair comparisons q=(AB,AC,BC) update by the old opposite-edge toggle. They form a closed scale for arbitrary internal turns, inverses and internal probes, by induction. They lose essential information for grade delivery. For example (1,2,8) and (1,2,1) both start at 101, remain internally indistinguishable forever and have different least grade periods 16 and 8. A probe p4 on C already separates them.

The off-diagonal comparison matrix here is symmetric, alternating and nonsingular. The basis certificate below proves nonsingularity. For every nonzero q choose a specified positive edge. Its first member has 255 choices, its second has 128. Those members are independent and their two functionals are independent. The third grade has exactly 64 choices. Thus each of seven nonzero fibers has 2,088,960 elements. Subtraction gives 2,154,496 in the silent fiber. This includes zero and mutually silent independent triples.

Any two different grade triples differ on at least one of the eight basis probes on a single slot. Allowing these readouts forces all 2²⁴ records, even if one performs a common reversible update before reading. A fixed-width repair **alongside** q needs 22 further bits since the silent fiber alone exceeds 2²¹. Enumerating each fiber attains that bound. Three separate q bits plus the repair cost 25 bits. Storing the three grades directly costs 24, the unrestricted minimum. No preexisting trajectory or ordinal is needed. A future-answer quotient descends through a reduction precisely when equal reduced records remain equal under every admitted continuation at all requested answers. For q alone this holds internally and fails with the external probes. The two-row difference L=[1,−1] gives squared defect one under L*L on a separating binary reply, so worst-case absolute error from a common real prediction is at least 1/2, attained by the midpoint. With per-answer error ε the separation is at least max(0,1−2ε).

## Reversible borrowing theorem

Let τ be an involution on an arbitrary target set, f a binary question, b a bit of unknown value. Only two primitives are supplied.

    K(v,b) = (v, b XOR f(v))
    W(v,b) = (τᵇ(v), b)

**K W K W in execution order implements (τᶠ⁽ᵛ⁾(v),b) for every v and b if and only if fτ=f.** After K W the temporary state is (τ^(b XOR f(v)) v, b XOR f(v)). Invariance makes the second K restore b. The second W leaves net exponent f(v). Conversely take b=1 XOR f(v). The first W applies τ. Restoration by the second K forces equality of the two questions. This is checked with no finite-size restriction in Contact.lean.

The four-block length is optimal in this grammar if some f-positive point is moved. Restrict to that invariant two-point orbit. Here K toggles b and W adds b to the position bit. Restoring b requires an even number of K's. Changing the position for both b values needs an even positive number of W's and both b polarities, hence at least two K's and two W's. Adjacent equal primitives cancel. Either alternating order works. This is a restricted lower bound. For instance a known clean bit permits K W K. A one-pass K W shortcut gives the wrong target on 65,280 of the 131,072 pair/borrow inputs. If τ swaps two states and f distinguishes them, the desired target map itself collapses two states.

Set τ(v)=v+u and f(v)=B(u,v). The exact enabling identity is B(u,v+u)=B(u,v) by alternation. Borrow the first physical bit of the third register. It can contain real information, and returns with exactly its original binary value. No clean ancilla, measurement, parity latch or erase operation is required. An extra independently initialized bit is unnecessary. **This is a three-register implementation of a two-register law.** A prohibition on transient access to the third register changes the resource contract. An independent dirty bit would suffice there.

## Local contacts and the native lift

Use columns P=(1,2,64,128,20,73,40,146). The stored coordinates x satisfy grade=Px. Direct pairing gives (PᵀAP)ᵢⱼ=1 exactly when j=i XOR 1. Contact.lean checks all 64 entries. This proves P invertible, makes encoding an ordinary fixed linear change of basis, and preserves every future turn and inverse by conjugacy. Loading and reading this basis are paid boundary operations. The input map never uses the other two grades.

Each physical contact has two separate retaining stops x,y and a distinct wheel z. Its conditional quarter-turn has logical action z←z XOR xy. In the ordinary grade algebra one can lift this contact explicitly. Store the three bits on the p0 line in the expression fixture. Define D(s,r)=s+Tᵣ(s). Then

    m=D(y p0,p1)=y p1
    n=D(x p0,m)=xy p1
    z p0 + D(n,p0) = (z XOR xy)p0.

This uses only other and turn on grades before observation. Contacts.obl realizes it on all 96 contact opportunities per lap for eight full triples. Each bit coming out of one operation is a direct input to later operations. A separate native sweep compares all 65,536 direct pairs. The identity is exact at the contact boundary. The metal does not have to represent the transient names of the lifted expression.

For actor x, target y and borrowed bit b the installed word is

    K    for i=0…7, b ← b XOR xᵢ yᵢ₍ₓₒᵣ₎₁
    W    for i=0…7 in parallel, yᵢ ← yᵢ XOR xᵢ b
    K    repeat the same eight serial contacts on the changed target
    W    repeat the same parallel contact bank

The K subscript on y means index i XOR 1. Every block reads stable controls. The W contacts commute since they have disjoint writes and no written control. The serial K contacts commute algebraically but coincident mechanical lifts on one bar would realize a maximum and lose parity. For x=y=3 in wheel coordinates the first two requests both fire, giving parity zero and maximum one. With b=0 a merged first K would spuriously flip both target bits.

Rank gives sharp costs here. A K realized as a sum of products of one linear actor reading and one linear target reading needs at least rank(A)=8 products. Each contributes rank ≤1. A W using one bit flip per product requires eight products on an all-ones actor. Thus four full blocks in this grammar cost at least 32 contact opportunities per turn, achieved with 16 reusable rods. A single parity wheel accepting one hit per index step and eight independent output wheels give the 18-step schedule. These costs extend to nonsingular alternating dimension d using a paired basis, giving 4d opportunities and 2d+2 steps per turn. For a radical one must retain any radical component of the actor in W when full grade output is demanded.

## Composition and a second physical return

Restore the borrowed bit before changing roles. Induction gives exact grade transport at every turn for arbitrary triples. Reversing the order of the three logical turns realizes the inverse. The actual fixed drive provides forward laps. By the period classification below fifteen additional forward laps implement the inverse of one lap on grade states. This statement does not reverse time, dissipated energy or each microscopic mechanical trajectory.

For q=000 all grades stay fixed. With one positive edge only that edge's directed turn acts each lap, so the period is two. With at least two positives the four q values cycle. At 101 write a,b,c for the current grades. Composing four laps gives (b+c,a+b+c,a+b) and eight give (c,b,a). Thus rank two gives period eight and rank three gives sixteen. Transport to 101 first in the other active cases. At 101, rank two means c=a, one of 64 choices given a,b. This predicts respectively 2,154,496, 6,266,880, 130,560 and 8,225,280 starts at periods 1,2,8,16. These agree with the independent complete enumeration.

There is a further distinction on hardware. A quarter-turn wheel at orientation r in Z/4 stores r mod 2. All contact commands factor through parity. On a grade cycle of length p the number of hits on every wheel is even. It follows that the **marked** orientation period at lap ports is either p or 2p. It doubles exactly when some hit count is 2 mod 4. The hit sequence repeats because its controls see only parity. The argument covers all choices of initial half-turn offsets. An unmarked perfectly twofold symmetric wheel can instead identify opposite orientations. Neither description guarantees exact return of analog errors or wear.

| Grade period | Marked period | Grade starts |
|---:|---:|---:|
|1|1|315,392|
|1|2|1,839,104|
|2|4|6,266,880|
|8|8|65,536|
|8|16|65,024|
|16|16|1,986,560|
|16|32|6,238,720|

For (1,1,0) the grades are still and the marks change. For (65,2,1) marks take 32 laps. A claim of complete material restoration based only on grade observations would fail. The physical classification concerns indexed orientations within their allowed tolerance classes and a common cam home position.

## Costs and interpretation

A direct state-space machine for the same complete-grade task needs 24 binary data positions. In paired coordinates a conventional synchronous calculation uses eight products and seven XORs for B, eight products to mask x and eight XORs to update y per turn, plus old operand availability, fanout, storage and scheduling. A two-layer threshold implementation of each contact can form AND(x,y) then alongside z use OR and AND of z and that product and threshold their difference in a third layer. This explicit construction costs four threshold evaluations per contact plus copied bypasses, state storage and the same schedule. A deterministic predictive machine with arbitrary grade probes has 2²⁴ distinguishable states. Internal-only prediction has eight. These compare exact functions under matched history. No training advantage, efficiency or measured rate follows.

Here each lap has 54 crank cycles, 96 contact opportunities and 24 wheel states. There are exactly 402,653,184 successful quarter-turn requests across all starting grade triples over one lap, an arithmetic mean of 24 and peak of 72. Count all 54 cycles even for zero data, including idle crank, follower, brake and linkage work. A mark-sensitive service costs additional distinctions. See BUILD.md for what the contact model requires of hardware.
