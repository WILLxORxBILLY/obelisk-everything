# What happens when the forecast enters the experiment?

## The Public Prediction Theorem

Choose two marks A and B. The comparison of A with B is positive and the self-comparison of B is silent. Announce no by A and yes by B. Before any announcement fix the question “Will the announced mark compare positively with B?” Permit the announced mark to enter that comparison. The resulting bit equals one for A and zero for B. Neither possible announcement correctly describes its own consequence.

The comparison supplies the response directly. Code assignment, physical delivery, the fixed target and a demand for a definite truthful answer are protocol assumptions. They are not derived from positivity. Interchanging the marks together with their roles preserves the argument. If no silent self-test is allowed the protocol requires additional justification. A forecast of a probability, abstention, private computation and a conditional table are different tasks.

For a general experiment let F(m) be its outcome after message m and d(m) the promised answer. A correct announcement exists exactly when some allowed m satisfies d(m)=F(m). If the forecast must depend only on an earlier report, each group of worlds with the same earlier report needs a common such message. For two deterministic faithful codewords, only the complement response has no fixed point. A randomized selection between two definite messages still fails on every realized trial in that case. A genuinely probabilistic announcement need not obey this binary conclusion.

## The Two Record Theorem

The earlier nine records (Layer.Data) already suffice at their specified starting state. Take any distinct A,B,C. The repeated question BB gives change 0. The first two questions of ABCA give change 1. Feed the prediction as the first question and B as the second. By determinism the unused suffix cannot change that recorded prefix. This applies to every implementation passing those records, regardless of its hidden memory. Only these two entries are needed. This does not assert the same property at an arbitrary starting state.

## The Three Question Theorem

Use the existing native four positions, with X,Z,Y the three active names, Y=X+Z. An incoming name i receives answer B(P,i) and changes P to P+i. In the sixteen-state Twist realization it also changes H to H+B(P,i)i. Use X for no and Z for yes. For any repeated probe q, ask q, m, q. Let E denote whether the first and last answers differ. This question is fixed before the forecast, which can be issued before all probes or after the first if the only subsequent effect of issuing it is to supply m.

    E = B(P,q) XOR B(P+q+m,q) = B(m,q).

Only the XOR of adjacent changes is needed. At q=Z both announcements fail, at q=X both succeed, and at q=Y only yes succeeds. The rule was never changed. The response is valid at every native starting position and every hidden Twist value. For an arbitrary machine with the complete native change law, the two adjacent changes after every reachable prefix agree with the native values. The proof therefore transfers without identifying its hidden states. If the prediction mechanism can also rewrite the apparatus between questions, this protocol has been changed.

Three questions are minimal for a specific task. Use an unknown starting position, a fixed decoder receiving only adjacent changes, and schedules allowed to depend on the forecast. Even if both questions i,j depend on the message, starting at P=j gives change zero for every i,j. So both messages admit the very same observation, which no change-only decoder can send to two opposite answers. With fewer than two questions the record is empty. A known preparation or direct access to the message is outside this lower bound.

## The Word Prediction Theorem

If an encoded forecast is an entire word W, its effect on the visible position is addition by the XOR sum s(W). Two boundary probes q read the endpoint change B(s(W),q). For two fixed codewords, if the sums are equal, no fixed surrounding native sequence observing only outside answers can distinguish them. If the sums differ, some active q separates them by nondegeneracy. To select the opposite polarity when necessary, insert a fixed active name r with B(r,q)=1 inside the boundary probes, outside the message. This flips the endpoint difference for both messages. The codewords must be known in advance and the surrounding experiment must have that freedom. No claim covers every hidden encoding. This is a paper derivation.

## The Prediction and Recovery Theorem

Let P and E denote the announcement and the result on any set of trials of the opposing protocol. E=1−P implies both P≠E on every trial and E(x)=E(y) whenever P(x)=P(y). In fact the two equality partitions coincide. If P is a deterministic function of the observer's earlier state, E is also a function of that state. Failure of truthful publication supplies no pair of identical earlier states with different outcomes. The entire conditional response table can be predicted exactly. No spontaneous novelty, memory deficit or increase in entropy is required.

## The Reversible Forecast Theorem

Each native Twist update is its own inverse. The word q,m,q is a palindrome, so repeating it restores both P and H. The first and last answer disagreement is also invariant under reversing the three answers. A controller can keep m fixed as a control register. Restoration applies to the target machine. External answer logs and the preparation of the forecast must be accounted for separately. The order in which the forecast is supplied and the consequence tested is part of the question. No arrow of physical time has been deduced from that ordering.

## Reproduction

Run ./check.sh with the Lean version in check.log. Prediction.lean is the new module. The 17 supporting Lean modules were copied from ../encounter-preparation/input. The checks cover the raw comparison, the earlier records, arbitrary native and Twist starts, transfer to the full change law, the exact short protocol obstruction, recovery and the Twist echo. Run python3 verify.py to check all 576 single-message trials and their echoes, 81 pairs of two-question schedules and middle words through length five. The coordinate display in prediction.html shows the three raw bits from a known simulated native run. The theorem uses only their two adjacent changes. Optional test.cjs uses Playwright and macOS Chrome.
