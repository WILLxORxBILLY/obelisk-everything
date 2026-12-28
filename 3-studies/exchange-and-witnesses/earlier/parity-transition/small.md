# Small alphabets and the exact tie comparison

This appendix reproduces the earlier small-alphabet bound. The rectangular model and its rectangle decomposition are the same as for a square, with \(m\) rows and \(n\) columns. Here \(M_q(m,n)\) denotes the largest number of distinct tables with a single prescribed record.

For \(q\ge3\), put \(l=\min(m,n)\). If \(l\ge12q\log(2q)\), the maximizing **difference** record is unique. Every bit has the same value

\[
\boxed{\tau=[q\text{ even}]\,[m\equiv n\pmod 2].}
\]

The threshold is sufficient. Write
\[
D=q-[q\text{ even and }n\text{ odd}],\qquad
H=q-[q\text{ even and }m\text{ odd}],\qquad
T=\frac{D^m H^n}{q!\,2^{D+H-2}}.
\]
Then, uniformly in the aspect ratio,
\[
\left|\frac{M_q(m,n)}T-(q)_{2q-D-H}\right|
\le 40q^4\exp(-l/(2q)),
\]
where \((q)_0=1,(q)_1=q,(q)_2=q(q-1)\). In particular this is a relative asymptotic formula for fixed \(q\). One odd dimension at even \(q\) costs a whole letter on the **opposite** side in the exponential rate.

The proof has two parts. Dominant label patterns eliminate most records. Exact coefficient inequalities distinguish records whose leading terms agree.

### Step 1. Count the dominant label patterns

Use equality parities in the proof. For each label \(z\), let \(a_z,b_z\) be its row and column multiplicities modulo two. A row of label \(z\) has parity \(b_z\), a column of that label has parity \(a_z\). Thus the positions with row bit \(\beta\) must be filled from the labels with \(b_z=\beta\), and similarly on the column side. We have \(\sum a_z\equiv m,\sum b_z\equiv n\pmod2\).

Fix a record. Write \(\beta,\alpha\) for its majority row and column bits respectively, resolving ties arbitrarily. Let \(u,v\) count the minority positions. The greatest possible number of labels with \(b_z=\beta\) is at most \(D\), since an even number of identical bits cannot sum to an odd number. The analogous bound for \(a_z=\alpha\) is \(H\). Call a pair of parity vectors dominant when both bounds are met. Retain only pairs satisfying the two total parities.

Let \(K\) be the number of dominant pairs passing these tests.

1. If \(D=q\) we require \(u=0\). If \(D=q-1\) there is a single exceptional label \(j\) with \(b_j\ne\beta\), and we require \(u\equiv a_j\pmod2\).
2. If \(H=q\) we require \(v=0\). If \(H=q-1\) there is a single exceptional label \(i\) with \(a_i\ne\alpha\), and we require \(v\equiv b_i\pmod2\).

Those are exactly the minority constraints, since every minority position is forced. For the prescribed record's size \(F\), we claim
\[
\left|F/T-K D^{-u}H^{-v}\right|\le
\delta=40q^4e^{-l/(2q)}. \tag{1}
\]

We give a uniform error proof because the case of a growing alphabet has a further consequence. Write \(\gamma=e^{-l/(2q)}\le(2q)^{-6}\) and \(\epsilon=2q\gamma^2\).

**Word estimate.** For \(1\le k\le q,\ h\ge l/2\) and prescribed consistent occurrence parities on \(k\) letters, the number of words of length \(h\) is
\[
2^{1-k}k^h(1+\theta),\qquad |\theta|\le\epsilon .
\]
Average \((\sum_i s_i)^h\prod_{i:\text{prescribed odd}}s_i\) over all independent signs. Wrong parities cancel and the two constant sign choices give the main term. Group the other sign vectors by the size \(j\) of the smaller sign class and use \((1-2j/k)^h\le e^{-2jh/k}\). The relative error is bounded by \((1+e^{-2h/k})^k-1\le e^{q\gamma^2}-1\le\epsilon\). Inconsistent prescriptions give zero.

Normalize assignment counts by \(q!T\). A dominant pair passing the tests contributes \(D^{-u}H^{-v}(1+\theta_1)(1+\theta_2)\) in these units. Indeed the two minority words are forced, and the two remaining words independently have specified consistent parities. With \(K\le q^2\) the total error from these factors is at most \(3q^2\epsilon\).

