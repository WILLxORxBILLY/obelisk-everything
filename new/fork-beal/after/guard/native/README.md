# 10 · One accepted guard and a full cover

[Native guards](Route.obl) · [Formation on the face](Face.obl) · [All seeds, CNF models and counts](fixtures.json) · [Boolean proofs](Guards.lean) · [All dimensions](Orthogonal.lean) · [Native replay](verify.log) · [Orthogonality replay](Orthogonal.lean.log)

## 1. Finite controls

Take the five seed bits $x_1,x_2,y_1,y_2,z$ in that order. Form $p=x_1y_1$, $q=x_2y_2$, and enable exactly on $E=p\oplus q\oplus z=1$. The circuit's payload is the constant one. In the native model the read **answer** recomputes $E$ in a different order. It agrees with the payload on every enabled seed. Disabled seeds yield no answer. Every projection to $(x,y)$ has a unique enabling $z$, giving 16 successes on 32 seeds.

The case matrix has rows $x$ and columns $(y,z)$ in ascending binary order.

| $x$ | 000 | 001 | 010 | 011 | 100 | 101 | 110 | 111 |
|---|---|---|---|---|---|---|---|---|
| 00 | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 1 |
| 01 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 0 |
| 10 | 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 11 | 0 | 1 | 1 | 0 | 1 | 0 | 0 | 1 |

The read **live** tests $x=00$ and $z=1$. This sound rectangle contains four seeds and leaves both $y$ bits free. Requiring $y=00$ as well gives **chosen**, the singleton 00001 with complete model 100001010001111000110011. The weaker test $x=00$ alone admits failed seeds. The intersection of **live** with failure is empty. Its Force result is Infeasible. The other three row guards test $z\oplus y_2$, $z\oplus y_1$ and $z\oplus y_1\oplus y_2$ on their respective rows. The four mutually exclusive guards XOR to exactly $E$. Neither a lone passing seed nor the four-seed rectangle accounts for the other twelve enabled seeds. A test requiring the original unrestricted tape to land on **live** succeeds with probability $1/8$ and **chosen** with $1/32$. Evaluating the specific candidate directly needs no sampler. These different contracts neither license a reply on an illegal exclusion question nor imply a missing witness from failure of one branch.

The [explicit encoder](../../replace/examples.py) under the [binary source convention](../../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) uses two ANDs and two XOR macros. Totals are eight ANDs, eight NOTs, 168 source bits and 24 tagged variables. The three unit clauses, 34 binaries and eight ternaries occupy 742 bits. The serialization stores prefix first followed by five seed coordinates, two constants and sixteen gates. The replay reparses the source and CNF, evaluates each seed, tries both prefixes and independently traverses all assignment branches, pruning only at a falsified completed clause. Exactly the sixteen emitted full assignments satisfy the CNF.

In the [shared bank](../../../Algorithm.lean) with one and free XOR, two products suffice for $E$. Necessity is tested on the entire $z=0$ face. A purported cheaper bank would restrict to a cheaper bank there by substituting zero. The seven build checks are on that face. We use the two separate face and whole-cube models to keep the native build search small. The [pinned definitions](../../../native/modules.txt) count paid changes for formation, allow arbitrary mathematical decoding in coverage, and distinguish empty, forced and free answers by the attained fibre in Force. A one-product refutation for $E$ imposes no cost for reading an already stored one-bit answer or selecting a fixed seed.

## 2. Sharp area bound in every dimension

For $m$ pairs, take the raw bipartition $x\mid(y,z)$ with $x,y\in\{0,1\}^m$. Define $W_{xy}=(-1)^{x\cdot y}$ and $N=2^m$. **Any sound raw rectangle** $A\times B$ inside $x\cdot y\oplus z=1$ has area at most $N$. The row rectangles attain the bound. More generally $r$ such rectangles retain at most $\min(rN,N^2)$ enabled seeds, with exact attainment by taking $\min(r,N)$ different rows. To retain just one seed, one rectangle suffices regardless of $m$.

[Orthogonal.lean](Orthogonal.lean) proves the bound for every finite index type and gives a more general integer-matrix statement. The randomized language is unnecessary. To see it, Walsh rows have pairwise inner product zero and squared norm $N$ by factoring the sum over bits. For $s_y=\sum_{x\in A}W_{xy}$, the energy is $\sum_y s_y^2=N|A|$. On a sound rectangle with $A$ nonempty the projection of $B$ onto $y$ is injective, since $z$ must work for each fixed $x$. At all those $|B|$ points the magnitude is $|A|$. The energy inequality gives $|A|^2|B|\le N|A|$. The same argument works with arbitrary signs depending separately on the row and column, since multiplying rows or columns by signs preserves orthogonality. The checked result **area** takes an arbitrary integer matrix with orthogonal rows of squared norm equal to its column count. **innerProduct** applies it to the negative Walsh matrix so the target sign is $(-1)^z$.

**Written error extension.** If a rectangle need not be sound, let $D$ be the number of live seeds in it minus the number of failed ones. Then $D=\sum_y s_y([ (y,1)\in B]-[(y,0)\in B])$. The squared norm of the bracket vector is at most $|B|$. Thus $D^2\le N|A||B|$ by Cauchy–Schwarz. A rectangle with failure fraction at most $\epsilon<1/2$ has area at most $N/(1-2\epsilon)^2$. This analytical tolerance never turns an unchecked seed into a proof.

For the five-bit fixture, enumeration covers $(2^4-1)(2^8-1)=3825$ nonempty rectangle shapes. Of the sound ones, 16 have area one, 36 have area two, 20 have area three and 11 have area four. No larger shape is sound. The general proof controls only this raw product representation at this cut. In the interleaved order $x_1,y_1,\ldots,x_m,y_m,z$, the circuit needs only the running parity and a pending input. Constructing any single satisfying seed is even simpler. The area lower bound for full coverage cannot imply a general lower bound for witness selection.

## 3. Reproducible checks

Run here under Python 3.12, Lean 4.36.0, Mathlib at fc4f59e577feb1a4956671bc04ac18aaaf8cd842, the [pinned native binary and kernel](../../../native/README.md#reproduction-and-limits), and [StandardReplay](../../../standard/README.md#unedited-native-certificates) on the outer Lean path.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
lean -j2 -DwarningAsError=true Orthogonal.lean | diff -u Orthogonal.lean.log -
```

The [driver](verify.py) follows [Report 09](../../factor/native/verify.py) and the [shared replay](../../../native/replay.py). Both source runs return 0. Every individual judgment reversal returns 2 exactly at the changed position. [Route](Route.json) has 29 Force judgments and nine coverage checks. [Face](Face.json) has seven build judgments. For each source, isolated certification returns 2 due to the missing unused StandardComplexity import. The isolated dictionary checks the export omitting only that line. With StandardReplay the unedited exports certify at exit 0 with the same dependency reports. See [Route log](Route.lean.log), [Face log](Face.lean.log) and [six handwritten Boolean checks](Guards.lean.log). The [four general dependency reports](Orthogonal.lean.log) come from the second command. All dependencies are standard Lean axioms or empty.
