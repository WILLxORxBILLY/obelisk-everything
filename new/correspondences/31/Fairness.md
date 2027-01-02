# Removing the once-each assumption

## Formulation

We keep the 28 frames, 84 incidences, literal bit and split six-generator F8 pairing of [30](../30/Acquisition.md). In particular the bit is 1 exactly on frames 0,1,17,25. All frame numbers in the proofs index test worlds. They never enter the receiver.

To reproduce the indexing, take every lexicographically increasing triple of nonzero three-bit integers with nonzero XOR. Sorted in lexicographic order and numbered from zero these are exactly the unordered primal bases. For each primal column x attach its dual f in that basis and pack the actor as x+8f using the binary coordinate integers. The pairing on packed profiles is $B((x,f),(y,g))=f(y)+g(x)$ over the binary field. Each actor preserves its own profile and sends the probe a to $T_p a=a+B(p,a)p$. Every two actors in one frame pair to zero by duality. Thus the calibrated comparison planes are doing real work. Starting from the actors alone, sums stay in a totally silent space and neither turns nor crossings reveal the bit.

Replace the old sweep with a visit. An adversarial selector chooses one of the three actors p from the fixed frame on every visit. Repetition and arbitrary permutations are legal. The actor can depend on the current command. No label, position, visit counter or private clock is returned. Each visit is a single F18 turn on a prepared profile a. The actor stays unchanged. Two fixed comparisons of that **same returned probe** are available locally, and only the following three-valued result survives the visit:

$$z=T_p a,\qquad h=B(a,z),\quad g=B(b,z)\oplus B(b,a).$$

By F2 self-silence and F8 bilinearity, $h=B(a,p)$ and $g=h B(b,p)$. The symbols are L for (1,0), H for (1,1) and M for (0,0). This is one atomic measurement with a choice of a,b, not an assumption that two separate calls reach the same actor. The reference term B(b,a) can be precomputed. The update is classical. The visitor itself never carries controller state. We exclude access to leftover probe coordinates, the selector, or hidden timing data. Giving the controller the full returned probe changes the lower bounds.

No selector is constructed by a pairing law. We distinguish three contracts.

* **Arbitrary visits.** Actors may be omitted forever.
* **Recurrence.** Each actor occurs infinitely often if the interaction continues. There is no delay bound and no handshake guaranteeing a new actor.
* **Window W.** The first W visits contain all three, with known W ≥ 3. Our timed lower bound holds even if every sliding W-window must contain all three.

### Two impossibilities

With arbitrary visits there is no exact solution. Frames 0 and 16 share label 4 (profile 18) and require opposite bits. Repeating that actor gives the same transcript for every program, even if the entire actor is exposed. The same prefix of any finite length can be extended to a recurrent stream in both cases, excluding a uniform finite deadline under mere recurrence.

Even with recurrence, **one binary observation per visit is insufficient**. This holds for arbitrary deterministic Boolean tests on individual actors, including nonlinear tests chosen adaptively from a finite menu. For the two frames above, their sets of possible replies always intersect because of the common actor. Two intersecting subsets of a binary alphabet are nested. The adversary can maintain both possibilities forever, with a fair realization in at least one of the two frames. The next theorem supplies the precise quantifier argument. In particular asking two questions on two independently scheduled visits cannot substitute for two comparisons of the same returned probe.

## General theorem for finite anonymous acquisition

A world F is a finite nonempty set of recurring actors. Command q yields $o_q(p)$ on actor p, so $S_q(F)$ is its set of possible outputs. The world, command and symbol sets are finite. The goal is a fixed function of the world. On a nonempty live set C define

$$C_{q,y}=\{F\in C:y\in S_q(F)\},\qquad I_q(C)=\bigcap_{F\in C}S_q(F).$$

Call a command productive on C if every live world can emit at least one symbol outside $I_q(C)$. This says exactly that the proper children cover C. A common reply has child C itself.

**Theorem.** A zero-error controller which halts on every recurrent stream exists iff every mixed subset C of the initial worlds admits a productive command. For a monochromatic set put D=0. Otherwise the optimal worst-case number of strict reductions of the live set is

$$D(C)=1+\min_{q\ \mathrm{productive}}\ \max_{y:\ \varnothing\ne C_{q,y}\subsetneq C}D(C_{q,y}),$$

with the empty minimum infinite. This includes arbitrary finite-history policies. The dimension of a memory and the number of raw visits are separate costs.

**Sufficiency.** Hold a minimizing command until a noncommon answer arrives. In each true world some actor emits one, and recurrence brings that actor back. The resulting live set is a strict subset. Induct on cardinality until F16 forces an answer. This also shows the upper bound on D.