**A bound for fewer choices.** For any pair of vectors put \(x=D-|\{z:b_z=\beta\}|\) and \(y=H-|\{z:a_z=\alpha\}|\). Both are nonnegative. There are at most \(q^{2+x+y}\) pairs with given deficits, since the two minority label sets have sizes \(q-D+x\le1+x\) and \(q-H+y\le1+y\). The normalized assignment count per pair is at most
\[
(1+\epsilon)^2(2\gamma)^{x+y}. \tag{2}
\]
For example the majority row word has \(D-x\) available letters. In the word estimate its parity prefactor costs \(2^x\) relative to the normalization, and its exponential factor loses \((1-x/D)^{m-u}\le\gamma^x\). An empty alphabet gives zero. The remaining \(u\) positions use at most \(D\) letters each, since either parity class has size at most \(D\). The column bound is identical. Importantly, (2) also holds with the deficits **increased** when we forbid additional letters on majority positions. Their prescribed counts must then have parity zero, or the assignment is impossible.

**Lower bound on distinct tables.** From the dominant assignments keep those using every available majority letter in its majority positions. Discarding assignments that omit a letter costs at most \(2q^3(1+\epsilon)^2(2\gamma)\le8q^3\gamma\) by (2). Each retained assignment uses at least \(q-1\) labels on each margin. Its unmatched vertices on each margin must all have the same label, since the opposite margin omits at most one. The shared labels correspond to the uniquely determined rectangles. Therefore any two retained assignments yielding one table differ just by a simultaneous label permutation. There are at most \(q!\) of them per table. This gives the required lower bound on \(F/T\).

**Upper bound on distinct tables.** First count all assignments divided by \(q!\). The nondominant part after normalization is bounded by
\[
(1+\epsilon)^2 q^2\left((1-2q\gamma)^{-2}-1\right)
\le16 q^3\gamma
\]
by summing (2) with \(x+y\ge1\). Here and below \(2q\gamma<1/10\), \(q\sqrt{2\gamma}<1/10\), and \((1+\epsilon)^2<2\).

A table might have fewer than \(q!\) assignments. Give it the canonical realization with one label per rectangle and one per nonempty unmatched margin. If this leaves \(j\) labels unused, its orbit has \(q!/j!\) assignments. Thus an upper bound is obtained by adding, for every \(j\ge2\), the counts of assignments omitting a specified set of \(j\) letters summed over all such sets and weighted by \(j!\), again dividing by \(q!\). This covers the canonical orbit of every potentially undercounted table.

For each set the enlarged deficits \(x',y'\) satisfy
\[
x'+y'\ge\max(x+y,2j-2)\ge (x+y)/2+j-1,
\]
because neither remaining alphabet has more than \(q-j\) letters. Since \(\binom qj j!\le q^j\), the extra normalized cost by (2) is at most
\[
\frac{(1+\epsilon)^2 q^2}{(1-q\sqrt{2\gamma})^2}
\sum_{j\ge2}q^j(2\gamma)^{j-1}\le16q^4\gamma .
\]
Combining the errors proves (1), with \(\delta=40q^4\gamma\le40/(64q^2)<1/10\).

### Step 2. Separate the possible winners

* **Odd \(q\).** Both parity vectors must be constant to attain \(D=H=q\). Their total parities force \(\alpha=m\bmod2,\ \beta=n\bmod2\). Exactly the zero difference record has leading coefficient one. Every other one has zero.
* **Even \(q\), both lengths even.** Again \(D=H=q\). All four constant-margin records have leading coefficient one. Others have zero.
* **Even \(q\), \(m\) even and \(n\) odd.** Here \(D=q-1,\ H=q\). Necessarily \(v=0,\ u\equiv\alpha\). There are \(q\) choices for \(j\), giving leading coefficient \(q/(q-1)^u\) when the tests pass. The two contenders have \(u=v=0,\alpha=0\), with either \(\beta\). All other coefficients are at most \(q/(q-1)\). Transpose for reversed parities.
* **Even \(q\), both lengths odd.** Both parity vectors have one exception. Distinct exceptional labels require \(u\equiv\alpha,\ v\equiv\beta\) and contribute \(K=q(q-1)\). Coincident exceptions require the opposite two congruences and give \(K=q\). Thus only \(u=v=0,\alpha=\beta=0\) gets coefficient \(q(q-1)\). Every other coefficient is at most \(q\).

The gaps exceed \(2\delta\). The only ties left are at even \(q\) when a length is even. In both cases \(m\) may be taken even.

### Step 3. Break the ties by an exact inequality

For uniform equality records denote the count by \(F_{\alpha\beta}\), with column bit first. Let
\(C=\cosh y-1,\ S=\sinh y,\ C_x=\cosh x-1,\ S_x=\sinh x\).
We compare exponential generating functions, extracting \(m!n![x^m y^n]\) with \(m\) even. We compare coefficients in the stated degree ranges. The only identity needed is \(S^2=C^2+2C\).

