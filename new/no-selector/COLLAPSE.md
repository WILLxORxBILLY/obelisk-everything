# Erase every route, including the choice of whom to interact with

The [older identity field](../separate-ancestry/ACT.md) was unique among fully moving fields **on a chosen tree**. Remove that tree. The following is a test of candidate assignments. It starts without a chosen edge, a prescribed turn, or an occurrence assumption.

Let H be a connected family of at least two distinct nonzero binary profiles, closed under positive production. Work in the separated span of H (quotient its radical if needed, and identify coincident labels there). Write x ~ y for B(x,y)=1. Each candidate assigns a profile F(x) to each label x.

## Local noncreation implies a global dichotomy

Ask only these two compatibility questions.

* Is F(x) silent at x, meaning B(x,F(x))=0?
* For any x ~ y, if an individual linear probe sees no difference between x and y, does that same probe see no difference between F(x) and F(y)? Quantify over all generated probes, with no pooled record.

**The only solutions are the zero field and the identity field.** In particular if the assignment preserves even one actual difference, every label carries itself. If the premise is that distinction and act are identical, the identity field is the relevant solution. There is no independent random choice of where it moves. There is also no deduction of a first instant.

These are tests on a proposed realization. F2 alone does not prescribe a map F or require a physical system to obey the tests. Below we derive both properties independently for route-independent agreement with the F18 expressions.

**Proof.** The second requirement forces F(x)+F(y) to be either zero or x+y. Indeed a different nonzero vector gives a functional independent of comparison with x+y, hence a probe killing the latter and seeing the former. Equivalently, every hot edge has exactly one of two equalities

    F(x)=F(y)               or              F(x)+x=F(y)+y.

In any triangle all three edges have the same equality. Two have the same type, and transitivity gives it on the third. Any two edges x ~ y and x ~ z agree in type. If y,z meet, use their triangle. Otherwise w=x+z belongs to H and meets x, y and z. Use the two triangles through x,w. Connectedness propagates this to every edge. Thus F is constant or F(x)+x is constant. The first requirement in either case kills that constant by separation against H. Both solutions pass the tests. No finiteness assumption was used.

[Lean](Collapse.lean) proves the triangle, propagation, dichotomy and elimination of the constant in comparison coordinates. It takes the two alternatives as Cover. Its common-neighbour hypothesis holds here. For a shortest path starting x,a,b,c of length at least three, the absent chords imply a+b meets x and c, shortening it. Adjacent vertices have their product as common neighbour. A vertex has a neighbour by connectedness.

## What all native descriptions agree on

Instead of the two tests, require that all possible one-turn descriptions of the same label agree:

    F(y)=T_{x+y}(F(x))    for each x ~ y.

This is a simultaneous system of equations on possible descriptions. It never schedules these edges. The turn adds either zero or x+y, giving the two alternatives directly. If F is constant w, it is fixed by all actors. If F(x)=x+w, use T_{x+y}(x)=y and linearity to obtain the same conclusion for w. Every label b appears as an actor since for a neighbour a the hot edge a ~ a+b has sum b. Thus w=0. This proves the same dichotomy without imposing self-silence of F separately.

The activity choice is consequently **one global bit**. In the moving solution every hot pair changes, and every profile is the output of a change. The entire compatibility relation contains both directions on every edge. It cannot be an acyclic history. Keeping only a proper directed selection reintroduces the very information removed. The algebraic identity of an act and its profile is consistent with this result. Applying the act at a particular time is an additional semantics.

## The price of checking agreement

For a finite family spanning rank r, solve along any spanning tree of hot edges using the involutive turns. Its reference value can be any of 2^r vectors. Every other edge gives homogeneous linear tests of agreement on that reference. The solution space has size two by the theorem. Thus the complete test system has rank **r−1**. Exactly r−1 independent scalar loop checks suffice and are necessary among linear checks, even adaptively on the all-zero transcript. These checks decide consistency. They can never recover the last bit. A nonlinear oracle for consistency is outside this cost model.

[coherence.py](coherence.py) uses a tree only as an elimination order. It transports the basis by native produce and turn, asks force for loop discrepancies and selects independent rows from those answers. A contiguous trial of early loops failed to span the full bank. The replay spreads 96 queries over the triangle list before elimination. Exhaustive substitution then tests every edge against all 256 references. Reference 1 is an arbitrary coordinate choice.

| Family | Edges | Tree equations | Extra scalar checks | Surviving reference masks |
|---|---:|---:|---:|---|
| Positive closure | 3,360 | 119 | 7 | 0, 1 |
| Full | 16,320 | 254 | 7 | 0, 1 |

[Native basis transport](data/SpineFull.obl) · [Loop acquisition](data/AskLoopFull.obl) · [Derivation and seven deletion controls](data/SurviveFull.obl) · [Independent Swift Core check](data/RepairFull.json) · [Ledger](data/coherence.json). At both sizes force on the consistency fibre rejects both compulsory activity and compulsory silence. Core minimizes over the supplied seven columns. Rank proves the more general price. Dense elimination needs O(m r²) binary work for m scalar rows and O(r²) pivot storage. The exhaustive control spends O(2^r) word operations per edge using a doubling table.
