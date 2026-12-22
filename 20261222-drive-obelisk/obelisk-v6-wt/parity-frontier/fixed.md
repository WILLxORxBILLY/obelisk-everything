# A parity law for the maximizing record

Let \(m,n\ge1\). Give each of the \(m\) rows and \(n\) columns a label from a common alphabet of size \(q\), allowing repetitions and unused labels. Let \(X_{ij}=1\) if the labels differ and 0 otherwise. A record consists of the \(m+n\) parities of its row sums and column sums. Its fiber is the set of distinct tables giving the record. Write \(M_q(m,n)\) for the largest fiber size. All positions are named. The labels themselves are invisible.

## Theorem 1. Exact maximum for three labels

For every \(m,n\ge5\), the **unique** maximizing difference record for \(q=3\) is all zero. Set

\[
L_h=\begin{cases}(3^h-3)/4&h\text{ odd},\\ (3^h-9)/4&h\text{ even}.\end{cases}
\]
Then
\[
\boxed{M_3(m,n)=\frac{L_mL_n}{6}+
\begin{cases}
1 & m,n\text{ odd},\\
2^{h-1} & \text{exactly one side } h\text{ odd},\\
2^{m-1}+2^{n-1}-2 & m,n\text{ even}.
\end{cases}}
\]

The side threshold five for guaranteed uniqueness is sharp. At \(4\times4\) the three difference weights \((0,0),(0,4),(4,0)\) each give 68. The four-row tie can persist at arbitrarily large widths, as shown below.

### Exact count at zero

Work with \(E_{ij}=1-X_{ij}\). A shared label gives one complete rectangle of ones. These rectangles have disjoint row sets and disjoint column sets. They are uniquely recovered as the nontrivial connected components of the bipartite graph of ones. Isolated rows and isolated columns each require one further label if present. These extra labels must be distinct. Thus the exact minimum alphabet is the number of rectangles plus the number of sides with isolates.

At the zero difference record an active rectangle must have row size of parity \(m\bmod2\) and column size of parity \(n\bmod2\). Isolated rows are allowed only for even \(n\), and isolated columns only for even \(m\).

For a word of length \(h\) over three letters, the number with a prescribed parity vector of weight \(p\equiv h\bmod2\) is
\[
W(h,p)=(3^h+3-2p)/4.
\]
Average \((\sigma_1+\sigma_2+\sigma_3)^h\prod_{i\le p}\sigma_i\) over all eight sign choices. Terms with the wrong parity cancel. In particular \(L_h\) counts words whose letter counts all have parity \(h\), excluding constant words. When \(h\) is odd all three letters must occur. When \(h\) is even put
\(A_h=2^{h-1}-2\) and \(B_h=L_h-3A_h\).
These count onto assignments to two and three named nonempty even boxes, respectively.

* Both sides odd. There are either one or three rectangles. They contribute \(1\) and \(L_mL_n/6\). The divisor removes the simultaneous ordering of three rectangles.
* Even \(m\), odd \(n\). Every row is active. With one rectangle there are \(2^{n-1}\) odd column subsets. With two rectangles the column partition has two odd blocks and a compulsory odd isolate block. This contributes \(A_mL_n/2\). Three rectangles contribute \(B_mL_n/6\). Add and transpose as needed.
* Both sides even. Zero, one, two and three rectangles contribute, respectively,
\[
1,\quad(A_m+1)(A_n+1),\quad
\frac{A_mA_n+B_mA_n+A_mB_n}{2},\quad\frac{B_mB_n}{6}.
\]
With two rectangles, at most one side can have isolates. Substituting \(B_h=L_h-3A_h\) gives the formula.

### Strict bound for every competitor