First compare \(F_{01}\) and \(F_{00}\) for even \(q\). All active row groups have even size since \(\alpha=0\). For \(F_{00}\) any isolated row group has even size too. Count \(h\) nonempty row groups, including that isolated group if present. Each term has a common factor \(C_x^h/h!\). Its remaining factor in \(y\) is

| \(h\) | \(F_{01}\) | \(F_{00}\) |
| --- | --- | --- |
| \(h<q\) | \(S^h(1+C+S)\) | \((C^h+hC^{h-1})(1+C+S)\) |
| \(h=q\) | \(S^q\) | \(C^q+qC^{q-1}\) |

Use \(hC^{h-1}=0\) at zero. For the second column of counts the optional isolated row can be any of the \(h\) groups. On both sides arbitrary isolated columns are possible precisely when \(h<q\), giving \(e^y=1+C+S\).

For even \(h\) the inequality follows from \(S^h=(C^2+2C)^{h/2}\ge C^h+hC^{h-1}\). For odd \(h<q\) compare the odd and even powers of \(y\) separately.

* The odd part compares \(S^h(1+C)\) with \(S(C^h+hC^{h-1})\). Factor out \(S\) and expand \((C^2+2C)^{(h-1)/2}(1+C)\). The two leading coefficients in \(C\) give the desired bound, with equality for \(h=1\).
* The even part compares \(S^{h+1}\) with \((C^h+hC^{h-1})(1+C)\). The coefficients at powers \(h+1,h,h-1\) of \(C\) on the left are \(1,h+1,(h^2-1)/2\). For \(h\ge3\) the third is at least \(h\). For \(h=1\) the difference is the constant \(-1\), irrelevant for \(n>0\).

At \(h=3<q\), the odd-part surplus is \(2CS\), and the even-part surplus is \(C^2\). Therefore \(F_{01}>F_{00}\) for even \(m\ge6\) and \(n\ge4\). This settles mixed parities.

For even \(m,n\), transposition also gives \(F_{10}>F_{00}\). Finally compare \(F_{11}\) with \(F_{10}\). All active row groups now have odd size. For \(F_{10}\) with odd number of active groups, an isolated row group must also be odd. With even number of active groups an isolated row group would be even, and would change the following count, so we spell out the grouping. There are no isolated columns. Group the terms by the number \(k\) of **active** rectangles. The \(F_{11}\) series at even \(m,n\) is
\[
\sum_{\substack{k\le q\\k\ {\rm even}}}\frac{S_x^k S^k}{k!}.
\]
The \(F_{10}\) series has terms \(S_x^k C^k/k!\) multiplied by \(\cosh x\) if \(k<q\) is even, by \(S_x\) if \(k\) is odd, and by one at \(k=q\). Thus the even non-top terms include an additional \(C_x S_x^k C^k/k!\). We handle those terms next.

Collect consecutive odd and even active counts in \(F_{10}\). The exact difference of the projected series is
\[
\sum_{\substack{2\le h\le q\\ h\ {\rm even}}}
\frac{S_x^h}{h!}\left(S^h-C^h-h C^{h-1}\right)
-\sum_{\substack{0\le k<q\\ k\ {\rm even}}}
\frac{C_x S_x^k C^k}{k!}.
\]
Every bracket is coefficientwise nonnegative. The \(k=0\) subtraction does not matter for \(n>0\). For each other subtraction, retain the \(C^k\) term from the bracket at \(h=k+2\). This term has coefficient \(k(k+2)/2\) in that bracket. It pays for the corresponding subtraction with strict surplus at \(x^m\), since
\[
\frac{k}{2(k+1)}m![x^m]S_x^{k+2}
> m![x^m]C_x S_x^k .
\]
Indeed, \(m![x^m]C_x S_x^k\) is at most \(2^{-k}(k+1)^m(1+\epsilon)\) by the word estimate with one even and \(k\) odd letters. Allowing the even letter to occur zero times only increases this bound. On the other side, \(m![x^m]S_x^{k+2}\) is at least \(2^{-k-1}(k+2)^m(1-\epsilon)\). Their respective exponential factors have ratio
\(((k+2)/(k+1))^m\ge e^{m/(k+2)}\ge (2q)^{12}\).
The prefactor \(k/(2(k+1))\) is at least \(1/3\). Already \(k=2\) gives a strict gain for every even \(n\ge4\) at the assumed height. This proves \(F_{11}>F_{10}\), and transposition gives \(F_{11}>F_{01}\).

Returning to difference coordinates flips the row bits when \(n\) is odd and the column bits when \(m\) is odd. This gives exactly \(\tau\) in each case. The leading coefficient in (1) at the winner is \(1,q\) or \(q(q-1)\) according as \(2q-D-H=0,1,2\). This proves the bound.

