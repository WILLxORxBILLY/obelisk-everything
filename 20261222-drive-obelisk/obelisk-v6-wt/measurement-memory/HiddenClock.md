# The Hidden Clock Theorem

A measurement can move the underlying direction substantially within a cell while leaving exactly the same sequence of possible states under a different clock. In our experiment the four rounds after a partial write do precisely the work of two passive rounds. The equivalence holds as a map, before any rounding of the next report.

## What changed from the original experiment

The underlying partner exchange sends the direction $y=u/\pi$ to $-3y\bmod 1$. The full record consists of $y,y+1/2,-y,1/2-y$ modulo one. Each wire reports the index of an equal bin under $\lfloor Q\{\cdot\}\rfloor$. As shown in [the observation proof](Window.md), these reports locate an open cell in a grid with $P=\operatorname{lcm}(Q,2)$ cells or identify an exact grid boundary. Use the cell to the right at a boundary. Write $Py=i+t$ with $0\le t<1$.

The earlier [eight-start calculation](Preparation.md) read each selected time in isolation. Here we keep measuring the **same ongoing trajectory**. The following intervention is an added modeling assumption. It is a map of the analog state conditional on its cell. It would require access to that state, since the recorded bits alone do not specify $t$.

1. Record the four bins.
2. Retain a fraction $\lambda\in[0,1]$ of the offset from the midpoint by replacing $t$ with $1/2+\lambda(t-1/2)$. Rebuild all four wires from the resulting direction.
3. Let the state advance through an even, positive number $d$ of partner rounds. Then read again.

Write $A=3^d$, $g=A\lambda$ and $F_g$ for the map from just before one read to just before the next. Then

$$
F_g(y)=\left\{g y+\frac{(A-g)(i+1/2)}{P}\right\}.
$$

**Exact clock criterion.** For any nonnegative integer $m$, the identity $F_g(y)=\{my\}$ on the entire circle holds if and only if $g=m$ and $2P$ divides $A-m$.

**Proof.** On any one open cell equality modulo one forces the difference of the lifted affine functions to be a constant integer. Their slopes must agree, so $g=m$. On cell zero the constant is $(A-m)/(2P)$, which must be integral. Conversely every other cell multiplies that constant by $2i+1$, and the formula also holds at every boundary. In particular, to reproduce $r$ passive rounds for an even $r$ use $m=3^r$ whenever these conditions hold.

For nine bins, $P=18$ and four intervening rounds give $A=81$. Choosing $\lambda=1/9$ makes $g=9$ and $81-9=2(2P)$. Thus

$$
F_9(y)=9y\bmod1,\qquad F_{81}(y)=81y\bmod1,\qquad F_{81}=F_9^2 .
$$

These two transitions commute. In any run of $a$ partial writes and $b$ passive steps the final state is $9^{a+2b} y\bmod1$, regardless of order. The intermediate reports can differ. [16,384 exact step checks](clockwork.log) cover every eight-step choice on the original eight starts.

## A clock that can be changed without losing the orbit

Write $x_j$ for the previous eight starting directions in units of $\pi$. Our first read is after two passive rounds at $y_j=\{9x_j\}$. Their common denominator is $D=(3^{33}-1)/2$. The [exact integer construction](Formal/Precision.lean) specifies the eight numerators. Since $9^{33}\equiv1\bmod D$, the slow orbit is periodic with period dividing 33. The [replay](clockwork.py) checks that the 33 states are distinct on each orbit. With $R$ denoting the four-bin report the words satisfy

$$
w_j(k)=R(\{9^k y_j\}),\qquad w^{\rm passive}_j(k)=w_j(2k\bmod33).
$$

Multiplication by two permutes these positions, with inverse 17 modulo 33. **Exact states and reports agree after the same reindexing for every start.** More generally a permutation of the coordinates of a complete report word leaves equality of words unchanged. If a decoder gets one specified coordinate at a time and a shared backup must serve all 33 possible coordinates, reindexing the menu also leaves the cost unchanged.

The two tasks have very different costs. The complete word identifies the start without a backup. With just one report at any requested position, a single silent position forces all eight labels, or three fixed bits. These costs assume the known protocol and known indices. Erasing clock labels is a separate question in [the invariant calculation](Invariant.md).

## The Silent Reading Theorem

Observe at rounds 2, 6, 10. Under $\lambda=1/9$ the first and third reports together identify all eight starts even though **the second report for each of the eight starts is $(3,7,5,1)$**. All eight underlying directions remain distinct at every common reading. With only the first two reports a one-bit backup is still necessary.

The first report separates the starts into four pairs, $07,16,25,34$. The third separates them into $17,02,36,45$. No pair occurs twice. The second report is the same across the eight starts by direct integer evaluation. For all later times distinctness follows from invertibility of 9 modulo $D$. The first six even-numbered reports (2 through 12, counting the first report as 1) are silent on this family. Report 14 divides the starts into two classes. This pattern does not continue indefinitely. See [the finite Lean proofs](Formal/FirstReading.lean) and [exact log](clockwork.log).

## The First Reading Theorem

For a single fixed choice of reports, unrestricted exact lookup and finite possible starts, the minimum number of labels is the size of the largest set producing any one available report history. Necessity follows by distinguishing its members. For sufficiency number the members inside each such set, reusing numbers between disjoint sets.

Here are the minimum fixed bits for the original eight starts. The decoder gets the reports specified in the column. The recovery target is the original start.

| State update | First alone | Second alone | First two | First three | Full 33 | One requested position among 33, shared label |
|---|---:|---:|---:|---:|---:|---:|
| Passive, $g=81$ | 1 | 1 | 0 | 0 | 0 | 3 |
| Partial write, $g=9$ | 1 | 3 | 1 | 0 | 0 | 3 |
| Contraction, $g=1$ | 1 | 3 | 1 | 1 | 1 | 3 |
| Midpoint reset, $g=0$ | 1 | 3 | 1 | 1 | 1 | 3 |

Under reset, all initial cell indices are even on the witness. Then $81(i+1/2)/18$ reduces to $1/4$ modulo one, a fixed point of this update. After the first report the later reports are all $(2,6,6,2)$. Keeping the first report leaves just one bit to supply. Discarding it forces three.

At gain one, all initial cells again lead to cell four. The within-cell offset is preserved, and cell four returns to itself. Thus the reports lose exactly the same distinctions as under reset, although the eight exact directions remain distinct. A decoder that also receives the exact current direction can tell these cases apart. The [joint recovery proof](Calibration.md) makes this distinction quantitative. The $g=1$ control is verified by the displayed recurrence and Python. The [Lean scope](Formal/README.md) describes the other settings.

The complete period, exact slopes and particular pairing pattern rely on the chosen preparation. The [tag control](Controls/README.md) deliberately changes the preparation while keeping the seven original pairings intact.