Let \(r,s\) be the counts of ones in the prescribed difference record on the row and column sides. Keep the positions fixed. For any label \(z\), every row with that label has difference parity \(n-\#\{\text{columns labeled }z\}\) modulo two. The three column multiplicities either all have parity \(n\), or exactly one does. In the second case call that label exceptional. The dual statement holds for rows.

If \(r>0\) the column multiplicities have a unique exceptional label. The \(m-r\) zero rows must use it. Each of the \(r\) one rows chooses between the other two labels. Once the row multiplicity parities are prescribed, at most \(2^{r-1}\) choices remain. The analogous argument holds when \(s>0\).

Every table in a competing fiber uses at least two labels in each realization **across the two sides together**, since a one-label realization gives \(X=0\). Thus permuting labels gives six distinct assignments per table at minimum.

* For \(r,s>0\) the number of assignments is at most \(9\cdot2^{m-1}2^{n-1}\). There are three choices on each side for the exceptional label. This bound is strictly below \(L_m L_n\).
* For \(r>0,s=0\), first choose the exceptional column label in three ways. If row multiplicity parities are constant, the columns have at most \((3^n+3)/4\) assignments. Otherwise their three possible exceptional row labels each force the entire column word. Thus the assignment count is at most \(3\cdot 2^{m-1}((3^n+3)/4+3)\), again strictly below \(L_mL_n\). Transposition handles the remaining case.

Indeed for \(h\ge5\) we have \(3\cdot2^{h-1}/L_h\le192/234\) and \(((3^h+3)/4+3)/L_h\le258/234\), by replacing \(L_h\) below by \((3^h-9)/4\). Both upper bounds so obtained decrease with \(h\), and the product of the two displayed constants is below one. Divide the competitor counts by six. This proves uniqueness.

### Persistent tie at height four

For \(m=4\), fixing all column difference parities to zero means each column's matching rows are empty, a pair or the full set. With at most three labels, distinct nonempty pairs must be complementary. For any of the three splits into two pairs, use an alphabet consisting of those two match sets and the empty set. The all-empty word is common to all three splits. Separately there are words over the full and empty sets, sharing only the all-empty word with the preceding families. These enumerate all possibilities.

For constant row **equality** parity \(b\), the first families contribute \(3W(n,2b+(n\bmod 2))-2[ b=0]\), and the full/empty family adds \(2^{n-1}-[ b=0]\). The difference between the sums at \(b=0\) and \(b=1\) vanishes. Both are largest for all \(n\ge5\). To see this, if the column difference record is zero and row equality bits are nonconstant, only one split can work and the full/empty family is impossible, giving at most \((3^n+3)/4\). If there is an odd column difference bit, apply the two competitor bounds with \(m=4\) and the forced nonzero column side of size \(n\). The larger of the resulting table bounds is \(3\cdot2^{n-1}\cdot24/6=12\cdot2^{n-1}\), using \((3^4+3)/4+3=24\). The common count is \(3(3^n-1-2(n\bmod2))/4+2^{n-1}\). At \(n=5\) this gives 196 against 192. More generally \(3(3^n-3)/4>11\cdot 2^{n-1}\) at five and the left side grows by a factor greater than three per additional column. This proves persistence.

## Theorem 2. The maximizing record for every fixed alphabet

For \(q\ge3\), put \(l=\min(m,n)\). If \(l\ge12q\log(2q)\), the maximizing **difference** record is unique. Every bit has the same value

\[
\boxed{\tau=[q\text{ even}]\,[m\equiv n\pmod 2].}
\]

The threshold is sufficient. Theorem 1 gives the sharp side threshold at \(q=3\). Write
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
As in Theorem 1 the two constant sign choices give the main term. Group the other sign vectors by the size \(j\) of the smaller sign class and use \((1-2j/k)^h\le e^{-2jh/k}\). The relative error is bounded by \((1+e^{-2h/k})^k-1\le e^{q\gamma^2}-1\le\epsilon\). Inconsistent prescriptions give zero.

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

Returning to difference coordinates flips the row bits when \(n\) is odd and the column bits when \(m\) is odd. This gives exactly \(\tau\) in each case. The leading coefficient in (1) at the winner is \(1,q\) or \(q(q-1)\) according as \(2q-D-H=0,1,2\). This proves Theorem 2.

## Theorem 3. How many times can the maximizer change?

Fix an \(N\times N\) grid. Let \(\mathcal A_q(N)\) be the **set** of maximizing difference records at \(q\) available labels. Count a change whenever \(\mathcal A_q(N)\ne\mathcal A_{q+1}(N)\), for \(q\ge3\). Let \(J_N\) count all changes and \(Q_N\) be the largest \(q\) at which a change occurs, or zero if there is none. Then
\[
\boxed{J_N=\Theta(N/\log N),\qquad Q_N=\Theta(N/\log N).}
\]

More explicitly, every integer \(q\) from 3 through \(\lfloor N/(12\log(2N))\rfloor\) has a unique maximizer, alternating between the all-zero and all-one records. For sufficiently large \(N\), all \(q\ge(2+\eta)N/\log N\), for any fixed \(\eta>0\), share a single maximizing record. Thus
\[
(1/12-o(1))N/\log N\le J_N\le Q_N\le (2+o(1))N/\log N .
\]

**Proof.** The lower range satisfies Theorem 2 since \(12q\log(2q)\le N\). On a square every increment in this range reverses every bit. For the upper range use the [square theorem and its label cutoff](maxima.md). There \(r\sinh r\cosh r=N\) and \(\sinh^2 r\sim2N/\log N\). Above any fixed factor greater than one times that count, the all-odd equality record wins uniquely and uniformly in the alphabet. Its difference version depends only on \(N\). This gives the two bounds, without assuming that any transitions in the intermediate range are monotone.

**A further quantitative consequence.** For fixed odd \(q\ge3\) and odd \(N\to\infty\), increasing the alphabet from \(q\) to \(q+1\) multiplies the maximum by a factor tending to \(q\). The formerly winning all-zero fiber grows by a factor tending to one. In fact the two normalizations satisfy \(T_{q+1}=T_q/(q+1)\). In the larger alphabet the new winner has distinct exceptional labels and leading coefficient \(q(q+1)\). The old record requires coincident exceptions, with coefficient \(q+1\). Apply (1) to each. These distinct effects occur even though the allowable tables are nested as the alphabet increases.

## Exact formula for every finite fiber

For clarity this formula uses **equality** weights \(r,s\) for the number of odd rows and columns. Let
\[
P(t,a,b,p)=t![z^t](\cosh z-1)^a(\sinh z)^b(e^z-1)^p .
\]
It counts allocations to \(a\) even, \(b\) odd and \(p\) unrestricted named boxes, all nonempty. For a specific prescribed record the count is
\[
\sum_{\substack{a,b,c,d\ge0,\ p,t\in\{0,1\}\\a+b+c+d+p+t\le q}}
\frac{P(m-r,a,c,p)P(r,b,d,0)P(n-s,a,b,t)P(s,c,d,0)}{a!b!c!d!}.
\]
Here \(a,b,c,d\) are counts of rectangles by row-size and column-size parities \(00,01,10,11\). The flags \(p,t\) indicate an isolated group of rows or columns. The four factors assign vertices on their respective sides. Pair boxes of like index and type, then divide by the simultaneous orderings. The characterization of the minimum alphabet at the start proves completeness and absence of double counting. No factor chooses the odd positions since they are prescribed.

[The exact evaluator](fibers.py) uses this formula with the switch to difference coordinates enabled by default. The variable \(q\) can always be capped at \(1+\min(m,n)\), since there is at most one row group per row and one further label for unmatched columns. Transpose for the other cap.
