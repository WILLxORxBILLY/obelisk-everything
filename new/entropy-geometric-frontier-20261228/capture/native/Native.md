# Capturing a real site with the installed packet

[Report 30](../README.md) · [Native experiment](Capture.obl) · [All 129 settings](selectors.json) · [Executable lift](physical.py) · [Results](physical.log)

## 1. Access and cost

Use the [actual 527-turn cycle](../../cycle/native/Native.md) and [prescribed preparation](../../prepare/README.md). Preparation from a raw start costs 258 shared products in its specified circuit model. Moving forward by one phase uses the supplied 527 turns. The following is a post-installation experiment on one live input. It requires the fixed listener bank and four actor slots, plus access to the two boundary profiles to compute a live difference. Static profile sums are available by `other`. Their setup is distinct from running the turns. The profiles and stored readings remain in their original sorts.

Write $x$ for the installed profile. The original [four-slide reader](../../mass/native/Native.md) $f$ sums listeners $1,3,5,11,13$. Let $F_i=B(f,x)$ be its minus bit, $m=e_9$ the active marker, $c$ the centre, $e=e_{13}$ a silent displacement, and $u,v,t$ the three address changes $e_j+e_9$ for $j=6,7,8$. Address probes $k,l,o$ sum the corresponding three listeners at spacings three. In the two main experiments below, $a$ is a selector. In the order
$$
 (a,e),\quad (m,c),\quad (u,k),\quad(v,l),\quad(t,o)
$$
these are five orthogonal hyperbolic pairs. The code verifies these pairings. On all inputs $u,v,t$ are silent, and $B(m,x)$ is one exactly on active inputs.

**Fixed four-turn law.** Choose one installation alias $r=0$ or $1$, put $p_0=a+m+rt$ and $p_1=a+rt$, and issue the actors
$$
 p_0,\quad p_0+u,\quad p_1,\quad p_1+v .
$$
All commute. On an active input $i$ the first two hit iff $B(a,x)=0$ and the last two iff $B(a,x)=1$. At every flat all miss. Two effective hits give a net change $u$ or $v$ of exactly one address bit. The circuit returns to the packet without changing phase, sign or private coordinates. No external branch or new occurrence primitive is used. Each active start may execute this at any phase. Retaining its original name or restoring the old address is required when the observation is defined relative to that name.

**Four slots are necessary** for this exact displacement on a single profile by a fixed word whenever both outcomes occur. The actor span contains $u,v$ since all displacements are in that span. They are independent in the kernel of restriction of the pairing to the input span. The restriction has rank at least two. Indeed all displacements are linear functions of the initial actor pairings, and their span contains $u,v$. Thus the actor span has dimension at least four. This is a fixed-word cost. It excludes outside switching, extra profiles and precomputed receipts. Reversing the word undoes it. The marker-only control needs just $m,m+u$ and can report activity with no sign gain. A single turn cannot move by a displacement silent on the input.

## 2. All symmetric binary levels, including the optimum

Keep the [winning trace](../../cycle/winner.txt) $s$ and phase assignment. With cyclic advance $S$ and $N=1+S$ over the binary field, the installed profiles expose $N^9s$ through $N^{264}s$ by 254 private leaves, the private pair with the public centre, and the marker. They form the 256-dimensional space of all functions of phase modulo 256. Indeed they have independent successive ranks and $N^{256}=1+S^{256}$ annihilates them. No nonlinear read is required for any member once installed.

There are 128 opposing sign pairs $(i,i+256)$ for $0\le i<256$. To incur $j$ errors of each polarity, choose any $j$ of these pairs and take their indicator as an error mask. The [settings](selectors.json) use the first $j$ except for the simpler period-128 example below. Add its compiled linear listener to $f$ to obtain $a$. For the general mask use $e=e_{11}+e_9$ and replace the marker by $m+B(m,a)e$ to maintain the silent source and commuting actors. The supplied $j=0,18$ use the original $e,m$. Every integer $0\le j\le128$ therefore gives a four-slot word with two equal cells having
$$
 |E[X\mid\text{site},\text{address}]|=1-j/128 .
$$
Conversely a nontrivial deterministic two-site sign experiment with equal opposite magnitudes on 512 balanced starts necessarily has this form in counts. The two sizes must be 256 when the magnitude is positive. At zero both sizes need only balance internally. The lookup of every profile, sign and controlled transition is checked independently. The conditional variance in the whole packet is $(4/147)(1-(1-j/128)^2)$ under counted weights. Moving one unit between two positive flats as in Report 29 leaves this entire curve unchanged.

**A linear optimum.** Take the error flag $E_i=[7\le i\bmod128\le15]$. Each of the nine selected residues has two of each sign across its four copies. Thus $j=18$, and the receipt has the [optimal magnitude](../../receipt/Equilibrium.md) $55/64$. The mask is a sum of 43 installed private listeners. The selector adds the five disjoint listeners of $f$. With only those 48 atomic inputs, forming that particular sum uses 47 binary additions by the fan-in bound. Given the marker and two address changes, three further sums prepare the four actors for alias zero. These counts make no minimum claim over other equivalent masks or banks.

