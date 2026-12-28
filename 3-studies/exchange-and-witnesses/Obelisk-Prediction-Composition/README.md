# From public prediction to causal order

## Recommendation for this session

Determine which connections between separate uses of the public prediction experiment are physically executable by an internal charge. In particular, can a charge transfer a received distinction from one copy to the outgoing message of another, with either polarity, without a coordinator that has already chosen an order? Test the price of holding the other ports fixed, keeping the reference and routing the bit. Compare the interface where each copy is isolated, the interface with one-way coordination and the interface with independent crossings at different sites.

[The public prediction experiment](../prediction-otherness/README.md) supplies identity and complement as response tables for the X and Z probes and a constant one for Y. A second reversal can turn a constant one into zero if the result is reusable. A truth table alone does not implement that reuse. The earlier experiment has a specified schedule. Here connections impose simultaneous consistency equations. Permission to build those connections is a separate hypothesis.

## The Two-Copy Switch Theorem

Each lab sends a bit. A fixed environment W maps outgoing bits to incoming bits. A local response maps its lab's input to its output. Consistency means exactly one simultaneous assignment for every choice of local responses. No time coordinate occurs in this definition.

Set W(a,b,c)=(b AND c, a AND NOT c, 0). C determines c from a constant. With c=0, A receives zero and B receives a. With c=1, B receives zero and A receives b. This determines exactly one solution. Both arrows exist across possible contexts. They never operate simultaneously in one copy.

![Two independent selectors with crossed local responses](cross.png)

Set c=0 in copy zero and c=1 in copy one. A passes its copy-one input to its copy-zero output a. B reverses its copy-zero input to generate its copy-one output b. Clamp the unused outputs to zero. This requires a=b and b=1−a. There is no solution. Without access across copies this experiment is unavailable. At the interface admitting arbitrary inputs, two pairs (0,0) and (0,1) prove the second bit is not recoverable from the first. One extra binary distinction suffices for that local readout.

## The Joint Consistency Theorem

Let W be any finite deterministic binary wiring on n labs. Run k copies with the same wiring independently. A lab may apply any deterministic function to all of its own k inputs to choose its k outputs. It has no direct access to other labs. For two different arrays of outgoing bits U,V define D as the set of labs whose output vectors differ and E as those whose input vectors differ after applying W coordinatewise.

The k-copy wiring fails universal consistency exactly when some pair satisfies D ⊆ E.

Proof. Two solutions of the same local functions must agree in every output where the inputs coincide. Conversely, this condition lets each lab prescribe the two required answers on its two local inputs. Even constants and selecting one differing incoming coordinate, with optional complement, suffice for each output coordinate. This gives at least two solutions. To include zero solutions, fix the local functions and XOR a free offset into each output bit. Every candidate assignment solves exactly one offset choice. There are equally many assignments and offsets. Hence a zero for one offset entails multiplicity for another, and conversely. This also explains why existence alone for every response is sufficient under this response menu.

In particular the least failing copy count is the minimum number of single-copy pairs whose union of output differences is nonempty and contained in the union of input differences. This is a finite search. It concerns simultaneous consistency, not physical implementability.

## The Composition and Order Theorem

Draw i → j if varying only output i can change input j in some context. Universal consistency under every finite number of copies is equivalent to acyclicity of this graph.

If acyclic, solve the lab vectors in topological order. Conversely take a directed cycle of length r. For each edge choose one pair of single-copy outputs differing only at its source that changes the target input. Place the r pairs in separate copies. The union of changed outputs consists of the cycle vertices, each of which also receives a changed input. The pair test applies. Thus at most r copies suffice. Acyclicity produces a partial order by reachability. It does not attribute a physical direction to the input/output convention or prove thermodynamic irreversibility.

The bound can be attained for every r ≥ 2. Use r ring labs plus enough binary selector labs with constant inputs to select one edge of the ring. For a given selector setting W passes the selected source bit to its successor and sends zero to every other ring input. Unused selector codes can repeat an edge. In any witness pair, selector outputs must agree in each copy because selector inputs never change. Each copy can then change at most one receiving lab. A changed ring output requires a changed predecessor output in some copy, forcing all r ring outputs to differ somewhere. Thus at least r copies are necessary. The two-copy switch is the r=2 example.

## Evidence and boundaries

Run ./check.sh with the v7 core directory as optional argument. Lean 4.36.0 imports [the shared theorem](../../obelisk-v7/core/Obelisk/Recovery.lean) from the adjacent checkout. Ports.lean proves the single-copy solution, crossed contradiction, local missing bit and general two-row compatibility lemma. The offset, cycle and extremal family arguments are written proofs. The separate python3 verify.py check enumerates all 16³ labeled three-lab Boolean wirings without self-input. It checks unique solutions for one copy by direct response enumeration with early exit on failure and computes higher copy costs using the pair criterion. Counts are 3352 failing at one, 256 first failing at two and 488 acyclic. No historical priority claimed.

Related primary work includes [Baumeler et al. on logically consistent classical processes](https://arxiv.org/abs/1703.00779) and [Jia and Sakharwade on products of processes](https://arxiv.org/abs/1706.05532). The proposed Obelisk research target is the derivation or obstruction of the local operation menu.

## Cross-session screen

Coverage.tsv records the Dec 14 00:00 to Dec 17 09:57 UTC 2026 snapshot. Screened all 672 local rollout segments by date including 331 compressed segments and the archived directory. The 43 recent files matched the 43 history identifiers with recent user or assistant text, reconciling to 42 threads, 32 main and ten agents. Screened recent user requests, final responses and progress text by topic and read selected passages and artifacts. Older transcripts were not read in full. No independent replay of all sessions. Sessions continued during the review.

- Causal boundary rigidity (fac4bc) is pursuing generated boundaries and future demands. The v7 synthesis thread (9c94b9) is pursuing boundary composition and compulsory memory. Neither requires this session to repeat its work.
- [Reversibility](../forcing/reversibility/README.md) studies when simultaneous updates lose predecessors. [Closure](../consciousness/closure/README.md) demonstrates feedback in successive updates. Neither question is the simultaneous assignment problem studied here.
- [Retention](../Otherness-Actuality/Retention.md) shows composition can discard hidden distinctions when all allowed operations use aggregate charge. [The v7 status](../../obelisk-v7/STATUS.md) separates recovery from physical necessity. This is why access to a second copy must be justified.
- The independent joint-record proof and stabilizer sessions, the C76 sessions and the v7 governor have separate technical targets. This test does not settle the sharp memory law.