**Necessity.** If C has no productive command, for each q choose a witness world $F_q$ with $S_q(F_q)\subseteq I_q(C)$. On successive uses of q cycle through its witness actors. Every emitted symbol remains possible in every world in C. Some command repeats infinitely often. Choose its witness as the true world. On that command's visits use the designated cycle, on all others choose any actor in that same world realizing the recorded reply. This stream realizes the entire transcript and visits every true actor infinitely often. Any finite stopping decision along it would already fail on a finite prefix extendable fairly in a different live world. The construction is valid for deterministic policies because reproducing the transcript reproduces the commands. It also excludes any guarantee required for every private tape. Almost-sure success under a different information or probability model is not addressed.

For the optimality recurrence, use the same stalling rule on nonproductive commands until the policy makes a productive one. It must do so eventually or fail as above. At the first such command any nonempty proper child can be selected by the adversary. A finite prefix imposes no residual recurrence debt, since any fair suffix preserves the premise. Induction gives the lower bound. A solver on the full set would work on every subset, so ignoring a mixed obstruction off the planned path cannot save it.

## Synthesized receiver

The following automaton has five working states, starts at 0 and has two absorbing answers Z and O. Profile numbers are packed as in 30.

| State | a | b | L | H | M |
|---:|---:|---:|---:|---:|---:|
| 0 | 54 | 5 | 1 | Z | 2 |
| 1 | 5 | 51 | Z | 3 | 1 |
| 2 | 62 | 5 | Z | 3 | 4 |
| 3 | 13 | 51 | Z | O | 3 |
| 4 | 8 | 51 | Z | O | 4 |

The incoming live sets have sizes 28,15,20,14,12 when histories entering each state are pooled. Every nonlooping transition strictly reduces the actual history's candidate set. Every looping state has an exit actor in each of its possible frames. Thus eventually an answer occurs. No path requires more than three strict reductions. [Fair.lean](Fair.lean) checks the finite invariant and proves the general liveness and terminal correctness implications under recurrence. [Visits.obl](Visits.obl) computes each transition bit on each valid source alternative by native turn, compare, other and the three disjoint symbol predicates. The interpreter checks finite arrays. It does not implement a physical event scheduler.

**Price.** The minimum number of response symbols with unbounded recurrent visits is exactly three. The minimum comparison-reference span for this sensor is three. Among all 1,395 rank-three banks, eight support exact recurrent acquisition. Only one attains the global optimum of three strict reductions. It is the span of 5,8,51, with set {0,5,8,13,51,54,59,62}. It extends 30's two sweep references 13 and 51 by just 8. This controller needs three persistent bits to encode seven states, a fixed transition table, one six-bit working probe and two temporary Boolean values. This is an implementation bound, not a memory minimum. Scratch can be discarded, or a second turn on the **same** bound actor after recording the result clears the probe because $T_p^2=I$. The latter is an added contact guarantee. We do not assume reversible erasure of the controller history.

**Certificates.** For nonzero a and b independent of a, replacing b by a+b interchanges L and H. This leaves $63\cdot31=1953$ normalized tests. A zero actor probe is constant. Dependent second probes coarsen a full test. Refining observations cannot worsen solvability. For the strict-reduction budget one must be more careful about refinements counted as extra reductions. Here a dependent test is binary and can only make forced progress on a mixed set if two worlds are opposite constants. For the depth-two lower bound we also test all these binary actions explicitly in [supplement.py](supplement.py). Rank-zero and rank-one menus are entirely binary, and a rank-two or larger bank always contains an independent second probe at the same a. [protocol.py](protocol.py) runs the recurrence over the normalized tests and the rank-two and rank-three banks. The extended search with all binary coarsenings gives the same counts in [supplement.txt](supplement.txt).

**A joint obstruction invisible to pair tests.** Consider the bank {0,13,19,30,39,42,52,57}. Each opposite pair of frames is separately solvable. In particular 1 versus 3 admits (57,30), and 1 versus 6 admits (39,13). Yet on {1,3,6} every test has a stalling world. A receiver which knows only that one of those three frames is present cannot force the bit. The obstruction is a set of possibilities, even though every individual pair can be separated. This is why merely exhibiting pair witnesses would have missed the failure.

**Identity boundary.** All calls act on a promised resident with invariant actor profiles. A spare can be swapped in, act and be swapped out with exactly the same output. Such histories remain equivalent under every permitted continuation, even with a complete coverage promise. Neither recurrence nor the three-valued sensor authenticates the material body. The contract binds a response to one operation algebraically. Connecting that operation to an original physical object remains an independent obligation.
