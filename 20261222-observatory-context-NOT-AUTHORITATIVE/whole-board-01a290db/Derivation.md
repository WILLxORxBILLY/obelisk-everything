# When can another expression witness a derivation?

[Whole board](Board.md) · [Try the receiver](index.html) · [Compiler](compile_wiring.py) · [Crossings](coherence.py) · [Two expressions](encounter.py)

**Status.** New written derivation with exact finite checks. This interprets several existing works together. It supplies an interaction and an observation. It is outside the frozen sources and has no Lean or native certification. The finite module, signed product, crossing and record results have separate sources cited below. The links between them and the receiver are the contributions of this pass.

## 1 · The same equations govern two different permissions

Use [CodePair](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/CodePair.lean) and [RamondSign](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/RamondSign.lean). In M = (ℤ/4)⁴ write q(a,b)=a·b and β for its polar form. In V = M/2M write Q and B for the reductions. Coordinates are a₁,a₂,b₁,b₂. A bar denotes reduction. For an odd self-dual subgroup C, define

    D(C) = { c̄ | c ∈ C, q(c)=2 }.
    S(C) = { w ∈ V | β(2w,c)=q(c) for every c ∈ C }.

The order-two representative is 2w. We require the **same** w across a collection of boundaries. This is an extra compatibility demand, stronger than a common translated Ramond state. [The previous finite derivation](../boundary-20261219-1910/Junction.md) explains the 72 ordered pairs with positive Ramond overlap and no common shadow.

Now read [Grand-Weave IV, Lift §§1–3](../Grand-Weave-01a28996/Fourth/Lift.md) with [F18](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md). For r ≠ 0 set Tᵣx=x+B(r,x)r. A signed product over V here means an associative group with two representatives per label, central sign −1, label addition and order reversal sign (−1)^B. We require a product automorphism fixing the sign above each requested turn. We do not initially require the lifts to satisfy relations with each other.

**Claim.** Common shadows 2w correspond bijectively to the possible square functions of such signed products admitting every turn in the union of the D(C). This concerns the square functions, with the labels fixed. There can be many choices of representatives and automorphisms.

*Proof.* On C the form β vanishes, q is additive and even, and q(c)/2 descends to the binary image since q(2x)=0. It is a nonzero functional there. Its one-set spans the image because every element in the zero-set is a sum of two elements in the one-set. Hence S(C) imposes exactly B(w,r)=1 on D(C). All those r have Q(r)=0.

In the signed product let the square over x be (−1)^p(x). Squaring a product gives p(x+y)=p(x)+p(y)+B(x,y). Therefore p=Q+B(w,·) for a unique w by nondegeneracy. Direct expansion gives

    p(Tᵣx) + p(x) = B(r,x)(1+p(r)).

A lift requires p(r)=1. Conversely choose a bilinear f with diagonal p and f+fᵀ=B, by taking the diagonal coefficients and one triangle. The product adds the labels and adds f(x,y) to the two sign bits. The defect f(Tᵣx,Tᵣy)+f(x,y) is alternating. Its upper triangle defines a quadratic correction to the sign bit with exactly this polarization. This gives the automorphism. Since Q(r)=0 on D(C), the conditions are identical. ∎

This explains *why* three individually admissible requests 1000, 0100, 1100 can fail together. Their first two labels are silent to each other and sum to the third. Two negative squares force the third square positive. Every pair passes. The obstruction is to a single choice of signed multiplication serving those demands. A binary turn remains well defined. [Lift §3](../Grand-Weave-01a28996/Fourth/Lift.md) gives the larger alternative with four representatives per label. The argument uses the positive requirements D(C). Requiring **every** nonzero reduction in C to lift would also demand a negative square on the third label in a rank-two image, which is impossible.

## 2 · Coherent crossings on the actual module

