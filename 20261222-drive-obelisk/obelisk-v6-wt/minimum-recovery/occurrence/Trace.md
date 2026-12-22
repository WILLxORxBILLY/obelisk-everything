# The Trace-Separation Theorem

Otherness cannot manufacture a witness of execution from an answer that contains no execution coordinate.

The smallest extension that makes occurrence distinguishable is one additional Boolean coordinate. For a plan `p`, retain

$$R_D(p)=(\operatorname{answer}_D(p),\operatorname{trace}(p)).$$

The first coordinate is the existing Obelisk answer. The second records whether the plan contains an access. The two plans

$$p_0=\operatorname{out}(0),\qquad p_1=\operatorname{ask}(a,b,\operatorname{out}(0),\operatorname{out}(0))$$

have the same answer for every table, but their records are

$$R_D(p_0)=(0,0),\qquad R_D(p_1)=(0,1).$$

Therefore no function of the answer alone can recover occurrence. The extra bit recovers it immediately. Comparing the two complete records componentwise gives

$$ (0,0)\;\perp\;(0,1)=(0,1),$$

where the first coordinate is answer disagreement and the second is trace disagreement.

This is the exact frontier. The Boolean trace is not derived from the original answer algebra. It is the minimum added carrier that can encode the missing distinction. Interpreting that carrier as a physical event, clock tick, memory write or state transition would require a further bridge. No evolution law has been smuggled into this construction.

`Trace.lean` verifies the following in Lean.

- `same_answer_different_trace` constructs the indistinguishable pair.
- `no_answer_decoder` rules out every answer-only decoder.
- `one_trace_bit_suffices` gives the one-bit extension.
- `trace_is_otherness` shows that occurrence becomes an otherness reading only after the coordinate is added.
- `one_state_trace_impossible` proves the binary lower bound.

The result sharpens the previous occurrence obstruction. Otherness determines answer dependence. A trace is the minimal additional structure required to make execution itself an operand.
