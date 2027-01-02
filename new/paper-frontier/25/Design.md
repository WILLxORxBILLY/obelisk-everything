# Pricing the classical record too

## No missed detections give exactly weighted designs

Grant the same delayed singleton experiment and require no misses. For $1\le d<h-1$, achieving the sharp false alarm $1/[d(h-1)]$ with at most $M$ distinct classical results is equivalent to a positive weighted 2-design on the $h$ labels with block size $d+1$ and at most $M$ blocks. Normalize weights $c_B$ by
$$
 \sum_{B\ni i}c_B=1,\qquad
 \sum_{B\supseteq\{i,j\}}c_B=\frac{d}{h-1}\quad(i\ne j).
$$
This counts all retained side information at a fixed grade. Fresh randomness in the delayed test is allowed.

Here is the rigidity argument. Refine the instrument into Kraus branches as in [Memory](Memory.md). Since there are no misses, every nonzero column $x_i$ is accepted with certainty. Replace its effect by projection onto that column, setting inactive tests to zero. This reduces effects in the positive order. For a single such branch choose $b$ strictly between the two roots of
$$ (d+b)(bu^2+(d-1)l^2)-db=0 $$
with $0<b<1$. This interval exists by the explicit roots in Memory. Then the simplex bound $L=d/(d+b)$ strictly exceeds the other endpoint $u^2+(d-1)l^2/b$. The spectral proof gives $N=A\le L((1-b)N+bT)$ and hence $T\ge(1+1/d)N$. The desired worst-case equality forces equality in **every** nonzero branch, before and after decreasing the effects, and for every ordered false alarm after summing.

For $d=1$ this forces exactly two nonzero columns, necessarily opposite. For $d>1$ take the Rayleigh vector $y$ proportional to the vector of active column lengths. This attains the spectral maximum because the branch attains the operator norm and its output under the coordinate map is precisely that vector of lengths. Every coordinate is strictly positive. Hence every eigendirection has positive $w$ weight.

In the [ordered projection proof](Memory.md#the-dimension-enters-through-ordered-projections), the strict gap between the endpoint values forces $z=1/(d+1)$ by concavity after multiplication by $1-az$. At this endpoint the relaxed $p$ mass lies entirely on the kernel of $W$. The Cauchy step on the remaining weight has constant numerator density $h$ and forces a constant eigenvalue there. This value is larger than $a$ since the overall mean is one. Thus the kernel has exactly $1/(d+1)$ of the $w$ mass. The true $p$ mass must also lie entirely in that kernel, by equality in the reciprocal-eigenvalue comparison. Its codimension must be $d$, since otherwise the projection bound gives $p(\ker W)<1$.

Write $s$ for the number of active columns. All nonzero eigenvalues of $W$ coincide and its diagonal is one, so its kernel projection has constant diagonal $1-d/s$. Consequently $1-d/s=1/(d+1)$ and $s=d+1$. The kernel is spanned by the positive unit $y$, which now has equal entries. This is precisely the regular simplex with equal column lengths.

The columns span the register. Any discarded positive effect with zero contribution to $T$ is therefore zero. In particular the original effects are zero exactly off the block. Thus all nonzero hidden Kraus branches giving the same classical result have the **same block**, even though the index was introduced only for the proof. Aggregate the squared column lengths into $c_B$. Normalization gives the first design equation. Each active ordered pair gives false acceptance $1/d^2$ times this weight, proving the second.

Conversely emit the simplex on block $B$ with each column scaled by $\sqrt{c_B}$ and other columns zero. The total Gram has diagonal one and off-diagonal $-1/(h-1)$ by the equations. The isometry from the full simplex therefore exists, and the corresponding ray tests attain both requirements.

## Exact classical examples and the minimax endpoint

A pair-cover lower bound gives $M\ge h(h-1)/[d(d+1)]$. For $h=256$ and $d=1,3,15$, affine lines over fields of size $2,4,16$ respectively attain it. Every pair belongs to exactly one line. Give each line weight $d/255$. The exact report counts are **32,640, 5,440, 272**, hence 15, 13, 9 bits. [design.py](design.py) generates and checks every line and pair. At $d=255$ one full simplex needs no classical branch index.

For symmetric minimax with $d=1$, [Checkpoint 24](../24/Delayed.md#immediate-classical-reporting) gives $h+\binom h2$ reports. This many are necessary for $h\ge3$. Refine a randomized decoder into a deterministic accepted set by drawing its coins in advance, independently of the unknown label conditional on the report. For one report write $p$ for posterior mass in that set under uniform testing and $m$ for set size. The bound
$$1\le(h-1)(1-p)+(m-p)$$
is tight only for $m=1,p=(h-1)/h$ or $m=2,p=1$. In the first case equality in zero-sum Cauchy forces all other columns equal. In the second they vanish and the two surviving columns are opposite. These posterior patterns determine the accepted set uniquely, so decoder coins do not merge results.

Let $a_i$ denote probability of singleton report $i$ when $i$ is true. Conditional on any other label it has probability $a_i/(h-1)^2$. All miss rates equal $1/[2(h-1)]$ by equality of averages. Therefore $\sum_{i\ne j} a_i=(h-1)/2$ for every $j$, forcing $a_i=1/2$. Each ordered false positive now needs the pair contribution $(h-2)/[2(h-1)^2]>0$. Every singleton and every pair must appear. Thus at 256 labels the sharp classical minimax count is **32,896**, one bit more in fixed-width storage than the no-miss endpoint. This argument charges the complete classical record, including any retained shared coin.
