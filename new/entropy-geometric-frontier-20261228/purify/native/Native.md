# What a reversible receipt must disturb

[Report 32](../README.md) · [Program](Shadow.obl) · [Lift](physical.py) · [Output](physical.log) · [Certified judgments](native.log)

## 1. The native countermodel

Use the [Report 30 dictionary](../../capture/native/Native.md) and $T_a x=x+B(a,x)a$ over the binary field. A nonzero reader $f$ has a partner $a$ with $B(f,a)=1$. In a separate expression slot
$$
                  x+T_f x=B(f,x)f
$$
is a live actor. Turning $a$ by this actor moves it by the receipt itself. Repeat to undo. The source is still an input. This costs one turn and one sum, given access to both occurrences of the input. With only sums and fixed constants a function of a single live profile is constant or a translate of that profile. Neither gives a nonconstant two-valued actor on three or more distinct inputs. This argument concerns profile expressions. An in-place implementation must account for where the new profile goes.

For an in-place countermodel add a clean hyperbolic pair $d,e$ orthogonal to the system and an untouched reference summand. A supplied reference may correlate arbitrarily with the input. It never controls an operation. Write $x+y d+z e$ for system and flag, and $w=B(f,x)$. The fixed actors $f,f+d$ commute. Applying them once each gives exactly
$$
      (x,y,z)\longmapsto (x+zf,\ y+w+z,\ z).
$$
Thus with $y=z=0$ the old **entire system and reference** are unchanged and $e$ reads the answer. This is a comparison against the fixed $e$. A carried $e$ gives the old blank by isometry. Reversing the word clears the receipt. A known dirty $y$ can be subtracted. An unknown one can hide the answer. If $z=1$, even the system changes. A reference recording the old $B(a,x)$ detects that change with certainty.

The [program](Shadow.obl) includes all sixteen assignments of the two system coordinates and the two flag coordinates, with a separate copy of both system bits in the reference. It tests the expression receipt, its future action, the intermediate and final comparisons, the two distinct flag failures and restoration in reverse. All other system directions orthogonal to $f,a$ are fixed throughout.

This is an endpoint guarantee. A monitor of the first turn already sees an active displacement. Reusing the original system and reference alone, even under arbitrary further deterministic operations on them, cannot distinguish their restored values from the input. A continuation admitted to the flag can. Requiring equality of the entire joined profile against every fixed reader including $e$ would preclude the very receipt being tested.

## 2. Sharp cost and the necessary back action

Let $V$ be the system modulo its silent radical. Write $Cx=(B(f_i,x))_{i=1}^k$ for a full-rank comparison bank and $Fz=\sum z_i f_i$. Add $k$ independent flag pairs, with coordinates $y,z$. Require the clean update $(x,0,0)\mapsto(x,Cx,0)$ on a support spanning $V$, or simply require rank $k$ of the output on the allowed support for the length bound.

**Exactly $2k$ fixed turns suffice and are necessary**, counting preformed actors. Apply the two-turn word above for each row. For the lower bound let $A$ be the span of the issued actors. All output displacements are in $A$, so $A$ contains the $k$ flag directions. They pair silently with every input. The restriction of the actor pairings to the input span has rank at least $k$, since a displacement is a linear function of the initial pairings, by induction on the word. Rank plus nullity gives $\dim A\ge 2k$. The bound survives additional blank space. A separately dispatched selector or a preexisting copy is a different resource.

For a complete classification require also XOR on all old $y$ when $z=0$, and no further workspace. Every symplectic extension then has the form
$$
 (x,y,z)\longmapsto (x+Fz,\ y+Cx+Kz,\ z),\qquad
 K+K^{\mathsf T}=CF .
$$
Pairing with the fixed $y$ directions forces the last component. Pairing with the transformed system forces the first. Pairing the duals with one another gives the constraint on $K$. Conversely substitution verifies isometry. The ordered pairs of turns give diagonal ones and strictly lower entries $(CF)_{ij}$, with zero entries above the diagonal. Any symmetric change of $K$ is available by turns on flag directions, since the matrices $uu^{\mathsf T}$ span the symmetric matrices.

Thus a rank-$k$ reciprocal disturbance is unavoidable on the dual flag slice. The system returns exactly iff $z=0$. The square translates $y$ by $CFz$, so the whole operation has order two when the readers pair silently, four otherwise, for $k>0$. At $k=1$ the untwisted $K=0$ choice costs three turns. Append $T_d$. Two would require independent actors spanning $f,d$, and the sum of their two rank-one contributions cannot equal the alternating matrix with ones off the diagonal and zeros on it. Its diagonal would force the two actor vectors to coincide.

## 3. On the installed words

