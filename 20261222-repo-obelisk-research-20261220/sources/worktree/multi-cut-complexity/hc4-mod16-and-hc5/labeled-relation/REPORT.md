# Labeled wire relations and quadratic closure

On an affine slice of the complete four-variable 3-CNF sign template, let x₀,…,x₇ be the activations of the eight signed clauses on variables 1,2,3. Let x₈ activate one clause on 1,2,4. Fix every other activation to zero. The selected clause involving variable 4 can be satisfied by selecting variable 4, so the UNSAT target is U=x₀⋯x₇. This slice contains 512 inputs.

Let V be the F₂ vector space of Boolean functions on these inputs. For an XOR-AND circuit define W as the span in V of 1, all input coordinate functions, and every computed AND wire. This is a labeled input-to-wire relation: two functions are identified only when their values agree for each labeled input. Define W² as the span of all pointwise products ab with a,b in W.

## An invariant under sharing and cancellation

In the standard XOR-AND straight-line model every available wire is in W. A further AND of any two available affine combinations lies in W². Reusing a wire and cancellation by XOR are already included. An affine output equal to U requires U∈W. If U∉W but U∈W², then U can be formed as a sum of products of available wires, though membership alone does not imply that a single product suffices. If U∈W² but cannot be expressed as one product modulo W, its exact additional-gate cost may exceed one.

This is a conditional linear-algebraic invariant for a particular realized wire space. It is not a lower bound on the number of gates needed to reach every possible W.

Consider the common shared products x₀x₁, x₀x₁x₂, …, P=x₀⋯x₆. Add either F=Px₇ or G=Px₈. The labeled space W has dimension 17 in both circuits. Their quadratic spaces W² have dimension 74 in both circuits. Nevertheless U∈W for F and U∉W for G, while U∈W² in both cases. In the second case a single AND computes Px₇, giving the exact additional cost one for forming U as an affine output from the existing gates. Zero gates cannot work because U∉W. This proof permits unrestricted use of existing wires and arbitrary XORs.

Since the labeled record includes the inputs, an unrestricted truth-table decoder can compute U from that record already. The one-gate cost applies to the **affine output and XOR-AND continuation model**. Separately, a record retaining only the intermediate product wires, without the raw inputs, has a concrete collision at inputs 127 and 255. Adding x₇ separates that pair. The native recovery result is scoped to those two supplied records, not to a free decoder that sees all nine inputs.

## The potential fails its adversarial test

One might hope to charge each AND gate by the increase in dim W². On n free input bits, let W be the affine functions and add the single AND wire x₀x₁. The original W² is spanned by squarefree monomials of degree at most two. The enlarged W² also contains the n−2 independent cubic monomials x₀x₁xⱼ for j≥2. No other new monomials occur. Hence a single AND increases dim W² by exactly n−2. This proves that this potential has no constant per-gate increment, even with a single non-reused gate. For n=9, the exact dimensions are 46 and 53.

This is the precise point at which an attempted amortized lower bound using the raw quadratic-span dimension fails. Arbitrary input-to-wire labels repair the earlier histogram collision, but that additional information does not by itself price computation.

## Complete-template circuit control

For all four triples T⊆{0,1,2,3}, assign an activation bit A[T,p] to each forbidden assignment p to T. For a full assignment a, the clause-violation indicator is the OR of A[T,a|T] over the four triples. The template is UNSAT exactly when this indicator equals 1 for all sixteen assignments a.

The resulting straight-line circuit uses three ANDs per four-input OR and fifteen ANDs to combine the sixteen indicators, for 63 ANDs. XOR and constants are free. `analyze.py` constructs that circuit and compares it to independent assignment enumeration on 10,002 fixed-seed full-template inputs. The correctness of the construction on all 2³² activation strings follows directly from the displayed Boolean identity, rather than from sampling. The circuit is a finite m=4 upper bound and is not an asymptotic polynomial-time SAT algorithm.

## Obelisk results and scope

Core `boolean` verifies all 512 values of every shared intermediate and both final wires. Core `finite` and local `recovery` verify the supplied collision and a one-bit repair. Requests, replies and expected core digests are included. Exact ranks are independently computed over F₂ from 512-bit truth tables by `analyze.py`. The general span and dimension arguments above are written proofs. This run did not execute the full Obelisk algorithm or Lean formalization, and does not prove a superlinear lower bound.

The remaining question is whether a target-dependent invariant can bound **the total effect** of a gate on all future relations, including the n−2 simultaneous cubic directions shown above. The unrestricted labeled evaluation relation itself contains the complete circuit computation. A general certificate that it cannot contain the SAT target after polynomially many products is precisely what remains to be established.