Hold the original Q fixed. Of the fifteen nonzero binary turns, exactly the six with Q(r)=1 lift to linear q-preserving maps on M. Necessity follows by reducing q and applying the previous identity. For sufficiency choose any u over r. Its q is a unit. Use the reflection

    Lᵤ(v) = v − β(v,u) q(u)⁻¹ u.

Expansion of q(v−ku) gives q(v)−kβ(v,u)+k²q(u). The last two terms cancel. Since β(u,u)=2q(u), Lᵤ is involutive. Its reduction is Tᵣ and Lᵤ(2w)=2Tᵣw. It transports S(C) to S(LᵤC). In the two-cell Pauli reading these are precisely the six fermionic labels, while the nine nonzero Q=0 labels give the bosonic square. See [LagrangianSquare](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/LagrangianSquare.lean). This is a statement about preserving one specified refinement. It does not forbid bosonic interactions.

The [F19 crossing](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) asks whether an actor can pass another factor with the same total transformation. Conjugating reflections gives Lᵤ Lᵥ Lᵤ = L_{Lᵤv}. To choose one reflection per binary actor require

    [L_{uₐ} u_b] = [u_{Tₐb}]     for every pair a,b,

where brackets identify u and −u. They describe distinct reflections because the image of I−Lᵤ is the line generated by u, whose generators are ±u. Each label has eight choices. Lifting the binary digits unchanged fails already at 0101 and 0111. The transformed representative is 0313, outside ±0111, even though the two binary actors commute.

**Finite classification.** The six labels split under positive comparison into triangles

    0101   1011   1110           0111   1010   1101.

Each triangle admits 32 of its 8³ assignments. Checking the remaining cross equations on 32² pairs leaves **64 simultaneous assignments**. [The enumerator](coherence.py) checks each resulting crossing on all 256 vectors too. This classifies reflection assignments only.

A linear change of frame invisible on V has the form I+2A. It preserves q exactly when B(x,Ax)=0 for every x. Equivalently B(x,Ay) is alternating, so its six independent coefficients enumerate all 64 such frame changes. Acting on the assignments gives **four orbits of 16**. Each triangle has a constant q(u) because its actors conjugate one another. The two values, each 1 or 3, distinguish the four orbits exactly. This equivalence holds with the binary labels fixed. [Check output](coherence.txt)

**How a participant could read those two values.** For a matched input and its own return y=Lᵤv,

    q(v−y) = q(u)  when B(v̄,r)=1, and 0 otherwise.

Indeed v−y is a multiple of u whose coefficient is odd in the first case and even in the second. Their squares are 1 and 0 modulo four. Thus a single active comparison on each triangle determines the orbit. Each comparison returns one binary choice on active inputs, so two are necessary for this menu. The same v=0100 works for 0101 and 0111 and belongs to odd boundaries 19 and 33 (zero-based file indices).

For an anonymous uniform input on the 128 active vectors the entire returned distribution is uniform on the same set, for every lift. So is the input distribution. Independently pairing them gives the same counts 5,120, 4,096, 3,072, 4,096 for readings 0 through 3 under every lift. The matched relation alone reveals a value absent from either marginal. With a known input the observer already holds a reference. The calculation requires joint access to the pair or a device computing the indicated function. It does not establish such a detector in the physical sandwich.

## 3 · What the expression can compact

Take w to index the possible square functions, not to name an agent. The current state is a set S of still admissible w. The initial state is V. We admit two kinds of commands in this finite interpretation.

* Aᵣ, Q(r)=0 and r≠0, retains w with B(w,r)=1. This imposes a demand for a lift. It does not execute the demanded turn.
* Tₐ, Q(a)=1, transports S by Tₐ. This changes the frame of the earlier demands relative to later ones. Transport of the chosen refinement generally changes w. If one instead requires **the same** p to survive an executed turn, then p(a)=1 implies Tₐw=w for these a. That stricter model would erase the effect used below.

