# Implementing the 1948 terminal assignment

Use the [same paired operations](README.md#interface). Index calls from bit 11 down to bit 0. Write $t_i$ for the test phase inserted on the first occupation at slot i in the analytical replay. No phase bits are exposed to the physical controller. In the chronological report $011110011100$ the five open slots of the paired simulation are 10,9,6,4,1. The three splits are realized by actual raw measurements.

## Schedule

| Bit | Report | Physical operation |
|---:|---:|---|
|11|0|Bell visit|
|10|1|Open x on two fresh Bells and repair its frame|
|9|1|Open y in the same way|
|8|1|Complemented visit X|
|7|1|Bell visit|
|6|0|Read the sign of x by raw contact and produce block u|
|5|0|Bell visit|
|4|1|Read the sign of u by raw contact and produce block v|
|3|1|Complemented visit Y|
|2|1|Complemented visit V|
|1|0|Compare y and v through a matched spare pair|
|0|0|Bell visit|

A Bell visit uses $(|0,r\rangle+|1,1\oplus r\rangle)/\sqrt2$. The odd version uses a balancing endpoint on a spare mode. Read it in its two Bell sign states by a sharp cross pair, which sees $t_i$ in the simulation. Correct or discard the measured factor. The all-plus Bell tags select $t_{11}=t_7=t_5=t_0=0$. The other tags are also allowed. A complemented visit on a repaired block $|h^4\rangle$ temporarily sets the first bit to $1-h$ and the second to h, then undoes the change. This can use one endpoint flip with a spare. It contributes $(-1)^{t_i}$ and toggles the block sign by $t_i$.

The construction can route any deviation from the specified raw reports to a fresh run of the [34-call circuit](README.md) on paired blanks. All prior ancillas can be set aside and no reset of private memory is needed. This gives a finite controller containing the branch if unconditional delivery is desired, with a loose bound 46. The better standalone 34-call controller is separate. The other leaves of the old 82-node relaxation are not presumed implementable.

## Read a sign and issue the next coherent history

Use local endpoints $0,\ldots,7$ with $B(2j,2j+1)$ the named occupations. On $G_g$ take $B(0,2),B(4,6)$ as the two occupations. Their product is minus the ordered left parity, so the report equals $1\oplus g$. For a new phase t, the remaining state is $B(0,2)^t G_g$. Let $D_{ij}^{\pm}=(I\pm\gamma_i\gamma_j)/\sqrt2$. Apply $D_{12}^+$, then $D_{56}^-$ for $g=0$ or $D_{56}^+$ for $g=1$. In the latter case finish by $B(0,1)$ up to common phase. The exact result is $G_t$ in either case. [causal.py](causal.py) evaluates the four columns in the ordered Fock basis. In the actual circuit the two tested phase histories occur with the corresponding sums and differences of hidden matrices. Linearity applies before selecting the unknown matrices.

Thus slot 6 enforces $t_{10}\oplus t_8=1$ and slot 4 enforces $t_6=0$. At slot 1 the signs are $a=t_9\oplus t_3$ and $b=t_4\oplus t_2$.

## Compare through a spare

Place y,v on modes 0–3 and 4–7, with an additional vacuum on mode 8. Measure $J_i=B(2i+1,8+2i)$ for $i=0,1,2$. For each negative read apply $B(2i,2i+1) B(6,7)$ after the three reads. These operators stabilize the input cats and convert all three tags to the positive frame, with the same amplitude for each original tag record.

For the last link use a raw contact on $B(7,16),B(17,14)$. The product is $J_3 B(16,17)$. Since the spare was sharp positive, report zero enforces $a=b$. Phase $t_1$ applies $B(7,16)^{t_1}$, changing both the final link and the spare together. This avoids a residual unknown matching sign on the delivered cat.

Route the old endpoints into the following order by moving each required endpoint left by adjacent positive exchanges.

    0 9 2 11 4 13 6 15 1 8 3 10 5 12 7 14 16 17

Multiply the left endpoints of new modes 1,3,4,6 in ascending product order and apply $D_{16,17}^+$. The routed state is $G_a$ on the first four modes, three sharp vacuum modes, and $|t_1t_1\rangle$ on the last two. Each fixed three-tag record contributes magnitude $1/\sqrt8$ for compatible signs. The exact check covers eight records times eight choices of a,b and the inserted phase, including all wrong-parity zeros. Signs and scales are compared before normalization.

## Full coefficient equality and occurrence

For the plus Bell records, the live set is exactly

$$t=1024\oplus528i\oplus2j\oplus20u\oplus520v\oplus1280w.$$

The three complemented visits give the common sign $(-1)^{u+v+w}$. The output is

$$V_t=\frac{(-1)^{u+v+w}}{4\sqrt2}\,G_i\otimes |jj\rangle$$

up to fixed measured factors and one global phase. The magnitude is two fresh opening factors $1/\sqrt2$ and one link factor $1/\sqrt8$. The check compares all 4096 columns, including the 4064 zeros. Restricting to the sampled mask gives exactly $1024,1026,1552,1554$. The recorded masks 1408,96,540 agree with these measurements on the enlarged surviving domain at the respective splits. The first two equations can include the already-zero dummy bits 7 and 5. The last is precisely the equality of the two cat signs.

For physical matrices write $X_{r,t}=(M_{r,0}+(-1)^tM_{r,1})/2$. The Fourier expansion evaluates the same coefficients on products of X. The two $i=1$ sums vanish by the [1948 identity](../phase-orbits/README.md#3-why-report-1948-survives). Other Bell tags just replace the outer matrices or factors of the intervening Z, where the identity $PZQ=QZP$ holds for arbitrary Z. The three link tags have already been corrected. Thus **every nonzero refinement of this raw report delivers the cat**.

Use the transposed tuple of the [prior exact calculation](../phase-orbits/identity.py) to account for latest-on-left order. It consists of $I,I,\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right),\operatorname{diag}(1,i)$. With maximally mixed memory the 1024 numerator has squared Frobenius norm $4\cdot1024^2$ and the 1026 numerator vanishes. The probability of this particular plus-Bell record and one specified triple of link tags is

$$\frac12\frac{1}{32}\frac{4\cdot1024^2}{4096^2}=\frac1{256}.$$

Summing just the eight link records gives raw report probability at least $1/32$ on that tuple. This establishes possible occurrence. Other devices can assign it zero probability.
