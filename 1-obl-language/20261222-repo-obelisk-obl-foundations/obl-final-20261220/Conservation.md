### A conservation law for inquiry and continuation

This joins A1, A2, F22 and custody. Fix the interface of all finite guarded request words. Let P be the pre-inquiry behavioral state, T the full request and reply transcript of a deterministic finite policy, and P′ the final behavioral state. The policy has a fixed prior and no secret side inputs. Assume each used request has a left inverse on behavioral states. In this system a request repeated twice is that inverse, because three applications of the same request are identity even in the silent case.

**The pair (T,P′) has exactly the distinctions of P.** The forward direction follows by running the policy from P. For the reverse, read the requested actions backward and apply their left inverses to P′. In particular, on one transcript two different starting states can never have become one continuing state. [General proof](Conservation.lean) · [No axioms reported](Conservation.log)

Suppose the physical object is lost and a custodian who keeps the transcript must resume the behavior in software. With a fixed public transcript policy, the smallest extra private alphabet equals the largest number of initial profile classes appearing under any one transcript. Fewer labels must merge two different residual behaviors. Conversely number those states independently inside each transcript and decode the final state from that label and T. This upper bound presumes access to the private distinction before loss. A custodian restricted to the public transcript cannot conjure the missing index. An answer-only recipient with unrestricted use of the continuable object could subsequently extract an unauthorized distinction, so a future interface is itself a release.

**Concrete separation.** In task 85, starting forms 726 and 924 both answer one. In the order 12 their visible replies are both 10. Their successor forms are 885 and 636. Request 0 immediately separates them. Across the whole task there are eight behavioral classes, four per answer. In addition to the public answer bit, two private bits are necessary and sufficient for exact resumption within this menu if the actual device will be lost. This counts state distinctions with a known menu and decoder. Preserving the full archive, identity or hardware would cost something else.

**Tradeoff when the inquiry can change.** Allow up to k private state labels per transcript. Stop the decision-tree recurrence exactly when the answer is constant **and** no more than k profiles remain. Otherwise keep querying, even if the answer is known. A first split into two subsets costs the sum of their leaf minima. Restoration and replay justify solving each child from its original states. The result is the minimum number of distinct public transcripts subject to the private storage limit. This changes the disclosure contract whenever the minimum exceeds two.

| Task | One label, no private bit | Two labels | Three labels | Four labels |
|---|---:|---:|---:|---:|
| 30 | 8 | 4 | 4 | 2 |
| 49 | 4 | 3 | 2 | 2 |
| 63 | 8 | 5 | 4 | 4 |
| 85 | 8 | 4 | 4 | 2 |

Eight classes and two private labels suggest four public transcripts might suffice. **Task 63 needs five.** Even a numerically adequate encoding can be impossible with the available actions. This is the difference between a static partition and a partition that a lawful inquiry can actually produce.

Refinement of all 1,024 five-site comparison tables stabilizes at 788 behavioral classes. Every one of the 25 impossible tasks contains equal-profile worlds with opposite answers. In the 26 strict successes, 25 menus have four profiles per answer and task 49 has three versus one. Hence **all 26 require two fixed private bits beyond the answer for complete behavioral resumption** under the specified loss model. With only two private labels, none can retain that strict public contract. Both searches agreed across every solvable menu and all four capacities. [Class witnesses](custody.json) · [Optimal trees](frontier.json) · [Column check](frontier_check.py)

More generally, under this reversible law, a finite prior admits private adaptive recovery exactly when the answer is constant on the initial behavioral classes. Necessity is behavioral equality. For sufficiency pick a distinguishing word for each pair of classes with different answers, run it, undo it and continue. The combined replies determine the answer. That proof explains the private endpoint and why exposing every intermediate reply can change it.