The only public reply is nonemptiness after a requested word. Failure is absorbing. No hidden time variable enters. The nine singleton demands suffice because every one occurs among the 45 groups and every double demand factors. The data input is [the earlier list of bases](../boundary-20261219-1910/data.json). [The checker](compile_wiring.py) reconstructs the subgroups, verifies self-duality and all 16 defining equations for each, and closes the commands independently.

There are 113 reachable states, including V, the empty set and every nonzero singleton. Any two differ on a nonzero element unless the only difference is zero. Only V contains zero, and every other state has at most eight elements. Thus a reachable singleton separates any two by further demands. This is the minimal state for future replies in [F22’s sense](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md).

But a wire offered to someone else has an input. Every word acts by S ↦ R ∩ gS. Here R is the output on V and g belongs to the 36 permutations generated by the six turns. Composition gives R′ ∩ g′R and g′g. Every pair is achievable by turns followed by demands. The exact representation keeps just the partial map from each surviving output in R to its input under g⁻¹. Different domains of outputs are separated on V. For an output with different preimages, prepare one preimage and test the output with singleton demands. The zero label never moves. Thus these partial maps are necessary and sufficient for substitution between arbitrary prefixes and suffixes. This specializes [v8 §2](/Users/will/Developer/obelisk-v8/SPEC.md#L55) and [IndexTheorem §1](../grand-synthesis-1218-d/IndexTheorem.md) to irreversible demands.

| Number surviving | 0 | 1 | 2 | 4 | 8 | 16 | Total |
|---|---:|---:|---:|---:|---:|---:|---:|
| Present states | 1 | 15 | 51 | 36 | 9 | 1 | 113 |
| Distinct reusable programs | 1 | 99 | 765 | 972 | 324 | 36 | 2,197 |

I counted the maps by both constructions, first all R and g, then direct closure by command composition. The sets agree. [Output](results.txt). Seven and twelve bits respectively suffice for fixed-width identifiers with a shared table. These are logical counts. A closed reversible implementation faces the separate predecessor costs in [Five](five/Report.md).

## 4 · One encounter supplies the next test

[Run the receiver](index.html) · [Source](encounter.py) · [Output](encounter.txt)

Here is an explicit **supplied transducer**. The producer receives an active pair, computes d=q(v−y), and offers a wire. For d=1 it offers A1000. For d=3 it offers T0101 followed by A1000. Its own blank output in both cases is the same eight possibilities. Any future test on that output agrees. The receiver has only a Boolean query on the offered wire. It prepares A0100 and finishes with A1100.

* Without the turn, w must satisfy w₄=1, w₃=1 and w₃+w₄=1. Impossible.
* T0101 interchanges w₂ and w₄. With it, the final constraints become w₂=1, w₃=1, w₄=0. The two final possibilities are 0110 and 1110.

Either preparation or final test alone gives identical nonempty replies. Just 8 of the 81 ordered pairs of single demands distinguish the programs. This gives a concrete, metric-free sense of relative access. A witness with more admissible preparations and tests can distinguish weakly more wires. It does not define a distance or a probability of contact.

The 4,096 cases are the two selected actors × 16 lifts each × 128 active inputs. Repeating the construction for both actors exposes all four orbits. The code checks a function-level separation of roles, without operating-system isolation. It uses classical data and supplies the detector, the bit-to-command rule and the legal context. The rule could be reversed, or replaced by a constant and the entire external witness would disappear. This is where a law selecting actual interactions still matters.

A further distinction survives even this compiler. For T0101, representatives 0123 and 2123 can each occur in coherent assignments. They take boundary 0 to 19 and 24 respectively. Both targets impose the same two shadow requirements. A receiver who needs the full subgroup must keep a richer record. The four frame classes, 113 states, and 2,197 programs answer different questions.

All three Python files run under Python 3 with the standard library. Run each from this folder. They read the previously generated boundary bases. No old native request is executed.
