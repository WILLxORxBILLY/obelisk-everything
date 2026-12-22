# Charge from comparison

[Four-page reference](../../output/pdf/Charge-from-comparison.pdf) · [Proof log](check.txt) · [Lean theorem](Realization.lean#L44) · [Executable model](verify.py) · [SQL](fusion.sql)

**Theorem.** Let every unordered pair of distinct ports be available, and suppose two such pairs are disjoint. Fix one of those pairs as a reference. Each comparison to it is identical, overlapping or disjoint. Record which of those labels change when comparing two observations. There is exactly one binary operation on such records that returns the endpoint change of every composable chain. It is symmetric difference. Its intersection pairing reproduces Obelisk v6 otherness.

The input is combinatorial. The assumption that all distinct ports may form a pair matters. Treating changes as undirected and retaining only endpoint differences are explicit choices. The theorem determines the law once those choices are made. It does not require there to be exactly four ports.

## 1. Combinatorics and symmetry

Let $P$ be a set of ports and $E$ its two-element subsets. Write $ab$ for the unordered pair with endpoints $a,b$. Define the profile of a pair of distinctions by

$$
\rho(A,B)=
\begin{cases}
I & A=B,\\
O & A\ne B,\quad A\cap B\ne\varnothing,\\
D & A\cap B=\varnothing.
\end{cases}
$$

Two comparisons have the same profile exactly when some permutation of $P$ carries both distinctions in one comparison to their counterparts in the other. Match the endpoints according to their coincidences and extend that finite matching to a permutation. [Profiles.lean](Profiles.lean#L110) proves this for arbitrary port types with decidable equality, including infinite ones.

For $R=ab$ disjoint from $cd$, the observations $ab,ac,cd$ have profiles $I,O,D$ relative to $R$. Keep this same reference throughout the example.

**Why the first comparisons do not compose.** The chains $ab,bc,ab$ and $ab,bc,cd$ both show $O,O$. Their outside profiles are $I$ and $D$. Taking $ac$ last yields $O$ as well. [Lean counterexample](Realization.lean#L9).

## 2. Logic

Put $C=\{I,O,D\}$. For $t\in C$, the test $p_t(r)$ means $r=t$. Define a change by the truth values that flip.

$$
t\in\Delta(r,s)\ \Longleftrightarrow\ p_t(r)\mathbin{\mathrm{XOR}}p_t(s).
$$

Equivalently $\Delta(r,s)=\{r\}\mathbin{\triangle}\{s\}$. The possible changes form $Q=\{\varnothing,\{I,O\},\{O,D\},\{D,I\}\}$. A repeat contributes nothing. Reversal preserves the record. In a chain the two copies of each middle test cancel. [Test identity](Changes.lean#L43).

## 3. Category theory and the uniqueness proof

Take the pair groupoid on $C$, with one arrow $r\to s$ for each ordered pair. Give that arrow the value $\Delta(r,s)$. To preserve composition we require

$$
\exists!\,m:Q\times Q\to Q\quad
\forall r,s,t\in C,\qquad m(\Delta(r,s),\Delta(s,t))=\Delta(r,t).
$$

**Existence.** Symmetric difference satisfies the equation by cancellation. With this group law, the assignment is a functor into the one-object groupoid of $Q$. Loops map to the identity.

**Uniqueness.** Any two nonempty changes share a label. Put that label in the middle and take the remaining labels as endpoints. An empty change is realized by repeating its neighbor. Two empty changes use a constant chain. Thus the equation constrains every product. [Chain coverage](Changes.lean#L82) and [uniqueness](Changes.lean#L87) are separate Lean proofs. [Realization.lean](Realization.lean#L25) transfers this statement to triples of actual observations with the same reference.

Three is sharp for coverage. Four distinct labels would permit two disjoint changes with no middle label. Their symmetric difference would also have four entries and could not be a single change. This limits the construction, without precluding other operations or larger carriers.

## 4. Algebra and coding theory

Read membership as a binary vector in order $I,O,D$. The image is precisely the even-parity code

$$
Q=\ker\big((i,o,d)\mapsto i+o+d\big)\subseteq\mathbb F_2^3.
$$

Every codeword is recovered from $(d,i)$ since $o=i+d$. Two bits suffice and a fixed-length binary code with one bit cannot distinguish four possibilities. The code is the Klein four-group under XOR. The following assignment of names matches the [v6 bridge](ChargeBridge.lean). All six permutations of the active charge names preserve the abstract addition and pairing.

| Change | I O D | v6 bits | Charge | v6 name |
|---|---|---|---|---|
| $\varnothing$ | 000 | 00 | $0$ | neither |
| $\{I,O\}$ | 110 | 01 | $X$ | isn't |
| $\{O,D\}$ | 011 | 10 | $Z$ | is |
| $\{D,I\}$ | 101 | 11 | $XZ$ | both |

In the running example $110\oplus011=101$, hence $X+Z=XZ$. Here $XZ$ denotes a charge label. Self-fusion is $u+u=0$.

For the second application of overlap, use the parity of the intersection. Only intersection sizes zero, one and two are possible. If $u=(a,b)$ and $v=(c,d)$ in v6 bits, expansion yields

$$
B(u,v)=|u\cap v|\bmod 2=bd+(a+b)(c+d)+ac=ad+bc.
$$

Thus $B=1$ exactly when the changes share one class, equivalently when both are active and distinct. This pairing is alternating, bilinear and nondegenerate. The two tests against $X$ and $Z$ already separate all charges. [Changes.lean](Changes.lean#L100) proves these facts. [ChargeBridge.lean](ChargeBridge.lean#L29) checks fusion, otherness and the activity test against the imported v6 functions `add`, `chiB` and `qCone`.

## 5. Relational algebra and executable checks

In [fusion.sql](fusion.sql) the change relation has a source, a destination and three change bits. Join two copies on the middle label. Join a third copy on the outside endpoints. Group the resulting records by the two inputs, output and pairing. The first two changes functionally determine the endpoint change.

[verify.py](verify.py) constructs the table from sets and chains independently of the SQL joins, then checks both against XOR. Of the 16 ordered products, six occur once, nine occur twice and one occurs three times. These are all 27 chains. For the example the query returns `110 | 011 | 101 | 1 | 1`. The final entries give the otherness bit and the number of chains.

## 6. Quantum information

A convenient representative of each charge is

$$
L(0)=\mathbf 1,\qquad L(X)=i\sigma_x,\qquad
L(Z)=i\sigma_z,\qquad L(XZ)=i\sigma_y .
$$

For this choice the sign of the product is determined by $f((a,b),(c,d))=ac+bd+ad$ if the bits are in v6 order $(D,I)$. Indeed [Pauli.lean](Pauli.lean#L36) checks the entries of the matrices over Gaussian integers and the cocycle identity. In the example, $(i\sigma_x)(i\sigma_z)=i\sigma_y$ while reversing the factors gives $-i\sigma_y$.

$$
L(u)L(v)=(-1)^{f(u,v)}L(u+v)
        =(-1)^{B(u,v)}L(v)L(u).
$$

So otherness detects anticommutation. Passing to matrices modulo sign recovers the four-element algebra. For the standard binary Pauli commutation convention see [Gottesman, *Stabilizer Codes and Quantum Error Correction*, chapter 3, Eq. (3.23)](https://arxiv.org/pdf/quant-ph/9705052#page=32).

For this lift $L(u)^2=(-1)^{q(u)}\mathbf 1$, where $q(u)=[u\ne0]$. It obeys

$$
q(u+v)=q(u)\oplus q(v)\oplus B(u,v).
$$

There are four refinements. Once $q(X)$ and $q(Z)$ are chosen, the equation fixes $q(0)=0$ and $q(XZ)=q(X)\oplus q(Z)\oplus 1$. If all active values must agree, this common value must be one. [Lean checks the uniqueness implication](Changes.lean#L134) and [a second refinement without the symmetry](ChargeBridge.lean#L41). The extra symmetry permutes the active changes. Renaming the original ports leaves each profile fixed and cannot supply that symmetry by itself.

This is a representation of the charge algebra. A physical qubit, state space, time evolution, probabilities and a rule for composing distinct systems need additional input.

## Replay

Run the finite checks from this directory with Python 3.8 or later and the standard SQLite module. The SQL query also runs on its own. No third-party Python packages are required for those checks.

    python3 verify.py
    sqlite3 -header -column :memory: < fusion.sql

For the Lean replay use a built Obelisk v6 checkout. The [verification log](check.txt) records commit `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` and Lean 4.36.0. The script creates a temporary directory, builds the five included modules against that checkout with warnings as errors, prints theorem dependencies and runs the finite checks. The prebuilt v6 modules and Mathlib are external dependencies. No source checkout is required to read the reference or run the Python and SQL checks.

    bash check.sh /path/to/obelisk-v6
    shasum -a 256 -c SHA256SUMS

The PDF source is [render.py](render.py). With ReportLab and DejaVu installed, run `python3 render.py ../../output/pdf/Charge-from-comparison.pdf`. Set `DEJAVU_DIR` to the directory containing the font files if needed.
