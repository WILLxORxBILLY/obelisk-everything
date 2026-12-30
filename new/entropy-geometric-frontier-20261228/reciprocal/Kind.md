# Can equal growth of every kind supply the 294 names?

[Exact checks](kinds.py) · [Output](kinds.log) · [Actual incidence frame](../enact/Incidence.obl) · [Counter study](../enact/README.md)

## 1. A stronger obstruction than unequal first hits

**Grant even the limiting uniformity of kinds in the Claude growth model.** On the all-counter frame of this packet, no fixed, total deterministic reading of one kind, or of one ordered positive pair of kinds, can give the 294 names equal mass. Neither can it give the active share $4/147$. In fact **no positive rational point of the counted first shell** can come from such active and sign readings. Any bounded number of independent fair bits in the reading leaves this obstruction intact. For the shell statement the active share must be $U$, as it is for the forced-or-balanced packet. The zero endpoint is excluded.

The distinction matters because [step 146](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f73e9ef715bb0023d662c8ee5223e604c06986d/framework-20261223/CHAIN.md#L809-L824) and [HowReadily](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f73e9ef715bb0023d662c8ee5223e604c06986d/framework-20261223/checks/HowReadily.lean#L103-L152) address the odds of the next ready comparison. A stronger potential route is [step 140](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f73e9ef715bb0023d662c8ee5223e604c06986d/framework-20261223/CHAIN.md#L750-L764). Its [statement and proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f73e9ef715bb0023d662c8ee5223e604c06986d/framework-20261223/related/Balance.md#L1-L16) concern finite connected starts, with everything retained, each unused ordered positive pair of things equally likely at each act, the act creating a new thing of the sum kind. We grant its asymptotic conclusion conditionally. Its probabilistic argument is a source-reported written proof.

Here the start is exactly the symmetric bipartite comparison between all 36 counters and all 310 indexed packets. We also consider the 26 distinct packet profiles used by the native certificate. We retain all things in this test, including those incompatible as simultaneous hits in a history. This gives a separate test beyond the first-hit lottery. The completed histories of the packet and the growing things are different sample spaces. A total reading must actually bridge them.

## 2. Counting the kinds without enumerating their huge closure

**Claim.** On the [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) profile quotient the generated set has size
$$
K=2^{23}(2^{24}-1)=140737479966720 .
$$

Let $A$ be the binary $36\times26$ incidence matrix, reduced on identical packet columns. In a column dependence, the $R_i,S_i$ equations give a single common coefficient for all $z_i,b_i$. The $T_i$ equations force that same coefficient on all $c_j$. What remains is a combination of the five $E$-triples $012,345,015,234,678$ equal to the common coefficient times the all-ones vector on nine positions. These five columns have rank four, with sole dependence the sum of the first four. The all-ones vector is $012+345+678$ in indicator notation. The nullity is two, so $\operatorname{rank}A=24$. Restoring copies preserves rank.

The generator graph is connected. The $R,S$ incidences link all $z,b$ around the cycle. Each $E,T$ counter touches it and every remaining packet meets a counter on it. The comparison on coefficient vectors $(r,s)$ has off-diagonal blocks $A,A^\top$ and zero diagonal blocks. The quotient by its radical, the vectors silent against everything, has dimension 48, with two 24-dimensional halves in perfect duality. Write $\langle r,s\rangle=r^\top As$. The quadratic function
$$
q(r,s)=\operatorname{parity}(r)+\operatorname{parity}(s)+\langle r,s\rangle
$$
has this comparison as polar form. It descends to profiles since each column has weight three and the twelve early columns sum to the all-ones counter vector. In detail, for $r_0$ the all-ones counter vector and $s_0$ the early indicator, the parity terms are $\langle r,s_0\rangle$ and $\langle r_0,s\rangle$. Because $\langle r_0,s_0\rangle=0$ over the binary field, $q(r,s)=\langle r+r_0,s+s_0\rangle$.

Each initial generator has $q=1$. Two such vectors have sum of value one precisely when their pairing is positive. Thus all generated kinds have value one. The number with this value is $K$, since each nonzero first shifted coordinate has $2^{23}$ second coordinates giving pairing one. It remains essential to prove that all of them occur.

## 3. All value-one vectors are generated

Closure means closure under sums of positively paired elements. Each such sum is an [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). A sum of two generated kinds can be made as a thing when the two pair positively. If the comparison was already used, its result is already present.

Start with $z_0,E_0,R_0,S_8,b_0,b_8$ numbered $0$ through $5$. The positive edges are $01,02,03,24,35$. Their polar matrix has rank six. On the 64 binary vectors the value is the parity of the selected vertices plus the parity of their induced edges. Starting with the six vertices, adjoining all positive sums in parallel gives sizes $6,11,20,33,36$. These are all 36 value-one vectors. The [finite certificate](kinds.py) checks this directly against the native input.

Suppose all value-one vectors of a nondegenerate subspace $V$ of dimension at least six have been generated. Its available turns are transitive on the nonzero vectors of either fixed value of $q$. Indeed, if distinct $x,y$ have equal value and pair positively, the turn by $x+y$ takes $x$ to $y$. Otherwise choose $z$ with their same value pairing positively with both, and use two such turns. Such $z$ exists. The two independent linear constraints are consistent. Their common direction space has dimension $\dim V-2>\dim V/2$, so its polar form cannot vanish identically. A constant quadratic value on the affine solution space would force precisely that vanishing by second differences. This also proves that for any nonzero $x$ there is a nonzero $y\ne x$ of either prescribed value with $B(x,y)=0$. To see the exclusions explicitly, impose one more independent linear condition taking value one on $y$ and zero on $x$.

If $V$ is proper in the quotient, follow a path of initial generators from the seed to one outside $V$. The first outside has the form $x+u$, $0\ne x\in V$, $0\ne u\in V^\perp$, since it pairs positively with the preceding generator in $V$. By spanning, another generator $y+v$ has $B(u,v)=1$, with $y\in V$, $v\in V^\perp$. The plane of $u,v$ is nondegenerate.

* Turns in $V$ fix the perpendicular component. Over $u$ we therefore have every $x'+u$ with $x'\ne0$ and $q(x')=1+q(u)$. The same holds over $v$ if $y\ne0$.
* From two offsets with these full nonzero lifts we obtain one mixed lift over their sum. Choose distinct nonzero components of the required values in $V$ pairing to zero, as just proved. The total pairing is one. Transitivity supplies all nonzero lifts over the sum.
* If $y=0$, first add $v$ to $x+u$ to obtain a mixed lift over $u+v$. Use the preceding argument on $u$ and $u+v$ to obtain the missing mixed lifts over $v$.
* If a nonzero pure offset $h$ has $q(h)=1$, the other two offsets have the same quadratic value, since they pair to one and sum to $h$. Choose the same nonzero admissible component in $V$ for their two lifts. They pair to one and their sum is $h$.

This fills all value-one vectors of $V\oplus\langle u,v\rangle$. Iteration proves the claim in dimension 48.

Even retaining formal binary sums before the silent quotient adds only a power of two to the count. Run the same induction until the residual perpendicular space is radical. At an intermediate stage choose the first generator outside $V+\operatorname{rad}B$ on a path, which ensures both a nonzero $V$ component and a nonradical perpendicular component. At the end, every initial generator projects to a value-one vector of $V$ with a radical offset. The offsets span the radical. Transitivity fills every value-one vector for each such offset. Two available offsets can be added by using two components in $V$ with positive pairing, and transitivity fills the sum offset. Hence each radical fibre occurs in full. This extension concerns formal binary vectors only, with no assertion of uniformity over derivation trees.

## 4. Ready pairs and the counted shell

For a fixed value-one vector $x$, exactly $2^{46}$ value-one vectors are silent to it. On its $2^{47}$-point silent hyperplane, addition by $x$ switches the quadratic value. Thus every generated kind has
$$
D_+=K-2^{46}=2^{23}(2^{23}-1)
$$
positive partners. Here $D_+$ is a count, separate from the compression defect operator.

Grant the limiting fractions $N_x/N\to1/K$ of retained things. For a positive ordered pair of kinds $(x,y)$ there are $N_xN_y$ ordered pairs of things before excluding already-used pairs. The total number excluded over the entire frame is at most $N$, since each earlier act created one thing. Therefore dividing by $N^2$ and normalizing shows that the conditional next-act law on positive ordered pairs of kinds tends to the uniform law on $KD_+$ pairs. This is a one-step statement at large act count, with no passage to an external time or independence of later acts.

The two available denominators are consequently $K$ and $KD_+$. Both have just one factor of seven. Uniform mass on 294 names would require two, as would $4/147$. This rules out any fixed reading into names, including a reading that could inspect both interacting kinds. On a space of $n$ equiprobable inputs the worst name mass is at most $\lfloor n/294\rfloor/n$, sharp for unrestricted partitions by giving classes sizes differing by at most one. It is a bound on service even granting perfect matched intervention. For $n=K$ the exact deficit relative to $1/294$ is $1/328387453255680$. For $n=KD_+$ the deficit is $1/69324629803769770442741514240$.

For the full shell, the odd factors are
$$
2^{24}-1=3^2\cdot5\cdot7\cdot13\cdot17\cdot241,
\qquad 2^{23}-1=47\cdot178481 .
$$
Every odd prime except three appears at most once in the product. Assume $t=d^2+U\le1$, $64U=3t^2$ and $t>0$ with rational $d,t$. Write $8d/t=a/b$ in lowest terms with $b>0$. Substitution gives $t=64b^2/(a^2+3b^2)$ and
$$
U=192b^4/(a^2+3b^2)^2.
$$
Let $E$ be the odd part of $a^2+3b^2$. It is coprime to $b$. The removed factor is either $1$ or $4$ by parity and odd squares modulo eight. Also three divides $E$ at most once, since $3\mid a$ implies $3\nmid b$. Thus the reduced denominator of $U$ is $E^2/\gcd(E,3)$. If this divided either available denominator, even multiplied by any power of two, we would have $E\in\{1,3\}$. Then the denominator is at most three, impossible for $0<U\le3/64$. This uses the actual [rational rim relation](../crossing/README.md#which-rational-rim-directions-actually-realize-a-finite-law).

## 5. Scope of the inference

The obstruction is for the law on one kind or one positive pair of kinds with a fixed total reading, also allowing independent bounded fair-bit decorations. Variable-length use of at most $k$ independent fair bits can be padded to $k$. Reading a history-dependent index, dropping outcomes, retaining further independent samples or inspecting occurrence identities changes this experiment. In particular $294\cdot512$ divides $K^2$. The divisibility argument alone cannot exclude two independent kinds, and that arithmetic supplies neither a decoder nor an obligation to obtain them. No selector is added here.

The growth result is used as a conditional limiting hypothesis. Rank, closure, partner counts and denominator exclusions are mathematical arguments with direct finite certificates. Rebuild twice from this directory with the two commands below. The code compares the native matrix to independently generated counter columns, checks ranks, finite witnesses for the seed and one-plane extensions, small dot-product counts and the integer factorizations. It does not enumerate the full 48-dimensional space.

~~~bash
python3 -I kinds.py | diff -u kinds.log -
python3 -I kinds.py | diff -u kinds.log -
~~~