The [lift](physical.py) imports the hash-pinned [physical replay](../../capture/native/physical.py), reconstructs every original input and checks every installed advance. At each active address distinguish chronological bit $S_i$, four-slide bit $F_i=S_i+S_{i+4}+S_{i+6}+S_{i+10}$ and site $G_i=F_i+[7\le i\bmod128\le15]$. These are the three different binary profile comparisons in Reports 23 and 30. All eight triples occur. Six fixed turns record the triple, two record any single one. All 4,096 active inputs are checked against a correlated copy of the whole profile. The 286 flat summands remain inert. Counting the eight dual masks gives exactly one restoring mask for each input. This counts alternatives and supplies no frequency law.

Under the supplied count and the original names, disclosing $G$ gives $|E[(-1)^F\mid G]|=55/64$ at each active address. It removes $3025/150528$ from the mean signed defect and leaves $51/7168$. Disclosing $F$ removes $4/147$ and leaves zero. In each case the prepared source and reference return pointwise. This is a direct comparison of classical profiles. A coherent superposition and a projection back onto it would be a different experiment.

## 4. Sharp intermediate ceiling with a uniform seed

One can explicitly add a Hilbert-space interpretation while retaining only reversible basis permutations as actions. In this section alone, attach orthonormal vectors to profiles, extend permutations linearly, supply an uncorrelated pure seed $N^{-1/2}\sum_{i=1}^N|i\rangle$, and test the input purification
$$
             \sqrt{p}|++\rangle+\sqrt{q}|--\rangle,\qquad p+q=1 .
$$
The second sign is inaccessible. A basis label $j$ must remain legible in the discarded equipment. Let $L_{\pm j}$ be its required conditional probabilities, multiples of $1/N$. The sharp squared joint return over all such permutations is
$$
 f_{\rm perm}=p^2+q^2+2pq\sum_j\min(L_{+j},L_{-j}).
$$

Indeed, keep only output terms restoring the original system sign. For each sign their equipment words are distinct by injectivity. In the projection onto the input purification, each contributes amplitude $p/\sqrt N$ or $q/\sqrt N$. Coincident words can contribute the cross term at most $N\min(L_{+j},L_{-j})$ times per label. Attain this by keeping the sign and the seed index, pairing as many equal-label slots as possible and then filling the unmatched slots. Write the chosen label by addition into a blank register. This is reversible with a full label table supplied. The counting bound also allows an arbitrary relabeling of the discarded apparatus via permutations.

The coherent optimum for these sign-preserving classical likelihoods with arbitrary controlled amplitudes has $\sum_j\sqrt{L_{+j}L_{-j}}$ in place of the sum of minima, by Cauchy–Schwarz within each label. Vectors of conditional square roots on the label basis attain it. For $pq>0$, the two optima agree iff in each label the two probabilities are equal or one is zero. Growing a uniform seed cannot close a strict gap at fixed likelihoods.

**Nineteen distinct returns on the actual sign counts.** Fix one address. For the sign-only model take $N=256$ and pair the 256 phases of sign zero with the 256 of sign one. Such a pairing supplies a tensor decomposition. It does not follow from the phase clock. Neither a common time shift nor a fixed raw-word XOR flips $F$ everywhere, by exhaustion. Each side has 18 errors for the $G$ receipt. Let $t$ pairs have errors on both sides. Exactly $36-2t$ pairs share their label. For $p=q=1/2$, keeping the index and writing the actual site gives exactly
$$
             f=(146-t)/256,\qquad 0\le t\le18 .
$$
Every integer occurs. Assign $t$ slots to inversion, $18-t$ each to constants zero and one, and $220+t$ to direct copy. The replay builds all nineteen pairings from actual indices. Conditional on the supplied slot, prefill $y$ with the output for bit zero, then use the two-turn word with reader $f$ if the labels differ and zero otherwise. This is a slot-controlled permutation with a supplied preparation and selector. It claims no free coherent dispatch. The best value $73/128$ lies strictly below the [Report 31](../../sync/Reference.md) value $(1+\sqrt{1-(55/64)^2})/2$. A nonuniform pure seed with amplitudes $\sqrt{119/128},\sqrt{9/128}$ and conditional exchange attains the latter.

Finally, if the ultimate reference marks the **entire** phase, start instead with $512^{-1/2}\sum_i|i,i\rangle$. Keeping the phase and writing only $G_i$ gives squared joint return $\sum_j\Pr(G=j)^2=1/2$ by summing the projected amplitudes in each label. Extra distinguishable garbage can only decrease this value. No sign-only pairing changes that calculation.

## 5. Replay

Run `bash verify.sh` in this directory. The extended `bash verify.sh --full` uses the [archived tools](../../native/README.md#reproducing-the-checks). The [emitter](emit.py) regenerates the projected source with `--build`. The historical runner verifies 35 judgments and rejects each isolated reversal. The [second evaluator](independent.log) agrees on all 35. The historical generator exits 2 at the missing `StandardComplexity`. Lean accepts a temporary certificate omitting just that unused import. The physical lift compares all 26 native columns with independent coordinates. The general bounds and the conditional Hilbert interpretation are proved separately.
