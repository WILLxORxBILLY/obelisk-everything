# The 33 positions

This note fixes the inputs for the new study. It reproduces the eight-start construction from the December 12 persistent-memory study and explains what was varied. All directions below are fractions of $\pi$.

## Eight starts and nine possible tags

Number the starts by a row $r=0,\ldots,7$. For $j=0,\ldots,6$, let $b_j$ be the distance between $r$ and $j$ around a seven-cycle when $r<7$. For $r=7$ set all $b_j=0$. Write $[k]_3$ for two ternary digits, with leading zero if needed. Choose a tag $t=0,\ldots,8$. Form a word of 33 ternary digits

$$
10[b_0]_3\ 10[b_1]_3\ \cdots\ 10[b_6]_3\ 10[t]_3\ p.
$$

Choose $p=0$ or 1 so the digit sum is even. If $A$ is this word as a base-three integer, put $x=A/(3^{33}-1)$. Its ternary expansion repeats the word. The original starts used $t=r$. The [control](Controls/README.md) varies the tag and recomputes $p$. The first 30 digits are unchanged. All 72 possible words are distinct. The tags are a deliberate preparation choice. They are not supplied to the decoder.

## Seven observations

A direction $y$ has partner $Jy=y+1/2$ modulo one. An exchange with the perpendicular anchors $y,Jy$ sends a probe $z$ to $2y-z$ modulo one. This is reflection in the anchor line. Simultaneously letting each pair of $(y,Jy,-y,J(-y))$ act on the other old pair therefore sends $y$ to $-3y$ and preserves the four-wire form.

At time $n=2+4j$ without writes, the first wire is $3^{2+4j}x$ modulo one. Its ternary digits begin with $[b_j]_3$ followed by 10. The first of nine bin indices is $b_j$, with position in that bin between $1/3$ and $4/9$. Directly taking bins of $y,Jy,-y,J(-y)$ gives

$$
(b_j,\ b_j+4,\ 8-b_j,\ 4-b_j).
$$

Each bin class is a pair of starts at that time, consisting of $(7,j)$ or $(j-a,j+a)$ modulo seven for $a=1,2,3$. Every pair appears once because two distinct finite row indices determine a unique midpoint modulo seven. Changing the tag does not affect these seven readings.

For the original assignment the common denominator after cancelling two is $D=(3^{33}-1)/2$. Its coprimality with 3 ensures that multiplication by 9 on this grid is injective. [Lean input table and exact observations](Formal/Precision.lean) · [Digit and tag replay](independent.py)

## Repeated measurements

The first pre-read position in the new experiment is $y_0=9x\bmod1$. A passive read followed by four rounds advances by a factor of 81. A midpoint write retaining one ninth of the offset followed by four rounds advances by a factor of 9, as proved in [The Hidden Clock Theorem](HiddenClock.md). The seven old columns are slots 0 to 6 of the passive reading word, equivalently slots 0, 2, 4, 6, 8, 10, 12 of the partial-write word. They were originally designed to force pair coincidences. The new tests examine the rest of the orbit as well.
