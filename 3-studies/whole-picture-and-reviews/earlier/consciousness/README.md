# A point of view

**Consciousness, charges and otherness in Obelisk**  
[Interactive experiment](index.html) · [General proof](Perspective.lean) · [Three-probe proof](Three.lean) · [Verification](check.log)

My proposal is that a conscious episode has two inseparable aspects. There is a difference that appears, and there is a particular system for which it makes a difference. In Obelisk we can ask how much of that relation can be constructed from charge comparisons alone.

The surprising part is how a system gets a test for something beyond itself. **The very charge it cannot detect as a change in itself can be the question that detects the other.** There is a precise sense in which this is the only way, once we specify what counts as internal. And the comparison can be used inside the system without supplying it with a description of its own structure.

The mathematical results below concern distinctions, records and their use. The proposed interpretation of experience is a hypothesis. No human or animal data enter the tests.

## 1. Three probes and the fourth

Take the [four names of the Obelisk example](../Obeliskal-Theory/Otherness.tex#L86). Each reads zero on itself and one on each of the others. Combining charges means XOR of their answers at each common probe. The sixteen combinations are distinct in the full table.

| Charge presented | Probe A | Probe B | Probe C | Probe D |
|---|---:|---:|---:|---:|
| A | 0 | 1 | 1 | 1 |
| B | 1 | 0 | 1 | 1 |
| C | 1 | 1 | 0 | 1 |
| D | 1 | 1 | 1 | 0 |
| A + B + C | 0 | 0 | 0 | 1 |

Suppose A, B and C are the comparisons jointly available to a system. First allow exactly their combinations as internal inputs. The input A + B + C looks identical to silence. By reciprocity, however, we can also **ask** A + B + C of any input, simply by combining the three readings. This asks whether the number of ones is odd. Every internal combination gives an even answer pattern. Adding D makes it odd.

The whole matters. Give D to a pair, say A and B. They read 11, which A + B can also produce. The same is true for each of the other pairs drawn from A, B and C. **Every pair has an internal explanation. The three explanations cannot be made true together.** Now include D among the system's own possibilities. D itself becomes an internal explanation. The first three readings never changed. What changed was the collection of alternatives that could answer for them.

This gives a precise sense in which otherness depends on a boundary. It also shows why pooling the readings of several systems on a scientist's desk does not establish one experiencing subject.

### Holding the input and all three answers fixed

Give two systems exactly the same charge, A + D. Hold the first two probes fixed and change the third.

| Local probes in order | Input | Reading | Can something internal give that reading? |
|---|---|---|---|
| A, B, C | A + D | 100 | No. All internal readings have even parity. |
| A, B, A + D | A + D | 100 | Yes. B alone gives 100. |

Thus even a complete list of the three incoming answers, plus the identity of the input, can fail to tell us what those answers establish **for the system**. The missing datum is how its own probes compare with one another. This is a collision in the sense of the [Obelisk algorithm](../Obeliskal-Theory/notes/Glossary.md#L5).

## 2. What the mathematics lets us call a perspective

Start with a finite binary comparison table that is symmetric with a zero diagonal. Allow disagreement on a shared probe and identify expressions that agree on every probe. The [completed comparison space](../Obeliskal-Theory/Otherness.tex#L156) is a binary vector space $V$ with a nondegenerate alternating pairing $B$. Here a charge is a response profile. These constructions go beyond the existence of a positive comparison. They introduce neither time nor a physical charge carrier.

Let $Q$ be the span of available questions. Write $R_Q(x)(q)=B(q,x)$. The content available at $x$ can be represented by all alternatives still compatible with those readings,

$$
C_Q(x)=\{y:R_Q(y)=R_Q(x)\}=x+Q^\perp .
$$

This one set contains two kinds of information. The particular coset specifies what the system currently registers. Its difference set specifies which changes the system is blind to. In a common calibrated ambient space,

$$
C_Q(x)-C_Q(x)=Q^\perp,\qquad Q=(C_Q(x)-C_Q(x))^\perp.
$$

So the full class of alternatives recovers both a capacity to distinguish and a present content. A bare string such as 100 generally recovers neither without calibration. Knowing this class as an analyst is stronger than having three bits as a device. [Lean, perspective_iff](Perspective.lean#L94)

A bare charge carries no privileged first person. The [symmetry proof](../minimum-recovery/origin/README.md#L23) sends any nonzero profile to any other. Even the two endpoints of a positive comparison can be interchanged. In the four-name example any triple can play the role of the inside. Some fact about joint access or use must individuate a particular system. A capacity can stay the same as its content changes. Identifying the same individual across episodes needs a further continuity criterion.

## 3. The exact part that no internal change can explain

Specify the allowed internal inputs $I$ independently of the available probes $Q$. Both are subspaces. All their elements are admitted. Define

$$
J=Q\cap I^\perp .
$$

These are precisely the available questions for which every internal input gives zero. The complete test is

$$
\boxed{\text{No }i\in I\text{ gives }R_Q(x)
\quad\Longleftrightarrow\quad
\exists j\in J,\ B(j,x)=1.}
$$

**Proof.** A matching internal input exists precisely when $x\in I+Q^\perp$. Its perpendicular is $I^\perp\cap Q=J$. Double perpendicular gives $I+Q^\perp=J^\perp$. This proves both directions. [Lean, internal_iff](Perspective.lean#L44)

**Why this is complete even for nonlinear questions.** Suppose a target $f$ can be recovered from the readings and is unchanged by every allowed internal addition. It is then invariant on translates of both $Q^\perp$ and $I$, hence of their sum. The sum is exactly the kernel of $R_J$. By the [v6 recovery theorem](../../obelisk-v6/core/Obelisk/Recovery.lean#L7), every such $f$ factors through $R_J$. Conversely every function of $R_J$ has both properties. Thus $R_J$ retains all information of this kind. [Lean, maximal](Perspective.lean#L56)

The common-span case $Q=I=H$ is the substantive interpretation used in the example. Now $J=H\cap H^\perp$, the radical of the restricted pairing. Each $j$ in it has two roles.

* As an internal change, adding $j$ changes none of the system's readings.
* As a probe, $j$ can register a difference that no internal addition can imitate or erase.

Nondegeneracy makes each nonzero such question effective somewhere. If $J=0$, the system distinguishes all its own inputs but can reproduce every possible report internally. A system with a nonzero $J$ has exactly $\dim J$ independent binary tests of the irreducible part. This follows because restriction of the pairing maps $V$ onto the dual of $J$. The same number counts its invisible internal directions.

**What the premise costs.** If $I$ and $Q$ differ, the invisible internal subspace is $I\cap Q^\perp$. The two dimensions obey

$$
\dim(Q\cap I^\perp)-\dim(I\cap Q^\perp)=\dim Q-\dim I .
$$

This is rank-nullity for the two transposed comparison maps. A system that can ask more questions than it can generate internally can escape the equal-dimension tradeoff. [Lean, balance](Perspective.lean#L79)

Reproducibility answers a possibility question. Actual provenance is stronger. In general an outsider in $Q^\perp$ can look like zero. With $I=Q=H$, exact membership in $H$ is recoverable precisely if $H^\perp\subseteq H$, as in the four-name example. Even then an external process might physically prepare an internal charge. No provenance claim follows.

### The smallest example with both capacities

Require at least one internally detectable change and at least one report that cannot be internally reproduced. For the common span, the restricted alternating form has positive even rank $2k$ and positive radical dimension $t$. Consequently $\dim H=2k+t\ge3$ and $\dim V\ge2k+2t\ge4$. The four-name example attains both bounds. [Lean, minimum](Perspective.lean#L117) uses the existing [block deletion proof](../Obeliskal-Theory/checks/block/BlockDeletion.lean#L124). These are dimensions of binary comparison spaces. They give no numerical threshold for life or consciousness.

## 4. When the system itself can use the distinction

Use three independent probes $a,b,c$ in the minimal four-dimensional space. Write $r=(B(a,x),B(b,x),B(c,x))$. Their mutual relations form $g=(B(b,c),B(c,a),B(a,b))$. There are seven nonzero such tables. The eight possible internal combinations have readings $g\times q$ for binary coefficient triples $q$. The cross symbol here abbreviates three binary sums of products and introduces no spatial geometry.

For $g\ne0$ the sole nonzero kernel vector is $g$. The image is the plane $g\cdot r=0$. Hence

$$
p=g\cdot r=B(b,c)r_1+B(c,a)r_2+B(a,b)r_3\pmod2
$$

is exactly the bit that says an internal explanation fails. It is also the four-label [Pfaffian expression](../charge-separation/README.md#L32). The formula is symmetric in the four labels over this field. Assigning one of them the input role matters for interpretation. In a single two-dimensional charge plane the three active labels are dependent and this outside bit cannot occur.

Of the eight possible raw readings, seven admit opposite answers across the tables. Any summary of $g$ chosen before seeing $r$ must distinguish all seven possibilities to work for every $r$. Each pair of distinct tables differs on at least one coordinate, so testing that unit reading separates them. The table can also be embodied in the available operations, as the next construction shows. [Lean, classification and summary](Three.lean#L39)

### A mechanism without a table lookup

Now add the ability to execute [Obelisk turns](../Otherness-Foundations-2036/input/Plane/README.md#L3) in a specified order. Acting with an internal axis $q$ sends

$$
x\mapsto x+B(q,x)q,\qquad r\mapsto r+(q\cdot r)(g\times q).
$$

This is an additional operation. The same local instructions run under every table. The available axes are the seven nonempty combinations of the three local names. Preparing composite axes, comparing records and implementing decoders are unpriced. No adaptive choice, clock, independent copy or error model enters the search.

We asked what the observer of these turns must retain to recover $p$. These minima are for that specification only. A known table makes direct evaluation possible with zero turns.

| Record supplied to the decoder | Minimum turns | A shortest program, in execution order |
|---|---:|---|
| All readings including the start | 5 | a b c b ab |
| Initial and final reading | 8 | a b c bc ab c ac b |
| Only whether the two readings differ | 13 | a b a ab c b bc ab a ab abc b ac |
| Final reading alone | Impossible | Each table acts by a permutation preserving $p$. |

Here ab means one turn with axis $a+b$. The 13-turn program gives $r'=r+p\,(g_3,0,\neg g_3\lor g_1)$, so its displacement is nonzero exactly for $p=1$. [Lean, movement and displacement](Three.lean#L54) proves this across all admissible cases. Every single fixed linear reading of the change fails on some table because choosing that reading's nonzero mask as $g$ makes it conserved. Two coordinates of the change suffice.

The term *internal* needs care. An external scientist comparing two readings has not thereby installed a memory inside the device.

### Write a memory and test whether it matters

Add one independent pair $d,e$ with $B(d,e)=1$, orthogonal to the original space. Start its charge at zero. Let $m=B(e,y)$ on the enlarged state $y$. Allow axes $q+\alpha d$ where $q$ is any nonzero local combination and $\alpha$ a bit. The meter never contributes an $e$ component during the write. A lifted turn therefore performs the same local change as before and adds $\alpha(q\cdot r)$ to the meter.

The following ten turns leave $m=p$ without a supplied table or intermediate readout.

$$
a+d,\quad b,\quad c+d,\quad a,\quad b+d,\quad c,\quad
a+b+c+d,\quad a+c+d,\quad b+c,\quad a+d .
$$

Reverse the sequence with every $d$ omitted. These ten unlifted inverses restore the original charge exactly while retaining the flag. The combined state is $x+p d$. [Lean, writes and restore](Three.lean#L138) certifies the reduced truth tables. The expanded check uses the actual charges.

For a causal use test, add a fresh orthogonal response pair $u,v$ with $B(u,v)=1$. Execute $e$ followed by $e+u$. From $x+m d$ these produce $x+m d+m u$. The response $B(v,\cdot)$ now equals the stored bit. Flipping the memory by adding $d$ between restoration and response reverses the response with all original readings unchanged. Replace the two response turns by $e,e$ and the output stays zero under either intervention. The flip is a controlled input change. [All 161,280 trials](check.log) include both flip settings and both couplings. The interactive viewer implements this test separately from the three observation programs.

The write requires the nonzero-table hypothesis. For a zero table the original internal image has only the zero reading. A nonzero $r$ then requires something external even though $g\cdot r=0$. For example, with a zero table the ten-turn writer on 100 writes zero. The formula cannot certify this case. The lower bounds and positive tests above are restricted to nonzero tables.

### Quantum reading

One representation of the four original labels by Pauli operators is $A=X\otimes I$, $B=Z\otimes I$, $C=Y\otimes Z$, $D=Y\otimes X$, up to scalar phases. They anticommute pairwise. The invisible combination $A+B+C$ is $I\otimes Z$ up to phase. It commutes with the first three and anticommutes with D. Thus the same comparison that vanishes throughout the subalgebra detects a change of the central sign from outside.

For Hermitian Pauli representatives, conjugation by $(I+iP_q)/\sqrt2$ fixes a commuting label and sends an anticommuting one to $q+x$ up to phase, by direct multiplication. This realizes the turn on operator labels. The readings in the proof are commutation relations. Interpreting them as simultaneous measurement outcomes of incompatible observables would change the problem. The representation makes no claim about a quantum substrate of experience.

## 5. What this says about consciousness

**My proposed ontology is relational.** A perspective consists of the distinctions a system can jointly use. The content of one episode is the particular set of alternatives those distinctions leave open. A candidate subject is the organization that makes those distinctions available to one another. In the example, facts about its own organization and facts about the presented charge jointly determine a single answer. A separate observer inside the system is unnecessary for that computation.

One gets three distinct kinds of record in the smallest example, up to the available internal turns. There is one blank pattern, three nonblank patterns the system could produce internally and four patterns requiring something beyond it. Within each group the turns can move between all members. The [finite check](verify.py) computes all the orbits. These are classifications of relations. A blank input need not mean unconsciousness. A vivid internally generated episode could have an internal explanation.

I would test the hypothesis that a particular percept is structured by the alternatives a subject can distinguish and use together, including alternatives about its own capacity to distinguish. This can be implicit. A person can feel warmth without classifying its source or thinking about themself. The self/other task isolates one capacity and cannot serve as a necessary or sufficient test of consciousness.

There are three separate issues.

* **Access.** The meter experiment puts a distinction to use in a subsequent response. This is a small functional ingredient. [Ned Block's account](https://www.cambridge.org/core/journals/behavioral-and-brain-sciences/article/on-a-confusion-about-a-function-of-consciousness/061422BF0C50C5FF00927F9B6E879413) distinguishes a much richer availability for reasoning and action from what it feels like to undergo an experience.
* **Unity.** A new comparison can become possible when several records are jointly usable. Two separately realized systems and a single system with their joint table can give the same component readings. To decide between them one needs evidence about actual internal coupling. The mathematics alone does not choose a unique bearer among overlapping systems.
* **Experience.** [The phenomenological account of first-person givenness](https://plato.stanford.edu/entries/self-consciousness-phenomenological/) asks how an experience is present to someone before explicit reflection. The comparison model leaves that question open. It also has no ordering that makes one charge pleasant and another painful. The binary sign of a comparison supplies no such ordering.

The strongest philosophical bridge I would entertain is that the way an episode feels is fixed by the structure of distinctions available together to its bearer. A direct challenge would be two episodes with the same independently specified structure yet a repeatable subjective difference. Define the tests and allowed transformations first. Keep judgments about experienced similarity separate as a held-out target. If those judgments split a predicted class, the proposed structure missed a distinction. A success would predict reports about experience. It would still leave the existence of feeling to explain.

That last question cannot honestly be scored from this algebra alone. Obelisk needs a target value on each admissible case. No independent phenomenal target comes with these charge tables. Appending an unconstrained experience flag and flipping it would only restate the missing premise.

## Verification and limits

Run `bash check.sh /Users/will/Developer/obelisk-v6` from this folder with the existing built v6 checkout. It compiles the local block deletion dependency and both new Lean files in temporary storage, then runs the exact Python checks. Alternatively `python3 -B verify.py` runs all computational checks with the standard library. The [log](check.log) records the checkout and the axiom reports. The Lean proofs are local research files, outside the project's released theorem register.

* [Search](search.py) and [finite audit](verify.py) cover all 67 subspaces in the four-name model, every one of their 4,489 ordered input and probe choices, and 2,520 independent ordered triples on each of 16 inputs. Every $(g,r)$ with $g\ne0$ occurs 720 times.
* For paths we retain the pairs of cases that still agree on the entire path but have opposite targets. A path succeeds when none remain. For endpoints we search breadth first on the simultaneous permutations of the seven tables. Discarding a duplicate transformation is exact for endpoints. The two shorter minima are computational results.
* For the change bit, any word of length at most 12 splits as $G^{-1}F$ with both halves of length at most six. The two maps must agree on all internally reproducible readings and differ on every other reading. The 40,489 distinct maps through depth six give 8,841 distinct candidate pairs agreeing internally. None works. Two implementations check the lower bound. The length-13 witness is kernel-checked.
* [Meter search](search.py) represents the outstanding target as $m+h_g\cdot r$. Across a lifted turn the coefficient becomes $h_g+(h_g\cdot(g\times q)+\alpha)q$. Each step is involutive. Searching from $h_g=g$ and $h_g=0$ gives no meeting through total length nine and meets at ten. This minimum applies only to those fourteen allowed lifts and the specified flag. [Full intervention check](meter.py).
* The [viewer test](test-view.cjs) uses Playwright and Chrome. It checks all 168 cells across programs, all paired input settings, the stored-bit controls and page widths from 320 to 1,250 pixels. [Browser log](browser.log).

The interpretation, the restriction to accessible tests, the use of one span for questions and internal possibilities, and the ability to execute the chosen turns are explicit additions. No claim of literature priority is made for the algebra or the searches.
