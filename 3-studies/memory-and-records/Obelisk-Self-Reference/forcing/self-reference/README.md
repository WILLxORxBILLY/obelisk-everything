# Can otherness force its own memory?

[Lean proofs](Memory.lean) · [Exhaustive check](audit.py) · [Replay log](check.txt)

The starting words are *charge and otherness*. I used the [existing recursive comparison](../../minimum-recovery/recursive-otherness/Terms.lean) and the [question-history interpretation](../question-histories/README.md). A question is identified by all its answers. Write $+$ for disagreement, $0$ for the empty question, and $B$ for its live comparison. Thus $x+x=0$, and $B$ is alternating, symmetric and additive into Boolean disagreement. Self-reference here means that any question can occur on either side of a defining equation, including its own. This grants arbitrary closed networks without initially requiring an update schedule.

## The Parent Symmetry Theorem

Even a live result cannot intrinsically name the first input that made it. In the four-letter space it cannot name the unordered pair either. This concerns decoding from the result alone without a marked external frame. Reading back the graph's named input ports would already retain information about the construction.

For any question $v$, apply the [existing symmetry](../../minimum-recovery/origin/README.md)

$$R_v(x)=x+B(x,v)v.$$

It is additive, undoes itself and preserves every comparison. Hence applying it simultaneously to every value preserves **all** equations $x_i=x_{l(i)}+x_{r(i)}$ and all comparison answers, including cyclic systems of arbitrary size. This is Lean's rewire theorem. Inequalities and liveness are preserved too.

Take a live pair $a,b$ and output $y=a+b$. The symmetry $R_y$ fixes $y$ and exchanges its parents. Any intrinsic decoder must respect this symmetry, so it cannot designate the first parent. If $u$ is nonzero and silent with both parents, $R_{y+u}$ fixes $y$ and takes the pair to $b+u,a+u$. This changes the unordered pair. For the four-letter live table, take $u=s+t$. The Lean theorems no_first and no_pair state the required symmetry of a decoder explicitly.

There is a quantitative boundary. In a nondegenerate finite binary profile space with $2^d$ elements, the live decompositions of a fixed nonzero $y$ are exactly $(x,x+y)$ for $B(x,y)=1$. Exactly half the inputs pass this test because translation by any detecting question toggles it. Forgetting order divides the count by two again. At $d=2$ the unordered pair is unique. At $d=4$ there are four unordered possibilities, requiring two extra bits to distinguish, or three for the ordered pair. This is a written counting proof. All 15 nonzero four-letter outputs were checked.

## The Undetermined Loop Theorem

A closed system of pure disagreement equations always admits the empty assignment. If a live input is required, that fact alone does not resolve the parent symmetry above. More generally, with fixed external data, subtracting any two solutions gives a solution of the homogeneous system, and adding any homogeneous solution to one solution gives another. For a finite system, binary row elimination therefore leaves either a conflict, a determined answer or free choices. A uniquely determined answer for every external input reduces to an ordinary XOR of those inputs. Free choices can hold information if something selects and retains them. The equations alone supply no rule connecting that choice to a past event.

For example $x=[x,q]$ has no solution for live $q$ and allows every $x$ when $q=0$. Reading it instead as a repeated update introduces a previous value. That update toggles twice back to the start. The two readings have different assumptions.

## The Rotated Return Theorem

The following representation removes the explicit XOR gate from the previous six-register update at the cost of redundant slots. Treat a triple as three mutual definitions. Each entry equals the disagreement of the other two. At a Boolean probe the possibilities are 000, 011, 101, 110.

Encode the earlier six registers by

$$A=(a,d,a+d),\qquad B=(b,e,b+e),\qquad C=(c,f,c+f).$$

Let $\rho(x,y,z)=(y,z,x)$. The previous update $(f,a,b,c+f,d,e)$ is **exactly**

$$(A,B,C)\longmapsto(\rho C,A,B).$$

After three steps each triple has rotated once. After nine steps every value is back. A triple fixed by one rotation has all entries equal, forcing all three to vanish. Consequently every nonempty state has least period nine. The straight alternative $(C,A,B)$ respects the same local equations and returns in at most three. For the same nonempty seed these two rules therefore disagree about return. No step or orientation follows from mere self-reference.

More generally, cycle three blocks and permute slots at each transfer. The composite permutation around the loop acts on each block up to renaming. Exactly when it fixes no slot is it a three-cycle, and then every nonempty state has period nine. Otherwise its order is one or two and the total period divides six. For all block-preserving permutations, order nine requires a block three-cycle since permutations fixing the blocks have order dividing six. There are two block cycles, six choices each for the first two transfers and two choices of composite three-cycle, giving 144 of 1,296 permutations. The 63 nonempty binary states split into seven separate nine-cycles. No unique initial history or assignment of letters is selected.

## The Second Closure Theorem

A tempting extra demand is to impose the same mutual definitions across corresponding slots of the three triples. The result is a three-by-three binary array with even rows and even columns. Its upper left two-by-two square determines the rest, leaving 16 states. For the rotated update, the column rule before and after demands both $A+B+C=0$ and $A+B+\rho C=0$. Hence $C=\rho C=0$. Repeating forces every row to vanish. Agreement at a single snapshot is weaker than agreement throughout the orbit.

This also holds for every order-nine permutation above. A nonzero period-nine orbit of a linear update requires six independent bits by the polynomial argument in the previous note. The span of an orbit contained in the doubly constrained space would have dimension at most four. The audit checks all 144 transports separately. The second closure is a proposed test, not part of the starting premise.

## Reproduction

Run ./check.sh from this directory with a built v6 checkout at $HOME/Developer/obelisk-v6 or pass its absolute path as the first argument. Lean verifies the symmetry obstruction under the explicit form laws. The remaining arguments are written proofs supplemented by exact Python enumeration, including comparison to the earlier step on all 64 states. No time evolution, record of origin or physical memory is assumed in the static result.
