# When the packet returns but its reader does not

[Report 31](../README.md) · [Old words](../../cycle/native/words.json) · [New words and ranks](words.json) · [Replay](physical.py) · [Local return](Lap.obl) · [Three-turn lift](Lift.obl)

## 1. The three physical cuts

Use the fixed binary F18 turns $T_a x=x+B(a,x)a$ and the two [Report 23 installations](../../cycle/native/Native.md). Here $U$ denotes one physical advance. This appendix works over the binary field. Its rank computations concern profiles, independently of any probabilities and of the real signed operator $JT$.

* Both old words advance all 4,096 active inputs, fix the 286 inert projections and have period 512 on the prepared packet.
* **Both old words have order 1,024 on their whole comparison space.** The displacement $U^{512}+I$ has rank 16 in each. A calibrated future use of a returned reader can distinguish those two laps. Merely reading the returned packet cannot.
* For the original 527-turn installation, every isometry with the same transitions on these inputs and the same comparison carrier has order 1,024. The chronological sign, four-slide sign and linear optimal site all require the second lap for exact reader return. A single extra orthogonal hyperbolic pair is necessary and sufficient to allow a globally synchronized advance. For the other, isotropic installation, the existing carrier suffices.
* The minimum length for a globally synchronized fixed word on either installation is **528 turns**, allowing the indicated extension and preformed actors. This lower bound survives arbitrary orthogonal enlargement. It does not count the setup of the actors, instruments, calls from other registers or commands selected by an external controller.

The [replay](physical.log) verifies both new words on every basis direction as well as every active start. The old files use 266 or 267 leaf and listener pairs and three other coordinates. The silent radical is a line. The respective observable dimensions are 534 and 536. All theorems below are on profiles modulo that line. A raw coordinate equality in the replay is stronger. The inactive entries are kept in a separate inert summand. Recruiting extra degrees from another bank would change the stipulated carrier.

## 2. Exact return criterion for the first installation

Let $W$ be the span of all prepared states and $N=U+I$. At address zero take $y_i=N^i x_0$ for $0\le i\le264$. In both installations $Ny_{264}=0$. These 265 vectors and the three fixed address differences are independent and span $W$. This follows from the [cyclic rank construction](../../cycle/native/Native.md) and is checked directly on the original words. At the first installation the only nonzero pairings in this basis are between $y_0,y_1$. At the second all vanish. Thus in the first carrier $W^\perp=H$ is the span of $y_2,\ldots,y_{264}$ and the three address differences, by dimension. In particular $H^\perp=W$.

Every agreeing isometry has this same restriction to $W$. Write $N^*=U^{-1}+I=U^{-1}N$ for its adjoint displacement. For reader $v$ let $r$ be zero if it vanishes on the address-zero orbit, and otherwise one plus the largest index with $B(v,y_i)=1$. This is the cyclic rank of its answer trace because each forward difference of the trace pairs $v$ with the corresponding shifted $y_i$.

For $r\ge3$, put $w=N^{r-2}v$. It pairs to zero against every $y_i$ with $i\ge2$, since $(N^*)^{r-2}y_i$ is a combination of terms of index at least $r$. It also pairs to zero against all fixed differences. Yet $B(w,y_1)=1$, since the leading term of $(N^*)^{r-2}y_1$ is $y_{r-1}$. Hence $w\in W$ has coefficient one on $y_0$. Its height, the least exponent annihilating it under $N$, is exactly 265. Consequently
$$
 \operatorname{height}(v)=r+263,\qquad
 U^{512}v=v\quad\Longleftrightarrow\quad r\le249.
$$
For $r\le2$, already $Nv\in W$ and the same return test holds. We used $U^{2^j}=I+N^{2^j}$ in characteristic two. This argument generalizes to a chain of length $s\ge3$ with these pairings and coisotropic span. The height is $r+s-2$ for $r\ge3$.

