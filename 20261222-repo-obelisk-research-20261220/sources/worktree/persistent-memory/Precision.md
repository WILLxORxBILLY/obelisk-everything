# The Quantized Pairings Theorem

**Each of seven observation times needs just one backup bit on its own. A single backup that serves all seven must identify the start completely, using three bits.** This happens on eight distinct starts even when the decoder has unlimited computation, reads all four quantized wires, and knows which time it is answering for. With exact wires there is no need for backup on these same starts.

More generally, fix $h\ge1$ distinct observation times and a finite set of starts. Suppose no observation at any one time is shared by more than two starts. The maximum possible number of labels needed for a common backup, over choices of starts, times and grid resolution satisfying this hypothesis, is

$$
\boxed{C(h)=2\lceil h/2\rceil
=\begin{cases}h+1&h\text{ odd},\\h&h\text{ even}.\end{cases}}
$$

The maximum fixed-length cost is $\lceil\log_2 C(h)\rceil$ bits. At the examples attaining the bound, every individual time needs exactly two labels. The construction has a positive error margin for the observed angles.

[Exact replay](precision.py) · [Lean certificate](Formal/Precision.lean#L174) · [Fixed-resolution extension](Resolution.md) · [3D view](Index.html#precision)

## 1. What is measured

A direction is an angle modulo $\pi$. Write $Jx=x+\pi/2$, and start with the ordered record

$$
s(x)=(x,Jx,-x,J(-x)).
$$

Use the same simultaneous partner exchanges as in [the exact model](Cube.md#1-the-exchange-and-the-tuple). An exchange with anchors $y,Jy$ acts as $z\mapsto2y-z$. Each old pair acts on the other. The full state after $n$ rounds is therefore $s(u)$ with $u=(-3)^n x$.

Choose one even integer $m\ge2$ and put $Q=3^m$. At every observation time the decoder receives the result of applying the same quantizer to all four wires.

$$
q(a)=\lfloor Q\{a/\pi\}\rfloor,\qquad
R_n(x)=\big(q(u),q(Ju),q(-u),q(J(-u))\big),
$$

where braces take the fractional part. Each wire has $Q$ bins. The state evolves exactly between observations, with quantization confined to the readout. The decoder gets one record $R_n(x)$, the time $n$ and the backup label, and must return the exact member $x$ of the specified finite starting set. Arbitrary decoding, including a table of the known starts, is allowed. Only the backup label is charged. The label must be selected before the requested time is disclosed.

## 2. Why the number of labels is bounded

Use a graph with one vertex per start. Join distinct vertices when they share a four-wire readout at any requested time. A valid assignment of backup labels is precisely a proper coloring. Equal readout and equal label make exact decoding of the pair impossible. Conversely, the time, readout and color determine at most one start, and a lookup suffices.

When every readout class has at most two members, one time contributes a matching, a set of vertex-disjoint edges. The union of $h$ matchings has degree at most $h$. Greedy coloring in any order takes at most $h+1$ colors, since each new vertex has at most $h$ already colored neighbors.

For even $h$ the upper bound improves to $h$.

* If $h=2$, any cycle must alternate between its two matchings, so no odd cycle occurs. Paths and even cycles admit two colors.
* For even $h\ge4$, components of maximum degree below $h$ take at most $h$ colors by the preceding greedy bound. A component of degree $h$ cannot be the complete graph $K_{h+1}$. On its $h+1$ vertices each matching would contain at most $h/2$ edges, so $h$ matchings would supply at most $h^2/2$, short of $h(h+1)/2$. The component is also too high in degree to be an odd cycle. Thus [Brooks's theorem, Stiebitz and Toft, Theorem 1.1](https://www.cambridge.org/core/books/abs/topics-in-chromatic-graph-theory/brookss-theorem/854C6C31329CA1F88FA91417A1F645BC) gives $h$ colors.

## 3. Selecting which starts coincide

Take the even number $N=C(h)$. Label one vertex $\infty$ and the remaining vertices by residues modulo $N-1$. The first $N-1$ times pair the vertices by the rule below for $j=0,\ldots,N-2$.

$$
\{\infty,j\}\quad\text{in bin }0,\qquad
\{j+a,j-a\}\quad\text{in bin }a,\qquad
1\le a\le (N-2)/2 .
$$

These are vertex names and assigned first-wire bin numbers. Each list is a perfect matching because the nonzero residues modulo the odd number $N-1$ occur in opposite pairs. The lists cover each edge exactly once. The pair involving $\infty$ appears at its named time. Two finite vertices determine $j$ uniquely as half their sum modulo $N-1$, and then determine $a$ up to the sign already identified in the pair. For $N=2$ there is only the pair involving $\infty$. When $h$ is even, use the first matching once more at a new time to reach $h$ times.

The union is the complete graph on $N$ starts. If these readouts can be realized, all $N$ labels are necessary. The construction below works for **any** prescribed list of perfect matchings on $N$ vertices, with distinct bin numbers for the $N/2$ different pairs within each matching. Only the complete-graph list is needed for sharpness.

## 4. Encoding the list in the original dynamics

Choose even $m\ge2$ with $Q=3^m\ge N/2$. For vertex $i$ let $k_{ij}$ be its assigned bin at matching $j$, and let $b_{ij}$ be that bin number written as a block of exactly $m$ ternary digits, with leading zeros. Take the observation times

$$
n_j=2+j(m+2),\qquad j=0,\ldots,h-1.
$$

Choose a starting fraction $x_i/\pi$ with ternary digits beginning

~~~text
0. 10 b_i0 10 b_i1 10 ... 10 b_i,h−1 10
~~~

Here each 10 is a pair of ternary digits. At an even time $n_j$, multiplication by $(-3)^{n_j}$ shifts precisely $n_j$ digits left. The new fractional part begins with the block $b_{ij}$ followed by the two guard digits 10. Consequently, writing $k=k_{ij}$,

$$
Q\{u/\pi\}=k+\theta,\qquad 1/3\le\theta\le4/9 .
$$

This interval is wholly below one half. Put $d=(Q-1)/2$. The fractional positions of the four wires, measured in units of a bin before reduction modulo $Q$, are

$$
k+\theta,\quad k+d+1/2+\theta,\quad
-k-\theta,\quad -k+d+1/2-\theta.
$$

Thus the full readout is

$$
\boxed{(k,\ k+d,\ -k-1,\ d-k)\pmod Q.}
$$

The first entry distinguishes different bins. The remaining three never distinguish members of one assigned pair. In particular no claim about the additional wires is inferred from the first wire alone.

The distance of every one of the four scaled positions from an integer is at least $1/2-4/9=1/18$. Independent perturbations of the four observed directions by strictly less than

$$
\frac{\pi}{18\cdot3^m}
$$

in circular distance therefore leave every bin unchanged. This margin concerns the final readout at the listed times. An error introduced before many rounds could be magnified by the dynamics.

## 5. Exact starts, with distinct trajectories at every time

**Rational multiples of $\pi$.** Number the vertices from zero to $N-1$, using $N-1$ for $\infty$. Append a tag consisting of the vertex number in a common width of $a=\lceil\log_3 N\rceil$ ternary digits. Append one last digit, 0 or 1, making the digit sum even. Repeat this entire word periodically after the ternary point. The word has length

$$
K=h(m+2)+2+a+1.
$$

If $A_i$ is the integer represented by that word in base three, the starting fraction is $x_i/\pi=A_i/(3^K-1)$. The common width and distinct tags give different fractions even when two vertices always share a bin. Each word contains both a zero and a one, so its periodic expansion is unambiguous. The parity digit makes $A_i$ even. Every fraction therefore has a common denominator $(3^K-1)/2$, coprime to three. When $K$ is odd this denominator is odd as well. For even $K$ one may append a zero to every word before repeating it, which makes the resulting length odd and preserves all assigned blocks and digit parities. Multiplication by $-3$ is invertible modulo the common denominator. The exact first wires of different starts are consequently distinct at every common integer time $n\ge0$.

**Rational projective slopes.** Alternatively, keep the finite prefix through the last guard and the vertex tag. Its ternary interval has nonempty interior, disjoint from the interiors for other tags. Choose a direction strictly inside each interval having rational slope. This is possible by density of rational numbers and continuity of the tangent and its local inverse away from the vertical direction. The same block and margin calculation applies unchanged. The mapping $x\mapsto-3x$ is injective on rational slopes, including the vertical projective point. Indeed if two outputs coincide, the difference of their inputs is a rational projective direction $[a:b]$ whose triple is zero. Rationality follows by multiplying one complex representative by the conjugate of the other. The imaginary part of $(a+ib)^3$ gives $b(3a^2-b^2)=0$, so $b=0$ since $\sqrt3$ is irrational. Thus these exact starts remain distinguishable under every iterate as well.

Both realizations give the same four-wire readouts at the listed times. With exact observations the known time identifies the start uniquely, and the allowed lookup decoder needs zero backup bits.

## 6. Eight starts, seven times, nine bins per wire

Take $N=8$, $h=7$, $m=2$, $Q=9$, and call vertex 7 the vertex $\infty$. The four signatures for pair bins 0 through 3 are $(0,4,8,4)$, $(1,5,7,3)$, $(2,6,6,2)$ and $(3,7,5,1)$. With two tag digits, $K=33$ and the common denominator for $x_i/\pi$ is $(3^{33}-1)/2=2{,}779{,}530{,}283{,}277{,}761$.

| Vertex | Numerator | $n=2$ | 6 | 10 | 14 | 18 | 22 | 26 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 938525771385702 | 0 | 1 | 2 | 3 | 3 | 2 | 1 |
| 1 | 972412021026704 | 1 | 0 | 1 | 2 | 3 | 3 | 2 |
| 2 | 1007145558470145 | 2 | 1 | 0 | 1 | 2 | 3 | 3 |
| 3 | 1041889556256827 | 3 | 2 | 1 | 0 | 1 | 2 | 3 |
| 4 | 1042318494501108 | 3 | 3 | 2 | 1 | 0 | 1 | 2 |
| 5 | 1008008601352550 | 2 | 3 | 3 | 2 | 1 | 0 | 1 |
| 6 | 973269833742351 | 1 | 2 | 3 | 3 | 2 | 1 | 0 |
| 7 | 938091470606255 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

Each time column gives the first-wire bin. For an integer check with numerator $A$ and the displayed denominator $D$, take $U=(-3)^n A\bmod D$. Reduce $2U,2U+D,-2U,-2U+D$ modulo $2D$, multiply each residue by 9, then divide by $2D$ rounding down. These are the four bins.

Every column pairs the eight starts, so one bit picks the correct member of each pair once the time and record are known. Every two vertices share a signature in exactly one column. A shared backup must tell all eight apart, requiring three bits. Errors smaller than $\pi/162$ radians per observed wire leave the table unchanged.