The earlier seven-raw-axis flag and the present flag have different access costs. The former has binary cyclic rank 511, as does its XOR with the sign. No fixed linear reader after fixed turns on the installed 265-dimensional orbit can give that earlier bit. Its Boolean construction remains valid. The new mask has **minimum possible binary cyclic rank 128** for 36 errors. A smaller rank would give period dividing 128. On that repeating block the weight must be nine, so applying $N^{127}$, the sum of all its shifts, gives one. That forces rank at least 128. The displayed mask meets it. Further, the observed code itself has **minimum rank 259** for this balanced two-code optimum. The four-slide sign has rank 259. A code of smaller rank would make the error rank 259. Its difference across 256 would then have rank three and period dividing four, with weight at least 128 unless zero. The error has weight 36, so this difference weighs at most 72, a contradiction. In the displayed construction adding a lower-rank error leaves rank 259. Here rank means dimension of the full cyclic row span, distinct from the one selected comparison.

The irrational weighted optimum can be reached by externally mixing settings 17 and 18 with respective probabilities $18-j_*$ and $j_*-17$ for $j_*=128(1-\sqrt{112/151})$. This requires an independent choice and hiding which setting was used from the recipient. Releasing that choice gives different conditional magnitudes and strictly misses equality. The common circuit family supplies no random source.

## 3. An authenticated profile that acts again

Use the following explicit alternatives. Either armed pulse may be omitted, independently of the other, with no unrelated writes or forged boundary. Dormant omissions do not change any physical outcome. Let $y$ be the actual endpoint, $D'=x+y$ the live displacement and $w_0=u,w_1=v$. At site $i$, possible displacements are
$$
 0,\quad p_i,\quad p_i+w_i,\quad w_i .
$$
Only the last certifies **both** armed pulses occurred. The final address alone confuses the last two. The following profile is executable on the two retained endpoints:
$$
 C=D'+e+T_{D'} e=(1+B(e,D'))D'.
$$
It equals $w_i$ on completion and zero on every failure. The computation needs one live turn and three additions including the displacement. At least one turn is necessary for the filter from a live displacement in the profile-expression model. Every affine map preserves the cancellation $0+p_i+(p_i+w_i)+w_i=0$, while the four returned codes sum to $w_i$. The marker-only control has the same filter with witness $c$.

The future action in this experiment is one turn on $k+l$ by $C$. It moves by $w_i$ on success and stays fixed on failure. Repeating restores the gate. Thus three distinct live receipt values, having linear span two, are necessary and sufficient when all three outcomes are possible and the next operation has no other information. Directly storing the returned profile occupies a live slot. A two-bit record identifies it but is not automatically a profile. Given a trusted successful active contact, only two classes remain. Issuing the capture word again in reverse costs four slots for a known successful run. General partial executions require retaining the actual omission pattern or the displacement to restore the endpoint by sum. Distinct displacements yield identical failure tickets. Reversibility of the full calculation requires retaining its inputs or reversible cleanup. No cost-free reset is presumed.

The alias does not affect $C$ or the completed displacement. After the first armed pulse the change in the third address probe $o$ reveals $r$. The same successful endpoint cannot identify it. Thus recording the actual actor is excessive for the stated future call and necessary for its exact intermediate history when both aliases are possible. A forged write of $w_i$ or compensating operations would defeat the certificate. The guarantee concerns the explicit alternatives above. A carried probe sees the same comparison before and after by preservation of the alternating form, even for partial execution. A fixed probe sees displacement. The operation or its timing can still reveal private information independently.

## 4. A strict adaptive advantage

For a recipient with comparisons of $D'$ but no command labels or independent selector, the three fixed probes $k,l,e$ suffice. The first two indicate the address change and the last rejects a single armed pulse. No two fixed linear probes suffice. Even at alias zero, images of $u,v$ must be distinct nonzero binary pairs, leaving zero and one other pair for all failures. Images of $p_i$ and $p_i+w_i$ must therefore differ by that same other pair for each $i$, impossible.

Two adaptive queries suffice, and fewer cannot encode the three outcomes. First query $l+c$. On zero query $k$, otherwise query $l+c+e$. The second result indicates completion. The first identifies the site on completion. The two-bit procedure tests the actual displacement, with access to both endpoints or their live sum. If only single-ended and public readings are available, these queries may require extra measurements or may themselves leak the old sign. Adaptivity here requires permission to select the next probe. The native code evaluates both alternatives and combines the results to check the decoder. It makes no implicit dynamic dispatch.

## 5. Reproduction

Run `bash verify.sh` here, or `bash verify.sh --full` with the [archived tools](../../native/README.md#reproducing-the-checks). The [emitter](emit.py) writes the projected program, with each command and partial-execution alternative expanded. Address and centre offsets suppressed at input commute with the four actors. Their contributions cancel in the displacement. The dual-probe projections intertwine all the turns in the declared hyperbolic span. The [independent lift](physical.py) checks every active start, inert summand, the installed advancing word, both aliases, all armed omission patterns at settings 0 and 18 and the complete symmetric family by address covariance. It also checks all 1,024 two-probe lists on the displacement span. Regenerate the exact settings with `python3 -I physical.py --build`.

The historical evaluator verifies 46 judgments, with an isolated reversal for each. The independent evaluator agrees without skips. The historical generator exits 2 at a missing `StandardComplexity` module. Lean accepts a scratch copy of its certificate dropping just that unused import. The finite judgments support the indicated local operations. The classification, resource lower bounds and population statements are mathematical proofs separate from that certificate.
