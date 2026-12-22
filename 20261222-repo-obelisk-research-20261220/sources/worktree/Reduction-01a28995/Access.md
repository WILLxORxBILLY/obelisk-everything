# When the GHZ settings are forced by a reading problem

The previous volume left a gap between a signed multiplication table and a physical comparison that can read its sign. Here is a concrete bridge. It also shows precisely why a sign can vanish during a perfectly reversible operation.

**Result.** In the experiment below, three local input settings chosen adaptively identify any of 56 oriented turns. Four are necessary and sufficient if fixed beforehand. If a fixed menu uses X or Z at every site of every input, the only optimal fixed menus are the two parity halves of the cube. These are the two GHZ families. The sign contradiction follows from the minimum readout problem in this model.

This is a deduction in a specified real matrix experiment. It assumes the tensor product, a shared calibration of the letters, a repeatable transformation and access to exact expectation values. A setting counts a probe preparation with its full allowed output record. It does not count individual samples or simultaneous measurement of incompatible observables.

## 1 · Establish the costs of the extra structure

Use real matrices $X=\begin{pmatrix}0&1\\1&0\end{pmatrix}$, $Z=\mathrm{diag}(1,-1)$ and $J=XZ$. Label $W_a=X^uZ^v$ by two n-bit masks $a=(u,v)$, using tensor products across cells. In the integer examples $a=u+2^n v$, with the first site represented by the low bit. Moving the Z factors past X gives, with dot products taken modulo two,

$$
W_aW_b=(-1)^{v_a\cdot u_b}W_{a+b},\quad
W_a^t=(-1)^{q(a)}W_a,\quad W_a^2=(-1)^{q(a)}I,\quad
q(a)=u_a\cdot v_a.
$$

Every nonidentity local word has trace zero. Taking tensor products proves $\operatorname{tr}(W_a^t W_b)=2^n[a=b]$. Therefore the words give an orthogonal basis. A word is symmetric exactly when it has an even number of J factors. The excess of even over odd words is $(3-1)^n$, and their sum is $4^n$. It follows that

$$
\dim\operatorname{Sym}(2^n)=\frac{4^n+2^n}{2},\qquad
\dim\mathfrak{so}(2^n)=\frac{4^n-2^n}{2}.
$$

For one, two, three and four cells the dimensions are $(3,1),(10,6),(36,28),(136,120)$. Thus the 35 nonidentity real symmetric directions and 28 skew parents at three cells are the very same matrices. The 136/120 counts at four cells coincide with the other rank-eight model by the same quadratic count when its hyperbolic form is identified. A count alone cannot identify its specific fourth operation or a physical implementation.

