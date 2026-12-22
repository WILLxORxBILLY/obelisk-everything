# When must a pair yield a third charge?

[Rotate the 64 rules](Plane.html) · [Classification](LocalPair.lean) · [Recovery and first departure](Answers.lean) · [Kernel replay](verify.log)

**The static comparison table cannot compel an event.** Even if an update of an ordered history is required, $(x,y)\mapsto(y,x)$ is reversible, respects every simultaneous comparison symmetry, preserves positive adjacency and retains every answer about the pair. Repetition alternates forever. The [earlier derivation](../Otherness-Propagation/README.md) used a witnessed third output. Here we replace that witness with conditions on what a pair report means.

## The experiment

Use the completed binary charge space $V$ with a nondegenerate alternating bilinear comparison $B$. There is at least one positive pair. Only inputs with $B(x,y)=1$ are considered. The report $G(x,y)$ is one charge, possibly zero.

1. **Pair symmetry.** Exchanging the inputs leaves the report unchanged.
2. **Same probe.** With $x$ held fixed, if $B(y,p)=B(z,p)$ then $B(G(x,y),p)=B(G(x,z),p)$ whenever both pairs are positive.

Even the second test allows a different response function for each fixed input and probe. It does not require identical detector truth tables or covariance of the answer under all changes of names. Replacing an ordered history with an unordered report is a substantive change of experiment. In particular the controller and target in the [admissible operations study](../admissible-operations/README.md) have distinct roles.

## Classification

On all positive pairs, exactly two families survive,

$$G(x,y)=c\qquad\text{or}\qquad G(x,y)=c+x+y.$$

Here $c$ is a single fixed charge. Neither linearity nor reversibility of the rule is assumed.

**Proof.** Fix $x$. Whenever two outputs for neighbors $y,z$ differ, their difference must equal $y+z$. Indeed every probe silent on $y+z$ is silent on their output difference. The two nonzero linear forms have nested kernels, hence agree over the binary field. Nondegeneracy identifies their vectors.

Thus the outputs around $x$ are either constant or equal to $y$ plus a common offset. For the second case pick two different outputs. Every other output differs from at least one of the two, so subtraction fixes the same offset.

Suppose the outputs around $x$ are constant. On the triangle $x,y,x+y$, the other two edges meeting $x$ have the same output. If the remaining edge had a different output, subtracting from either equal edge would give the same nonzero difference, but the required differences are $x+y$ and $y$. So all three agree. Two equal values at distinct neighbors force constancy around $y$ as well. Any two nonzero charges have a common positive neighbor, so constancy propagates everywhere. If the outputs around the first center vary, apply the constant argument to $G(x,y)+x+y$. Both displayed families pass both tests directly. See [LocalPair.lean](LocalPair.lean).

## Existence, information and iteration

**An active report forces a departure somewhere.** Suppose zero is never returned. Every nonzero $c$ is the sum of a positive pair $p,p+c$ by choosing $B(p,c)=1$. This pair would give zero for a shifted sum, so the only active shifted sum is plain XOR. Even the constant report $c\ne0$ returns a third charge on that particular pair. This is an existence result over possible inputs. It says nothing about visiting that pair.

**One varying answer fixes the entire information content.** Suppose a decoder can recover even one nonconstant task on the positive pairs from $G$. The constant family is impossible. With or without the active requirement, two records agree exactly when their pair sums agree. By the Obelisk recovery theorem every further task recoverable from this report is precisely a function of the sum. The range is $V$ minus $c$, giving $2^d-1$ attained symbols in dimension $d$. A task distinguishing two pairs of equal sum would make the specification impossible. The decoder condition excludes the constant case only when a genuinely varying task is supplied.

**If the report is active and informative, XOR is forced everywhere.** If the output must compare positively with the current charge, that condition already excludes both zero and every constant, since $B(c,c)=0$ and $c$ has a positive partner for $c\ne0$. No third-output witness is needed. Feeding the answer back as the next charge produces

$$x,\quad y,\quad x+y,\quad x,\quad y,\ldots$$

On a positive pair these three are distinct. This stays in one binary plane. Feedback, positive adjacency and the existence of a pair report are operational choices. The earlier full-history reversal remains a countermodel to a universal law of departure.

## Removing assumptions

Use $1,2,3$ for the three active charges of a binary plane. List table entries for $(1,2),(1,3),(2,3)$ in that order.

| Relaxed requirement | Rival | Consequence |
|---|---|---|
| Pair symmetry | Return the first argument | Reversible backtracking on ordered histories |
| Same probe | Smaller label, table $(1,1,2)$ | Active and varying, always an endpoint |
| Activity | XOR plus 1, table $(2,3,0)$ | Informative, never a third active charge |
| Information | Constant 1 | Some pair departs, no pair information survives |
| Feedback | Compute the report and stop | No trajectory |

[check.py](check.py) exhausts the 64 symmetric tables. The [counts](finite.log) include eight satisfying the probe test, four active among those and one also varying. The vector visualization uses the three table entries as coordinates. Its distances carry no physical interpretation.

## Verification and provenance

Run `bash verify.sh` with the built v6 tree at `$HOME/Developer/obelisk-v6` or set `V6`. Run `python3 check.py` for the independent finite test. The Lean driver compiles with warnings as errors, prints dependencies for 17 new named theorems, and replays proof declarations. The two excluded compiler recursion helpers in Cone are listed in the log. The theorem on the exact range is formal, the finite count follows by counting its complement.

This pass builds on the prior session inventory and checks the newer local [composition audit](../codex-composition-audit/README.md), [persistence tests](../admissible-operations/Persistence.md) and [occurrence study](../Obelisk-Occurrence.zip). The latter distinguishes a mathematical answer from evidence that an operation happened. No claim of historical priority or physical necessity is made.