On the actual installation the chronological reader has height 528, the four-slide reader 522, and [Report 30's linear optimum](../../capture/Rig.md) also 522 by rank 259. The extreme height 528 forces order 1,024. The kernel of $N^{512}$ cuts out exactly the last sixteen trace coefficients in ranks 250 through 265. Nondegeneracy makes these constraints independent. Thus the rank 16 is forced. The [data](words.json) include readers immediately on either side of the cutoff. The criterion is for return on the whole carrier. Restrict either reader to the prepared orbit alone and every old answer returns.

## 3. What distinguishes the laps?

Let $f$ be the actual four-slide actor, the sum of listeners $1,3,5,11,13$. On either old word $\delta=U^{512}f+f$ is the sum of leaves $0,6,9,12$ and the first private-pair vector. It vanishes as a question on all starts. Let $b$ be listener zero and $a$ leaf 13. In order $f,\delta,a,b$ the only pairings are between the first and third and between the second and fourth. On a prepared input $x$ write $h=B(f,x)$. At lap parity $j$ the returned actor is $g=f+j\delta$. Then
$$
 B(g,x)=h,\qquad B(b,T_gx)+B(b,x)=jh,\qquad B(b,T_ga)=j.
$$
The last equality is a one-turn calibration on a prepared test profile. One binary observation suffices to tell the two possible actors apart and zero cannot. Repeating a turn restores the test profile. A probe transported with the target preserves its old reading. An idle history and two full laps still agree at this cut. The test certifies parity on this promised path family, never that any particular execution occurred without such a promise.

[Lap.obl](Lap.obl) tests all eight combinations of $h,B(b,x),j$. The complementary dimensions of the indicated four-space do not affect the tests because the actors lie within it. One cannot assume the lap count independent of the input merely because its operational test uses a separate test profile.

## 4. Why 527 slots can never synchronize this preparation

Allow a larger comparison carrier. Write $M=\operatorname{im}N$, $D=NW=\langle y_1,\ldots,y_{264}\rangle$. The restriction of the pairing map $M\to W^*$ has rank 264 since $N^*W=D$ has that dimension. Its kernel contains $D\cap W^\perp$, of dimension 263 in the first installation and 264 in the second. Thus the respective movement ranks are at least 527 and 528. A word needs at least that many turns since its actors span all displacements.

Suppose the first case has rank exactly 527. Then $M\cap W^\perp=\langle y_2,\ldots,y_{264}\rangle$. Choose $v$ pairing to one with $y_{264}$ and put $w=N^{263}v$. The argument above shows $B(w,y_1)=1$ and all pairings against $y_i,\ i\ge2$, and the fixed differences vanish. Even in the enlarged carrier one has $w=y_0+c y_1+z$ for some $z\in W^\perp$. Since $N$ preserves $W^\perp$, $Nz$ is in the displayed kernel. Therefore $Nw$ is $y_1$ plus higher terms. It follows that $N^{527}v=y_{264}\ne0$. This contradicts $U^{512}=I$. So at least 528 turns are necessary.

## 5. A matching physical word

In the first installation add a mutually hitting pair orthogonal to the original carrier. A single extra orthogonal direction would be silent. If arbitrary new pairings with old representatives are allowed, the resource proved necessary here is an increase of two in effective alternating rank. The same-carrier proof forbids rank 534 and alternating ranks are even. The second installation already has rank 536.

Denote the ordered basis of $W$ above by $Y_i$, now including the fixed directions. Construct commuting duals $D_j$ with $B(Y_i,D_j)=[i=j]$. In the first case take $D_0=Y_1+$ the first new direction and $D_1=Y_0+$ the second. For subsequent duals use solutions on the original carrier, made mutually orthogonal by adding earlier radical vectors of $W$. In the second case apply this last procedure to every index. Put $X_i=Y_i$ except in the first case where
$$
 X_0=Y_0+D_1+D_2,\quad X_1=Y_1+D_1,\quad X_2=Y_2+D_0 .
$$
The $X_i$ commute and are dual to the $D_j$. For $S X_i=X_i+X_{i+1}$ on $i<264$ and identity on the rest, take the direct action $S,S^{-t}$ on these two frames. This agrees on every $Y_i$ by substitution. Its movement rank is 528 and its order 512.

[Lift.obl](Lift.obl) executes three turns by $u=X_{i+1},v=D_i,u+v$. Their combined addition is $B(v,x)u+B(u,x)v$. Descending $i=263,\ldots,0$ implements the required action in 792 slots. The replay checks the local columns on each basis direction at every stage.

To shorten this word, write $V$ for the current residual map. Choose a trial $x$ with $B(x,Vx)=1$. Then left multiplication by the turn at $x+Vx$ fixes $x$ while preserving the old fixed subspace. It lowers movement rank by one. There is no assumption that every greedy choice finishes. The [compiler](physical.py) supplies a reproducible successful search and [both explicit 528-actor lists](words.json) under the field `shortest`. The checker independently multiplies those lists and compares them to the full 792-slot maps on every coordinate, including the silent line. This is an existence certificate with the preceding lower bound. No random choice enters execution.

## 6. Verification scope

Run `bash verify.sh` here, or `bash verify.sh --full` with the [archived tools](../../native/README.md#reproducing-the-checks). The emitter regenerates both programs with `python3 -I emit.py --build`. To regenerate the words use `python3 -I physical.py --build`. The [historical evaluator](native.log) checks 29 judgments and rejects each isolated reversal. The [independent checker](independent.log) agrees without skips. Archive certification exits 2 on its missing `StandardComplexity`. Lean accepts temporary copies removing just that unused import. The local dictionaries, actual word products and general necessity proofs have separate verification scopes. Enlarging or rescheduling the physical carrier leaves the original conditional sign means untouched. It cannot by itself change the order of the December signed compression return.
