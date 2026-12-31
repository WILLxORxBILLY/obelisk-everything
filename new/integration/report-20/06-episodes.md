# 06 · When charging every comparison removes the optimum advantage

**Theorem 20.5.** Change one provision of §01. Require $t$ independently addressed contribution episodes before numerical release. Each has its own alphabet, bound $n_i+h_i$ and exact-roster predicate. All tuples of words and all interleavings are possible. Demand the following.

* Encoded state depends on each channel's word, independently of the interleaving, with no trace of the interleaving owed. Commuting cross-channel transitions suffice. It is enough that the reachable subspaces for any two interleavings of the same tuple agree.
* An offline interrupt can ask for **each** channel's current verdict, without paid replies. Numerical replies stay withheld. At FINISH, a failure on any channel supplies the same bad letter. A jointly valid tuple supplies the same deterministic block $L(x)$ as before. The successful answer still distinguishes all $N$ values. Payload and public duties are unchanged.

The dimension in §02 is then exact with
$$
                    M=\prod_{i=1}^{t}2^{n_i}(h_i+1).
$$
This is a direct-sum lower bound forced by the language. Independence of scalar noises or a product distribution on histories is unnecessary.

**Proof.** Form tuples of the padded witnesses. For two different tuples choose one differing coordinate and move that entire channel to the end in each tuple. This is where the interleaving condition is used. Even though the earlier words on the other channels may be different, cancel the common trailing padding in the selected channel. Append its common complement as in §02. One can demand just that channel's current verdict. Thus the two entire spans are orthogonal or disjoint. Exactly one tuple of witnesses passes all monitors. The common failed transition forces all other spans into rejection together. For the upper bound take the product of the parity-residue controls and use **one** data encoding across the product, enlarging just the joint success bank. The letter on a channel updates only its own index. This satisfies the interleaving condition. Terminal incidence and the offline measurement are as in §02. The proof would not follow from a lone conjunction test on a serially gated sequence with inaccessible partial verdicts.

**Consequence for paid calls.** Suppose a base roster is always owed, with multiplier $M_0>1$. Every additional binary comparison requires its own independently monitored roster of multiplier at least two under precisely the preceding rules. The cost of zero extra replies is $bM_0N$. With $k>0$ additional replies a largest block fibre has at least $N/2^k$ values. These have orthogonal encodings or distinct points at a fixed valid word. Thus
$$
 \frac{\text{closed cost}}b
 \ \ge\ N+(M_0\,2^k-1)\frac{N}{2^k}
 \ =\ M_0N+N(1-2^{-k}) .
$$
So **zero extra calls is the unique memory-minimizing budget** whenever available. Classical and quantum optima coincide, even for the softer games. This conclusion compares budgets, not encodings at a fixed budget. It relies on the independent live monitors, the common failure letter, and withholding the replies until FINISH. The one-episode table prices service on a stable source with a single roster obligation. It cannot be used as the price of repeatedly checking every scalar contribution.

At the other extreme, removing the monitors altogether and supplying a valid block automatically makes $M=1$. Even a large reduction of $d$ then leaves the closed price at $bN$ if the full late answer is still owed without side information. Both endpoints explain why the service language must be specified before speaking of an advantage.