Real one-cell symmetric readings span I, X and Z. Their products span $3^n$ directions. At two cells the entire deficit is JJ. At three it is the nine permutations of JJI, JJX and JJZ. For any missing symmetric word Q the states $(I\pm Q)/2^n$ are positive, have trace one and agree on every local product test. Their expectation of Q is opposite. This is the exact collision behind the local restriction in the experiment. Compare the frozen results [C21](Obelisk.html#V21), [C22](Obelisk.html#V22) and [C106](Obelisk.html#V106).

## 2 · A choice of implementation can expose or erase the sign

Let $q(a)=1$ and $A=sW_a$, $s=\pm1$. Regard this as an oriented parent in the signed model. Direct conjugation by A is orthogonal and perfectly reversible, yet A and −A induce identical conjugations. No sequence of those channels on an unknown sign can tell them apart.

Allow instead the coherent turn

$$
U_s=(I+sW_a)/\sqrt2.
$$

Because $W_a^t=-W_a$ and $W_a^2=-I$, we have $U_s^t U_s=I$, $U_s^2=sW_a$ and $U_{-s}=U_s^{-1}$. The experiment supplies this turn directly. A device providing only conjugation by the parent does not supply its oriented square root.

Prepare $\rho_p=(I+W_p)/2^n$ for a nonidentity J-free word p. This is the uniform mixture of local product eigenstates with the required parity. Put $B(a,p)=v_a\cdot u_p+v_p\cdot u_a$. Expand the four terms of the conjugation and cancel to get

$$
U_s W_p U_s^t =
\begin{cases}W_p & B(a,p)=0,\\
s(-1)^{v_a\cdot u_p}W_{a+p} & B(a,p)=1 .
\end{cases}
$$

Erasing signs gives exactly $p\mapsto p+B(a,p)a$, the transvection of Distinction and Participation. Squaring the turn leaves a visible sign when B is one but removes the unknown s. Passing from the signed action to its repeated application can destroy precisely the information one wanted to transmit.

The J-free output comparisons have three possible records.

* The input direction survives unchanged. This certifies silence.
* All nonidentity local product readings vanish. The output went into a hidden direction.
* A new signed direction b appears. Then $a=p+b$ and the observed sign times $(-1)^{v_a\cdot u_p}$ recovers s.

Thus a fixed input menu reads all signed parents exactly when every skew a has some chosen p for which a+p is J-free. The active condition then follows from polarization, since both p and a+p have square sign zero. If a parent has no such p, its two signs collide in the entire transcript. This is an if-and-only-if proof for the whole menu.

## 3 · The all-cell minimum forces the parity families in every dimension

Require every input letter to be either X or Z on every site. Identify input settings with binary strings of length n. On a site where a is X or Z, p must match a to avoid the missing local J. An I or J site imposes no condition on p.

Consider the skew parents with one J and no I. Each specifies every bit of p except the site of that J. Its acceptable settings form exactly one edge of the n-cube. Every edge arises. Conversely every skew parent has at least one J. Its acceptable settings contain such an edge. Consequently the menus are exactly the vertex covers of the n-cube.

A perfect matching forces at least $2^{n-1}$ settings. Either parity class achieves it. At equality, n times the number of selected vertices equals the number of edges. Hence every edge has exactly one selected endpoint. Connectivity propagates the initial decision everywhere. The two parity classes are the only minimizers.

For three sites these are

    ZZZ   ZXX   XZX   XXZ
    XXX   XZZ   ZXZ   ZZX

The four members of either family commute pairwise because they differ in two places. Each local letter appears twice. Scalar local assignments give +1. Multiplying the first row as operators gives ZZXX on site one, ZXZX on site two, ZXXZ on site three. Only site two contributes −I. Interchanging X and Z yields the other row. These are the GHZ equations of H01. To turn the operator identity into a particular game also requires preparation and outcome conventions.

For n greater than three, fixing n−3 input letters leaves one of the same four-setting faces. The fixed factors occur four times. Each face retains the negative product, although multiplying an even number of faces need not retain the sign.

## 4 · Remove the all-cell condition

Allow the identity at input sites. For three cells the exact finite search now gives 218 minimum four-setting menus among 26 possible inputs. All 26 singles, 325 pairs and 2,600 triples fail. Of the 218 covers, 176 span dimension four, 42 span dimension three, ten XOR to zero, and only two have both zero XOR and negative product. The latter two are precisely the GHZ rows. The positive-product menu XII, IXI, IIX, XXX is a matched counterexample to a compulsory negative product under unrestricted local input support.

There is a useful analytic reason no three work. To have no perpetually silent parent, the orthogonal complement of the span of the probes must consist only of vectors with q zero. It is totally isotropic by polarization and has dimension at most three. Thus three probes would have to span their own orthogonal complement and all three would commute. The [analytic proof](Jplus.md) eliminates the remaining case by restricting each pair of probes to a single site. [Enumeration](experiment.py) uses all triples directly.

If arbitrary symmetric output questions are allowed, XII, IXI and IIX always suffice. Every skew parent has a J, and hence anticommutes with at least one of these. The same dimension argument proves optimality. Even for an adaptive strategy, on the all-silent branch of two queries there is a skew parent in the orthogonal complement, and its two signs cannot be distinguished. This proves a lower bound of three for both output interfaces.

Keep local output readings and allow adaptation. First use XII and IXI. If a changed visible word appears, decode immediately. If both readings disappear, use ZZX. Otherwise use IIX. Any parent with just one J becomes visible on probing that site with X. Only JJJ defeats all three single-site probes. In the double-disappearance branch the first two letters must each be J or Z. A mixed pair would have a single J with the third letter different from J, and probing that J would have exposed the sign. Equal letters force a third-site J by odd parity. The two skew words in this double-disappearance branch are ZZJ and J J J. Both give a visible answer to ZZX. In all other undecided branches IIX works. The branch enumeration and all 56 transcripts are checked in [the decision calculation](adapt.py) and [native cases](receipts/signed-access.json).

## 5 · The geometry behind the change of prices

The active response tells us both the unsupplied address and its sign. The nine hidden directions are what separate a list of three fixed input probes from a tree of depth three. The two positive-square subspaces in J02 supply an alternate choice of X and Z. Relabeling the abstract split preserves the multiplication law up to chosen lifts but need not preserve the laboratory tensor factors. Hence one cannot equate all 28 dual frames with the two distinguished laboratory menus. To use a different frame as a physically local experiment one must transport the apparatus or supply the corresponding interactions.

Finally, any claim that four probes are physically universal would overreach. The input restriction matters. An arbitrary positive state can contain an unequal linear combination of many probe directions. A single ensemble measurement of such a state can encode multiple questions at once. Conversely noisy samples may require many repetitions. The thresholds proved here count exactly the specified query interface.
