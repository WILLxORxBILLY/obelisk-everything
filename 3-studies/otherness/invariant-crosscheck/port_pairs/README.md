# Agreements of port exchanges

[Rotate the model and change its law](index.html) · [8,640 × 7,020 still](the-third-exchange.png) · [Main Lean statement](Sharp.lean#L107) · [Kernel checks](verified.log)

**Two exchanges agree on exactly one input if and only if exactly one exchange bears their entire disagreement profile.** The bearer fixes the two unshared anchors. Every matching rival group consists of that exchange alone.

The assumptions are the guarded [port axiom](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean) on a type P and three pairwise distinct ports. Write S(a,b) for the normalized operation with two anchors. The raw diagonal is unused. The axiom supplies no distinguished reference point. It is stronger than bare otherness.

The comparison studied here is a definition. Take the distinct-anchor maps S(a,b) as participants, identifying equal functions. For functions F and G put

$$
 B(F,G)=1 \quad\Longleftrightarrow\quad \exists!p\in P,\ F(p)=G(p).
$$

This uses only equality of the outputs of the operation. No ordering of anchors, vector space, information objective or closure condition enters the definition. The choice to ask this question of the functions is explicit. It does not prescribe a physical measurement.

## The Port Obstruction Theorem

Consider any symmetric Boolean comparison of **ports**, silent on the diagonal and unchanged by applying the same exchange to both positions. Fix a. For any b and c away from a, an exchange fixes a and sends b to c by the guarded center theorem. Thus every entry off the diagonal in a row is the same. Symmetry propagates a single positive entry to every distinct pair.

This leaves inequality as the only active possibility. The port axiom with a triple yields infinitely many ports. For inequality the difference of two rows is supported on those two ports, while each row misses only itself. The restoration criterion fails. [Proof](Probe.lean#L120)

This strengthens the earlier failure for the test “does S(a,b) ever move an input?” The change of regime is to ask a question about the exchanges already in the table. No extra port or new operation is adjoined.

## The Third Exchange Theorem

If F(p) = G(p) = q, then F(q) = G(q) = p by involutivity. A unique agreement therefore fixes p. Each exchange fixes exactly its anchors. For F = S(a,b), G = S(a,c) with a,b,c distinct, the guarded contact formula implies that agreement occurs only at a. Consequently B is also the test for two distinct exchanges sharing one fixed port.

For any test exchange T, let m(T,x) be 1 when T fixes x. The fixed-point description gives

$$
 B(T,S(a,b))=m(T,a)\oplus m(T,b).
$$

This identity is proved from the comparison. The two occurrences of m(T,a) then cancel for the pair F,G. Put W = S(b,c). For **every** T,

$$
 B(W,T)=B(F,T)\oplus B(G,T).
$$

Conversely, suppose some W has this profile. For each p choose q outside the fixed ports of F,G,W and different from p. Such q exists by the previously proved infinitude theorem, rechecked with the guarded progressions. Testing S(p,q) yields m(W,p) = m(F,p) ⊕ m(G,p). Equal exchanges would require W to fix nothing. Disjoint fixed sets would require it to fix four ports. Exactly one fixed port must be common. The same fresh test shows that equal rows imply equal fixed sets and hence equal actions. This proves uniqueness. [Derivation](Probe.lean#L67) · [Converse](Sharp.lean#L74)

### Collective restoration

Show only columns T with B(F,T) = 0. A rival is any nonempty group of existing exchanges, excluding all copies of G's full row. Its answer is yes precisely when every member says yes. W alone matches G visibly. Every hidden column reverses its answer relative to G.

The guarded [Collective.iffTest](../../../obelisk-v7/ObeliskV6/Analysis/Propagation/SymplecticPopulation.lean#L172) turns the derived closure theorem into collective restoration. Its covering lemmas imply that each member of a matching group agrees with G visibly and disagrees everywhere else. Row injectivity forces every member to equal W, even for infinite groups. [Singleton proof](Sharp.lean#L84)

## The Overlap Selection Theorem

Among rules silent on equal actions that use only the number of common fixed ports, there are two free truth values. Each of the four rules is tested in [Selection.lean](Selection.lean#L78).

| One shared | None shared | Active | Collective restoration |
|---|---|---|---|
| No | No | No | Vacuous |
| Yes | No | Yes | Yes |
| No | Yes | Yes | No |
| Yes | Yes | Yes | No |

This is a conditional uniqueness result for this family. The proof of restoration for B preceded the classification and used no demand to restore anything.

## The Paired Agreement Theorem

Distinct actions can also agree at a moved input. The return input then gives a second agreement. To construct such actions, take two different pairs interchanged by one exchange and use reciprocity. In the opposite direction, S(a,b) and S(c,S(a,b)c) never agree, by the gap clause. Both cases occur in every model with a triple. Thus even among pairs with disjoint fixed sets, unrecorded distinctions remain. [Proof](Contacts.lean)

## The Fixed Input Theorem

F and G fix a. Every expression starting at a and using F, G and the normalized ternary table stays at a by induction. W moves a. Its existence as an exchange fails to give a way of producing its answer from that single input. This restriction concerns generated expressions only. [Proof](Return.lean#L18)

## The One Probe Theorem

Fix the table and common port a. Hide b,c and supply only paired answers (F(q), G(q)) at labeled input ports q in a panel U. The target is the entire action W on P, including all future input ports. Recovery holds exactly when U contains some q different from a.

With just a, the states (b,c) and (b,S(a,b)c) both give (a,a) but their required actions already differ at a. For any other q recover the other anchor from response r by taking q if q = r, and S(q,r)a otherwise. This is reciprocity. Apply the rule separately to both answers and use the returned anchors in S. The cost is one shared input, with two responses. The table and a are known throughout. [Explicit decoder and lower bound](Return.lean#L41)

## The One Column Theorem

Fix F,G with B(F,G) = 1. The unknown is G or any rival group. The record consists of the visible columns and a supplied additional panel. The target is the single bit distinguishing the two cases. With no hidden column the singleton W collides with G. Any one hidden column suffices. The decoder compares the report with G's report on the same panel. [Exact criterion](Rivals.lean#L35)

## The Missing Fourth Port Theorem

Now vary the law on the **same labeled carrier**. Keep a,b,c fixed and give the reader the full matrix indexed by every pair of distinct anchors against every other pair. The labels of all anchors remain available. The entries are identical for every admissible law because they test incidence alone.

Let d = S(a,b)c. For any r outside {a,b,c}, conjugate the table by the transposition of d and r. This preserves the axiom and all matrix entries. The new answer to the same labeled question is r. The table therefore leaves exactly P minus {a,b,c} as possible answers.

Allow any extra tag computed from the whole model. Such a repair exists with alphabet R **if and only if** the set of possible fourth ports injects into R. Necessity follows by choosing one model per possible answer. Storing the answer itself attains the bound. This excludes any finite alphabet. The construction compares isomorphic models on fixed labels. It makes no claim about their distinguishability up to isomorphism. [Collision, range and minimum](Loss.lean#L17)

All three minimum statements directly use [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean). The record and target of each are different. Recovery is a downstream test of these records.

## The Rational Line Theorem

The full axiom has a concrete model. Use the rational projective line, represented by Option ℚ. In finite coordinates the homogeneous bracket is d(x,y) = x − y, with d(∞,y) = 1 and d(x,∞) = −1 for finite x,y. For distinct a,b the answer y to x is the unique solution of

$$
 d(a,x)d(b,y)+d(a,y)d(b,x)=0.
$$

[Line.lean](Line.lean) proves uniqueness, involution and coordinate transport. [Concrete.lean](Concrete.lean#L69) takes the first two anchors to ∞ and 0, checks all allowed samples and the complete axiom, including reversed anchor orders. [Return.lean](Return.lean#L88) instantiates restoration and gives both positive and negative distinct pairs. Rational coordinates are used only to exhibit a model.

In the viewer F = S(∞,0) and G = S(∞,1) have the finite formulas −x and 2−x. W = S(0,1) sends ∞ to 1/2. Choose **Swap −1 and 2**. The answer F(1) changes from −1 to 2. The entire comparison matrix stays fixed. Five ports and ten exchanges are drawn as a sample of the infinite system. The embedding in three dimensions is a layout choice.

## Verification and scope

* Run `sh replay.sh` in this study. It checks the earlier counterexamples and the eleven source files sequentially with Lean 4.36.0, `-j1 -DwarningAsError=true` and the read-only v7 cache. No Lake invocation. The standalone proof command with the same cache is `sh check.sh Unbounded Models Line Concrete Probe Sharp Return Contacts Rivals Selection Loss`.
* [Unbounded.lean](Unbounded.lean) reuses the [prior proof](../../forcing/axiom/Unbounded.lean) with its first import pointed to the guarded Derive module. [Models.lean](Models.lean) reuses [the earlier arithmetic](../../forcing/axiom/Models.lean). Both add dependency prints. The replay compares source texts. The 77 declarations include 15 from these two sources. [Counts](receipt.log) · [Axiom lists](verified.log) · [Earlier negative controls](fixtures.log)
* Run `node diagram.cjs` for the finite diagram checks. They cover 6,132 nonempty group cases across the two model choices, 480 input and panel settings and 1,200 rotations. [Results](diagram.log). The viewer needs no network. The diagram checks are separate from the general proofs.
* The main residual question is whether a constraint stated solely on the action of exchanges can select a comparison without restricting it to fixed-point counts or requiring restoration. The two distinct disjoint cases in the Paired Agreement Theorem show exactly where the fixed-point restriction loses information.
