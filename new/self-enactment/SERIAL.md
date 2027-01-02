# Can an order be recovered from requiring all exchanges?

In one trial round take each edge of the original cube exactly once. Its operator is the global turn about the sum of its endpoints. Fixed initial actors give a product of their 12 maps. An alternative semantics recomputes the current sum from its two slots. Because every previous global turn preserves comparison, changing bank X to X Tₑ in current coordinates gives precisely the reverse multiplication convention. Reversing the schedule bijects the two enumerations. This is a stronger trial than permission alone.

## Exhaustive census

The native rows number the vertices 0 through 7 in bit order. There are 12! = 479,001,600 ordered words. Each product preserves B. Relabelling equivariance at this table requires commuting with the 48 cube automorphisms. Translations and coordinate permutations already generate this group. The image of zero has eight choices and its three neighbours six orders. Those images determine every remaining vertex by distance. By the [rigidity argument](COLLECTIVE.md), only eight invertible distance masks need testing.

| Net action | Labelled orders | Classes after commuting independent steps | Smallest class orbit |
|---|---:|---:|---:|
| Neighbour sum B | 145,152 | 12 | 12 |
| Antipodal permutation | 452,352 | 18 | 6 |
| All asymmetric outputs | 478,404,096 | 709,986 | 6 |

There are 432,535 distinct product matrices. Identity never occurs. The only two invariant products are distance one and distance three. The parallel sum of changes has the first product as a serial realization. [Adjacency.obl](data/Adjacency.obl) and [Antipode.obl](data/Antipode.obl) replay one example each on the original evaluator. An invariant output can be specified directly without issuing a serial history.

[orders.py](orders.py) splits words into two halves. For each of 924 choices of first half, tabulate 720 orders and their multiplicities in each half. For a target K and first product P, the second must equal K P⁻¹. Reversing the first half supplies P⁻¹. Multiply multiplicities and sum. [Output](data/orders.json). This uses O(binomial(12,6)·6!·8) small matrix lookups and O(6!) live entries apart from results. [trace.cpp](trace.cpp) independently counts all products by subset dynamic programming, extending each product by every unused letter with multiplicity. For m letters this takes at most m times the number of stored subset/product pairs in updates and can have factorial growth. The two enumerations agree in [audit.py](audit.py).

## The schedule still needs a choice

Two letters are independent here exactly when their full maps commute. There are 24 noncommuting pairs. A trace class permits exchanges of adjacent independent letters. Orient each dependent pair by its word order. The resulting acyclic orientations classify traces because two linear extensions of a partial order are related by adjacent incomparable swaps. To see this, move the desired first minimal element across the incomparable letters preceding it and recurse.

The canonical enumeration rejects any appended letter that could slide left across a commuting suffix past a larger letter. After appending a, retain prior exclusions and add all smaller letters, then drop exclusions blocked by a dependency on a. This enumerates the lexicographically first extension of each orientation exactly once. For each, count the cube symmetries preserving its oriented dependencies. The orbit size is 48 divided by this stabilizer. [Full counts and examples](data/trace.txt), where mask 16 denotes an asymmetric product. The unit of cost here is orbit cardinality, with no statistical assumptions. A fully ordered word has trivial stabilizer since fixing all edges fixes every vertex.

No invariant trace exists even without enumeration. The nonempty set of possible first letters of an invariant trace would be invariant under a transitive action on the twelve edges. It must contain all edges. First letters in one trace are pairwise independent, contradicting even one dependent pair. Six orbit choices are sharp if any trace is allowed. That takes three binary hint bits in a fixed-length code under an equivariant choice convention. To realize B specifically requires twelve trace choices or four such bits. A literal labelled order costs 48 symmetry choices. These bounds do not charge hardware or prove that a schedule is installed.

The count of 710,016 traces concerns this explicit commutation equivalence. F20 itself keeps ordered enacted interactions separate. Neither ordering convention requires a first round to be executed.

## Current actors throughout a beginningless legal sequence

One could object that a later actor might no longer be the sum of its current ends. [rolling.py](rolling.py) uses the current bank at every step. Let X have current resident columns and XᵀBX=B. For an indicated edge e with incidence column s the live actor is Xs. Applying its turn to X gives X(I+ssᵀB) = X Tₑ. Thus taking the reverse of either displayed fixed-actor order realizes its product with live actors. Each intermediate comparison is preserved and the two indicated columns literally exchange. All other columns receive the global action too.

Starting from the displayed phase, the 12-step block gives the indicated involution and the second identical block restores the full ordered grade bank. [LiveSum.obl](data/LiveSum.obl) and [LiveAntipode.obl](data/LiveAntipode.obl) check all 24 contacts, 24 self-silent sums and 192 resulting columns each. The unreduced actor is recomputed each time. Intermediate columns are written using their reduced XOR masks, with each equality verified against the full separating basis. [All steps](data/LiveSumSteps.json).

Repeat this 24-step cycle in both directions. In every twelve consecutive steps each hot slot pair has acted once with its current sum. Every step is effective and any proposed first step has a predecessor. This defeats a first-act inference even from this very strong frequency requirement. It does use an ordered schedule as a countermodel to the implication from repeated activity. The simultaneous construction separately tests the case with no edge priority.
