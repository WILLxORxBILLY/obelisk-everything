# What survives a change of question?

[Run the 3D experiment](index.html) · [See both states move](index.html#invariant) · [Explore anonymous counts](anonymous.html) · [Nine-question proof](Optimal.lean#L46) · [Native replay](check.log) · [Portable replay](portable.log)

**Every invariant of two states moved together is a function of their difference.** In the smallest deterministic model of the four records below, a single state has no varying invariant. For a pair, the full difference survives a step exactly when the questions agree. This conclusion can be obtained by a sequence in which neighboring questions are always different.

The starting point is one recorded comparison between successive answers. We know which question was asked when. We can discard every absolute answer, every starting label and every frequency. We still need to know which two events are consecutive in one run. The investigation locates where that link matters.

## The Nine-Question Theorem

Ask one fixed sequence, in this order.

```
X Z Y Z Y X Y X Z
```

Write 1 whenever two consecutive answers differ and 0 when they agree. A run produces eight bits. Require that each of these four particular records can occur.

| Observed changes | First two | Last two | Reconstructed starting answers in X, Z, Y order |
|---|---|---|---|
| 11011011 | 11 | 11 | 000 |
| 01010100 | 01 | 00 | 011 |
| 00101010 | 00 | 10 | 101 |
| 10100101 | 10 | 01 | 110 |

The last column is a **conclusion**, with one global choice of which answer to call 0. The rows can arrive in any order. Four arbitrary distinct records would not suffice.

Allow any time-independent deterministic instrument with three named questions and at most four internal states. Each question reads a bit from the current state and chooses the next state. Both functions are arbitrary. Count every piece of memory capable of changing a later response, including a clock. There is no stipulated charge table, reversal, repeatability, uniform population or shared starting state across runs.

Then exactly four states are needed. In suitable coordinates, the only possible rule is

| Asked | Read | Update to the three-bit profile |
|---|---|---|
| X | first bit | XOR with 011 |
| Z | second bit | XOR with 101 |
| Y | third bit | XOR with 110 |

One may reverse **all** answers together. This replaces the four even profiles by their complements and leaves the updates unchanged. The four-state model exists, so the bound can equivalently be framed as choosing a deterministic realization with the fewest states. The data provide the lower bound. Minimality is an additional modeling decision if the instrument could have more memory.

Write $p=(x,z)$, with $y=x\oplus z$. In the native v6 coordinates $X=(0,1)$, $Z=(1,0)$ and $Y=(1,1)$, the theorem recovers

$$
a(q,p)=\chi_B(q,p)\oplus k,\qquad F_q(p)=p\oplus q .
$$

The hidden choice $k$ is one bit shared by the whole description. The charge table here is a deterministic relation. A stochastic quantum preparation with a specified Born law requires separate justification.

### Why the rule is forced

1. **The first two changes label the starts.** All four pairs occur. A fifth starting label is unavailable. Index the starts by the observed record. [Labels](Labels.lean#L34)
2. **The last two changes force reversibility.** All four pairs still occur there. If two runs had merged during the first six updates they would have identical tails. Every question occurs in those six steps. Each update must therefore permute all four states. [Prefix](Prefix.lean#L27)
3. **The lost orientations collapse to one bit.** The changes in each row determine its answers up to a flip. Write the four possible flips as a function $f(p)$. In one orientation the nine answer columns are $x,\neg z,y,z,\neg y,x,y,\neg x,z$. Each column gets the same row-wise mask $f$. Because earlier steps permute the four starts, every occurrence of one question must have the same number of ones. Each question occurs in opposite orientations, so all three masked columns are balanced. Among the 16 masks only the two constant masks work. [Balance](Balance.lean#L51)
4. **The repeated blocks determine the permutations.** Call the unknown updates $A,B,C$ in X, Z, Y order. Write $m(x,z)=(x,1-z)$. The two ZY blocks begin at $Ap$ and $CBAp$. Their two answers complement each other. The first ZY block reads $(\neg z,y)$, so it uniquely labels $p$, and complementing both bits selects $mp$. Thus $CBAp=Amp$. Repeating the block brings us back to $Ap$. At position six, X reads $x$, so $A$ preserves $x$. A permutation within each two-point fiber squares to the identity and commutes with $m$. The last YXZ block now begins at $p$. It gives the Y reading $y$ and forces $Cp=(1-x,1-z)$. The block equation gives $Bp=(1-x,z)$, and the first Y reading then gives $Ap=mp$. [Rigidity](Rigidity.lean#L36) · [Reassembly](Nine.lean#L33)

### Why precisely nine

For **every** single fixed sequence of length at most eight, another four-state machine reproduces the adjacent disagreement record at every start and fails the claimed law under every relabeling and global flip. The Lean certificate checks 1,389 words using all three questions in order of first appearance, transports their witnesses to all orders and handles omitted questions separately. If a question is absent, its transition can simply be made the identity.

For the first eight questions of our sequence, a particularly simple rival has answers $(x,1-z,x\oplus z)$ and updates $A'=I$, $B'(x,z)=(1-x,1-z)$, $C'(x,z)=(1-x,z)$. The ninth question changes the last comparison in all four rows relative to the target. Try **First 8**, **Eight-step rival**, then **All 9** in the [viewer](index.html#nine).

[Individual witnesses](shorter.txt) · [Kernel certificate](Short.lean) · [All shorter words](AllShort.lean#L167) · [Unified optimality statement](Optimal.lean#L46) · [Independent enumeration](verify.py)

The cost is the length of a single fixed sequence, replayed from enough starts to observe the required records. Nine is neither the total number of trials nor a lower bound for adaptive experiments or a collection of settings.

## The Relative Charge Theorem

[Move a pair in 3D](index.html#invariant) · [Exact equivalence](Invariant.lean#L19) · [Classification of all invariants](Invariant.lean#L47)

Let $d=p\oplus r$ be the difference between two reconstructed states. After questions $q$ and $s$,

$$
d'=(p\oplus q)\oplus(r\oplus s)=d\oplus q\oplus s.
$$

Consequently $d'=d$ **if and only if** $q=s$. This forces matching interventions if the goal is to preserve the entire difference in one step. For a longer sequence it is the cumulative XOR that must match. A particular coarser statistic can survive other changes.

Every function invariant under the same update on both states has the form $g(d)$. Translate the first point to zero and the second becomes $d$. Conversely, the displayed calculation proves that every such function survives. A single point can reach every other point, so each invariant of one point is constant.

Sharing a question, sharing an incoming state and sharing a physical probe are three separate conditions. Even from one common incoming label, applying $p\mapsto p\oplus q$ locally just before the read preserves the answer to the chosen question. With different questions, both labels at readout now differ. [Local split](Motion.lean#L53)

## The First-Question Theorem

[Compare the two populations](index.html#first) · [Exact all-length histogram identity](Population.lean#L100) · [No common match](Population.lean#L120)

Give the ordinary four profiles four additional entry states with the same answers. Start uniformly on the entry states, independently of the question sequence. If the first question is Z or Y, it acts normally and enters the ordinary layer. If the first question is X, it reads normally and enters that layer **without** the usual X update. From then on, use the ordinary rule.

For a sequence beginning with X, entry state $p$ behaves like ordinary state $p\oplus X$ for the entire run. For a sequence beginning with Z or Y, it behaves like ordinary state $p$. Both reindexings permute the four starting labels. Thus every finite sequence has exactly the same histogram of full answer strings in the two populations. This also covers any statistic computed from those answers.

Now imagine reusing one specified start for XZ and ZX. Ordinary starts always give equal disagreement bits on those two experiments. Every entry start gives opposite disagreement bits. **No entry start has a single ordinary representative that works across those two choices.** That reuse experiment needs extra access. The two anonymous histograms do not provide it. The entry layer is transient and unreachable after the first step.

## The Fifth Start Theorem

If we keep only which strings are possible, a single extra entry state with initial profile 000 already suffices to break the common representative. It imitates the ordinary 011 start on X-first sequences and the 000 start on the others. This gives the same support at every length. Its transition merges states. [Shadow](Shadow.lean)

## The Three-Question Prediction Theorem

[Recovery from XZY](After.lean#L53) · [All later steps](After.lean#L66)

Allow arbitrary hidden memory. Fix one hidden start. For every continuation $w$ suppose the disagreements on XZY followed by $w$ can be reproduced by some four-state reference start, allowed to depend on $w$. The first two changes $(u,v)$ determine the unique reference

$$
p=(1-v, u\oplus v).
$$

XZY adds $X\oplus Z\oplus Y=0$. The same recovered $p$ therefore describes the future after XZY for **every** continuation. Two questions produce only one comparison, which cannot select among four starts. The observed projection returns after a double question. Hidden memory may still change. The all-continuation hypothesis is stronger than passing a single nine-question test when no state bound is imposed.

## The Permanent Continuation Theorem

For a fixed hidden start, let a finite list of candidates explain each finite experiment, possibly by a different candidate each time. A candidate passing a longer experiment must pass its prefixes. After any history there is some extension beyond which every surviving candidate works for every continuation. If a survivor can still fail, append a test on which it fails. Each such extension strictly shrinks a finite nonempty list. This proves existence, without a uniform time bound on extensions or a guarantee for every uncontrolled infinite trajectory. [General equivalence](Tail.lean#L53) · [Common answer orientation after one joining question](Tail.lean#L115)

## The Return Theorem

If that hidden start can return after any test by some continuation, the same finite collection of reference states, closed under transitions, contains one state that explains **all words from the outset**. Otherwise run a failing test for one candidate, restore the hidden start, advance the remaining candidates, and repeat. One concatenated test would defeat every candidate. Finite hidden systems with injective updates supply this return property. No synchronized reset of the reference is assumed. [Proof](Return.lean#L88) · [Finite case](Return.lean#L129)

## The Common Split Theorem

Consider any nonempty set of binary questions. Allow every reversible move that preserves the answer to the question just asked. A varying property survives **all** those moves precisely when every question partitions the states into the same two nonempty sets, possibly exchanging their answer labels. Otherwise, any two states can be connected in at most two moves. The argument swaps any pair of states that agree on a question. This tests what is forced before imposing the nine records. [Blind](Blind.lean#L102)

## The Two-Question Echo Theorem

With at most four states, suppose X immediately repeats its answer, and all four **ordered answers** to XZ occur. Then X twice restores the whole state. The sequential pair factors through the state after X. Four different pairs make this map a permutation. The two X-answer classes have two members each, so the permutation has square equal to the identity. If every static question pair gives all four answers, a third question must be the XOR of the first two up to a common choice of polarity. [Echo](Echo.lean#L52)

## The Fifth State Theorem

[Reveal the extra state](index.html#fifth) · [Lean counterexample](Five.lean#L66)

Duplicate 000 as a and b. Let X cycle a → b → 011 → a and fix the other two states. Let Z and Y fix every state. This machine is reversible, repeats each answer, has the even profile law and realizes all four ordered answers for every distinct pair. Its full answer histograms over the five starts agree with an immobile five-state machine for every word of length at most two. From a, the Z answer alone is 0 and the third answer in XXZ is 1. There is no four-state conclusion once that fifth state is available.

## The Seven-Setting Theorem

There is a second way to recover the rule with short experiments. These tests use the same deterministic system with at most four states. The endpoint comparison of a triple is the XOR of the two adjacent comparisons.

| Settings | Required observation |
|---|---|
| XX, ZZ, YY | Both answers agree on every start |
| XZX, ZYZ, YXY | The first and last answers differ on every start |
| XZY | All four adjacent-change pairs occur |

These seven settings force the same reconstruction. The three untested reverse triples must also flip their endpoints. [Cycle](Cycle.lean#L84) · [Seven](Seven.lean#L12)

## The Constant Change Theorem

More generally, assume immediate repetition, full XZY coverage and constant endpoint comparison for each ordered triple of form ABA, with the six constants unknown. Within the four-state bound these data force a bijective two-bit relative code and each update squares to the identity. If every reading is changed by at least one update, each question changes both other readings or neither. Requiring each question to change at least one reading forces all six changes. [First step](Relative.lean#L39) · [Reconstruction](Reconstruction.lean#L41) · [Parity argument](Pulse.lean#L92)

## The Parity Gap Theorem

[Rotate the response cube and rebuild an alignment](anonymous.html) · [Integer proof](Anonymous.lean#L73) · [Construction](Anonymous.md)

A separate experiment retains three anonymous columns of $N$ answers with yes counts $x,z,y$. Use the even response convention and allow every possible realignment. With $S=x+z+y$ and $M=\max(x,z,y)$, the fewest rows inconsistent with a single even profile is

$$
L=\max(S\bmod 2, 2M-S, S-2N).
$$

This measures the failure of a common-profile explanation. It does not count actual physical changes. In this experiment only the integer feasibility and optimality claims are formalized. The elementary realization by overlapping sets is given in the [note](Anonymous.md).

## What still has to be supplied

* **Ordered comparisons.** Disagreements are kept in order along one run. Losing their order or receiving only one pooled rate is a different problem.
* **A bound on memory, or a justification for minimality.** Four observed strings force at least four deterministic starts. They supply no physical upper bound. The first-question example has exactly four possible starting states and eight states in total.
* **Evidence beyond one run.** The four records are exact possibilities generated by the reference rule. This is a mathematical identification theorem. No physical data were collected. Noise and hidden randomness require a separate model.
* **The earlier quantum target.** The sibling proof in `lean-walk/control/Criterion.lean` studies the mean fraction of distinct names inside across legal finite mixtures. With its one-bit quantum device, cyclic closure and admissibility conditions, it requires one fixed nonzero dot product of the paired directions. The present deterministic comparison theorem supplies no Bloch direction calibration, distribution on distinct names or alignment of the two preparations.
* **Computational complexity.** Even unlimited computation on identical histograms yields identical conclusions. Assuming $P=NP$ cannot decide which of the two first-question populations generated them. Neither direction of the complexity question is resolved here.

## Reproduce

The verification uses Lean 4.36.0. Run the following commands from this directory.

```sh
./check.sh --portable
python3 -B verify.py
```

The portable path uses [eight definitions](input/Native.lean) copied from Obelisk. The native path `./check.sh /path/to/obelisk-v6` requires the existing Lean build of the sibling v6 checkout. It checks those definitions and imports the v6 refinement table. Both paths compile the same 25 research modules with warnings treated as errors. The additional portable input is counted separately. The script checks the reported theorem dependencies against the standard Lean axioms. The independent search verifies the shorter witnesses and enumerates the nine-question problem.

[Native log](check.log) · [Portable log](portable.log) · [Viewer checks](reader.log)

The two HTML pages run locally without external assets. Drag the scene, use the arrow keys to turn it, or zoom and save a vector figure. The first page also exports an 8000 × 5600 image. The optional `test-reader.cjs` uses Node, Playwright and Chromium. Set `PW_PATH` and `CHROMIUM` to override its local defaults.

| 3D view | High-resolution page | Vector figure |
|---|---|---|
| Nine questions | [PNG](prints/nine.png) | [SVG](prints/nine.svg) |
| Entry states | [PNG](prints/first.png) | [SVG](prints/entry.svg) |
| Five states | [PNG](prints/fifth.png) | [SVG](prints/fifth.svg) |
| Two moving states | [PNG](prints/invariant.png) | [SVG](prints/pair.svg) |
| Anonymous counts | [PNG](prints/parity.png) | [SVG](prints/parity.svg) |
