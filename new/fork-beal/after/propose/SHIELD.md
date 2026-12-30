# 3. What a binary promise oracle would have to do

[Reply lemmas](Shield.lean) · [Relativized consequence](ORACLES.md) · [Earlier access model](../exclusion/ROUNDS.md)

Let **R** be the following hypothesis. A single polynomially clocked deterministic procedure finds a seed for every fully disclosed dense enable circuit $E$, with access to a binary promise solver $G$ on ordinary explicit circuits. A legal query returns the common bit, an illegal query any bit. The procedure must work for every total completion of this promise. It can issue adaptive queries and cache answers. Queries to $G$ cannot contain $G$ gates. In particular **R** is stronger than merely observing that some completion of the promise might encode useful extra information. No existence of this procedure is assumed elsewhere.

## 3.1 A sufficient implication for the original circuits

**Under R, for every fixed $m$, $D_m$ is equivalent to deterministic dense seed search.** We first derive $D_1$, then feed its complemented answers back into R to find actual seeds. In the reverse direction simply evaluate any promised circuit on a found seed and exclude another colour. It even suffices in R to construct, on each transcript, a polynomial list of explicit partial seed samplers, one meeting [§1](SPAN.md) with uniform bounds. Indeed with the binary solver itself, complement its answers to obtain exclusion for $m=1$ and apply §1, checking all seeds. Malformed samplers are discarded and clocks enforced. This equivalence requires the produced samplers to run without further solver gates. Conversely a seed gives a constant sampler. Synthesis can depend on all bits of $E$.

**Proof.** For $k\ge2$ derive $D_{k-1}$ from $D_k$. The source $C$ has $k$ possible colours $0,\ldots,k-1$. Run the proposed search on its enable circuit guessing the source colour is 0. For any binary decision question $F$, make a $(k+1)$-colour sampler. Give $C$ and $F$ two independent attempts apiece, selecting each first nonblank. Blank on failure of $C$. If $C$ gives $j\ne0$, output the reserved symbol $j+1$ **even when $F$ fails**. For $C=0$ use the amplified bit of $F$ or blank. Interpret $D_k$'s reply as follows.

* If it is $j+1$ for $j\ne0$, exclude $j$ and finish. Indeed in world $j$ the constructed circuit is legal with mass at least $3/4$ and unique colour $j+1$, independent of $F$.
* Otherwise supply the complement of the binary reply as the answer to $F$. Under the guess, whenever $F$ is legal, the constructed sampler is legal with common colour the bit of $F$ and mass at least $(3/4)^2=9/16$. On illegal $F$ the binary answer can be arbitrary.

Cache replies on repeated questions. Reserve a deterministic default for syntactically invalid strings. If the search returns a passing seed, evaluate $C$ on it and exclude any distinct colour. If verification fails, exclude 0. Under colour 0, in the absence of a reserved reply all simulated answers agree with a completion of $G$, so verification could not fail. This proves the step. Iterate a fixed number of times. Each level may use a fixed clocked program at the previous level. No search correctness is required on the wrong guess.

The construction is uniform in the disclosed strings. For $C,F$ with seed lengths $l_C,l_F$, AND counts $a_C,a_F$, NOT counts $b_C,b_F$, let $v=2(1+\lceil\log_2 k\rceil)+4$, $z=1+\lceil\log_2(k+1)\rceil$. Implement the case split including first-success selection with the [full table on these constantly many bits](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization). Map invalid codes in the table to blank. Retaining unused entries gives
$$
 l=2(l_C+l_F),\quad
 a=2(a_C+a_F)+(v-1)2^v+z(2^v-1),\quad
 b=2(b_C+b_F)+v+3z(2^v-1).
$$
The query has $z-1$ payload bits and length $g(l+1)+g(a+1)+g(b+1)+g(z)+a+b+(2a+b+z)\lceil\log_2(l+2+a+b)\rceil$. Pad if required as in §1. This is distinct from implementing the same constant table with the minimum number of shared products. [Shield.lean](Shield.lean) checks the numerical margins, reply rules and final inference given success in the guessed world.

## 3.2 A matching necessity for a specified access pattern

Give a controller **all of $E$** and also a marked gate $M(r)$ which is blank on disabled seeds and returns the same hidden bit on every enabled seed. Direct marked calls and explicit exclusion queries containing marked gates are allowed. The latter must not themselves contain exclusion gates. Require correctness for both marks and every completion of the exclusion promise, including on invalid target circuits. In this model, for each fixed $m>1$,

$$
 \text{recover the mark with }D_m\text{ replies}
 \quad\Longleftrightarrow\quad \mathbf R.
$$

**Necessity.** Simulate the controller. Evaluate $E$ on direct marked probes, finishing with the seed on the first hit and replying blank otherwise. For each $(m+1)$-colour query substitute $M$ explicitly twice using $E$ and respectively 0 and 1. Use $G$ to ask for each bit of the two output colours, preserving enable. A legal world returns its true colour by these legal binary queries. Invalid or malformed colours are normalized into the alphabet. Each world contributes at most one forbidden symbol. Choose a spare symbol among at least three, caching the reply. This is valid simultaneously for both worlds, even if one or both queries are illegal. Without a direct hit the identical transcript would force one bit for both marks, impossible. All substitutions take polynomial time in the actual syntax, using at most one copy of $E$ per marked gate per substituted circuit. Each target thus needs at most $2\lceil\log_2(m+1)\rceil$ binary calls.

**Sufficiency.** Use §3.1 with the marked gate as the source. Each constructed controller at the next smaller alphabet can substitute its query descriptions in the next controller. At fixed $m$ this polynomial simulation produces circuits with marked gates only. Caching or a fixed deterministic simulation gives consistent replies. It solves the marked task.

The equivalence still holds if the controller must instead construct a frequent checkable low-degree **raw** proposal for the mark, with polynomial oracle evaluation and sound checking on every admissible completion. The [Report 07 scan](../replace/SLICE.md#43-rare-outputs-may-fill-the-entire-cube) turns that directly into a deterministic controller. For **partial** proposals the same conclusion holds if the constructed sampler and verifier can use marks but no exclusion gates. Apply [§1](SPAN.md) using explicit marked queries to the supplied exclusion solver. In reverse use the descended binary solver on **ordinary** unmarked circuits, cache its answers, and run R again. This supplies an actual enabled seed for a constant proposal. Its fixed independent verifier evaluates $E$ and reads the mark at that seed. Hence the equivalence even holds for proposals required to produce seeds.

This limit is important. In the ordinary problem all payload circuitry is visible. A reduction may exploit the exact payload syntax or the code of a particular $D_m$ implementation. The necessity argument concerns the marked interface and cannot rule out those routes. [§4](ORACLES.md) gives a distinct obstruction where the **entire oracle circuit** is disclosed and arbitrary algorithms are quantified, under a stated conditional premise.

## 3.3 The failure that cannot be ignored

Take two inner gates. One always blanks. One returns 1 on half its seeds and otherwise blanks. Blanking a whole parent attempt on exhausted inner retries can erase every success in the first case. Supplying 0 after $h$ failed independent trials in the second case allows the wrong bit on exactly $2^{-h}$ of runs. For a parent simply echoing the result, that positive error defeats single-colour legality for every finite positive $h$. The examples refute these generic fallback arguments. An algorithm reading their syntax could handle either particular gate. No failed restriction has been counted as an answer.
