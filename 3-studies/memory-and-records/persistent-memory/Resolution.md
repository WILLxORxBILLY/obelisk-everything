# The Resolution Ceiling Theorem

How far can the cost of an unknown recovery time grow **at a fixed measurement resolution**? Fix $Q\ge2$ equal bins on each of the four wires and $h\ge1$ distinct times. Allow at most two starts per observed four-wire record at each time. Under the [unrestricted decoding rules](Precision.md#1-what-is-measured), the worst-case minimum number of common backup labels is exactly

$$
\boxed{
C_Q(h)=\min\{2\lceil h/2\rceil,\ 2\,\mathrm{lcm}(Q,2)\}.}
$$

Here the maximum is over finite starts and choices of the $h$ times, with the same $Q$ throughout. The cost in fixed bits is $\lceil\log_2 C_Q(h)\rceil$. This extends [The Quantized Pairings Theorem](Precision.md) to **every** integer grid size. It includes starts lying exactly on bin boundaries. Attaining examples can instead put all measured angles strictly inside their bins. Every single time in the construction costs one bit.

For example, 35 times and nine bins per wire allow a worst case of 36 labels, or six bits. With ten bins per wire the worst case over admissible configurations is 20 labels, or five bits. The two maxima use different possible sets of starts. The shared decoder can use an arbitrary finite table.

## Proof of the upper bound

Write $y=u/\pi$ modulo one and $q(y)=\lfloor Q\{y\}\rfloor$. The four measurements are $q(y),q(y+1/2),q(-y),q(1/2-y)$. Put $P=\mathrm{lcm}(Q,2)$. The union of their bin boundaries is the grid of multiples of $1/P$. For even $Q$ the half-turn in these units shifts by a whole number of bins. For odd $Q$ it interlaces a second grid halfway through each original bin.

There are $P$ open intervals of constancy. They have distinct signatures. For even $Q$ the first reading already identifies the interval. For odd $Q$ the first reading identifies a bin, and the second separates its two halves.

Start with the **earliest requested time**. At most $2P$ starts land in open intervals there, since each signature has at most two starts. Assign each of these starts its own color for now.

It would be unsafe simply to count open intervals and ignore boundaries. For any $z$,

$$
q(z)+q(-z)\equiv
\begin{cases}
0 & Qz\in\mathbb Z,\\
-1 & Qz\notin\mathbb Z
\end{cases}\pmod Q .
$$

These residues are distinct for $Q\ge2$. Use the first and third readings for $z=y$, or the second and fourth for $z=y+1/2$. If $y$ is on the effective grid, at least one such test detects a boundary and the corresponding bin index fixes the exact value of $y$ modulo one. Thus **a boundary reading can only coincide with the identical exact first wire**.

The dynamics multiplies $y$ by the integer $-3$, so every earliest-time boundary start remains on the grid. Any collision involving that start at any requested time is an exact collision, which must persist through the last requested time. There is at most one such partner in total. Each remaining boundary vertex therefore has degree at most one in the conflict graph. Color them one at a time using the same palette of $2P$ colors. At most one color is forbidden at each step. The independent matching bound $2\lceil h/2\rceil$ follows from [the graph argument](Precision.md#2-why-the-number-of-labels-is-bounded). Taking the smaller bound shows that it always suffices to use at most $C_Q(h)$ labels.

## Attaining the bound

Put $N=C_Q(h)$, an even number. Since $h\ge N-1$, use [the cyclic pairings](Precision.md#3-selecting-which-starts-coincide) on $N$ starts, repeating the first pairing for any remaining times. Assign the $N/2$ pairs of each matching different open intervals of the effective grid. This is possible since $N/2\le P$.

Choose even $m$ such that $3^m>4P$. For interval $[a/P,(a+1)/P]$ take

$$
c_a=\left\lfloor 3^m(a+1/2)/P\right\rfloor.
$$

The entire closed ternary interval $[c_a/3^m,(c_a+1)/3^m]$ lies within $1/(4P)$ of the chosen midpoint. Every value in it has distance greater than $1/(4P)$ from every effective boundary. Write $c_a$ in exactly $m$ ternary digits.

For each start, begin its ternary fraction with two fixed digits, say 10, followed by the blocks for its assigned intervals in time order. At $n_j=2+jm$ the exact update shifts the fraction left by that many digits. The first $m$ digits give the desired interval. The other digits can be chosen by the [periodic tag or rational-slope method](Precision.md#5-exact-starts-with-distinct-trajectories-at-every-time) to keep the starts distinct under every exact iterate. Angular perturbations of magnitude at most $\pi/(4P)$ at readout preserve all the bins. This is a readout margin, with exact dynamics between measurements.

All four readings agree within each pair, and different pairs have different readings. The union of the first $N-1$ matchings covers every pair of starts. A shared label must distinguish all $N$ starts, proving equality.

## The Last Pairing Theorem

On the construction with $h=N-1$ and no repeated pairing, dropping **any one time** changes the exact optimum from $N$ labels to $N/2$. Restoring that last time always costs precisely one fixed bit. Indeed the only nonconflicting pairs are the $N/2$ disjoint pairs of the omitted matching. Give each such pair a common label. No three starts can share one, since each start has just one possible companion. This also covers $N=2$ with an empty remaining set of times.

For the [eight-start example](Precision.md#6-eight-starts-seven-times-nine-bins-per-wire), the [exact enumeration](precision.log) covers all 128 selections. Six times require four labels regardless of the omitted time. With four times the optimum depends on which four are selected. Of the 35 selections, 21 need three labels and 14 need four. All use two fixed bits.

## The Split Bin Theorem

**Increasing the number of equal bins per wire can increase the backup cost on the same starts at the same time.** This can happen when the new grid does not refine the old one.

Take $n=2$ and starting angles $\pi/180$ and $\pi/150$. After two rounds their first record angles are $\pi/20$ and $3\pi/50$.

| Bins per wire | First record | Second record | Minimum backup |
|---|---|---|---:|
| 9 | $(0,4,8,4)$ | $(0,5,8,3)$ | 0 bits |
| 10 | $(0,5,9,4)$ | $(0,5,9,4)$ | 1 bit |
| 18 | $(0,9,17,8)$ | $(1,10,16,7)$ | 0 bits |

Direct substitution gives the entries. At nine bins the partner wire separates the two angles. At ten bins the partner offset is a whole five bins, and all four readings coincide. If the new bin count is a multiple of the old one, integer division reconstructs the older readings exactly, even on boundaries. Thus such a refinement cannot increase the minimum backup cost with unrestricted decoding.

[Exact replay](resolution.py) · [Replay results](resolution.log) · [Interactive readout](Index.html#resolution)
