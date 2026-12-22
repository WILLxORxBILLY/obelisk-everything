# Exact recovery with a finite backup

[Lean source](Backup.lean) · [Clean replay](check.log)

The main example uses ten directions, indexed modulo ten. The recorded wires at index $u$ are $u,u+5,-u,-u+5$. The forward step is $x\mapsto 7x$ modulo ten. One label selects one fixed program. A single label therefore costs zero bits. Each gate reads three existing wires and adds one new wire. Programs can also read arbitrary fixed constants and return any available wire. The goal is to output $x$ exactly.

## What Lean proves

* [Ten.bits](Backup.lean#L496) quantifies over **all** numbers of forward rounds $n$, gate budgets $L$ and backup sizes $b$. The minimum fixed backup is four bits when $n$ is odd and $L=0$, and zero bits otherwise. The one required gate identity is $S(u,u+5,-u)=3u$ modulo ten. No assumption about other triples enters the result.
* [Ten.zero_exact](Backup.lean#L328) proves the nine-label minimum for one round and zero gates independently of the gate identity. Either a program is constant or it projects a wire. The only starts recovered by any projection are 0 and 5. Omitting 5 leaves nine representatives on which no program can win twice. One projection covers both 0 and 5 and eight constants handle the others.
* [Ten.all_rounds](Backup.lean#L439) extends this count. Multiplication by 7 has period four. After two steps a projection recovers $x$. After three, swapping the wire pairs gives the one-round record. In an odd round one gate using the appropriate partner pair also recovers the original. Unrestricted inversion is possible in every round because $3\cdot7=1$ modulo ten.
* [bits_iff](Backup.lean#L197) reduces fixed-length backup feasibility to covering the starts by program success sets. [budget_mono](Backup.lean#L204) proves that the minimum label count cannot rise when the allowed number of gates increases. [unrestricted_iff](Backup.lean#L89) proves the exact fiber criterion when arbitrary lookup is allowed.
* [fifty_three](Backup.lean#L245) retains the earlier 53-bit bound for $2^{64}$ starts, **conditional on the per-program success bound**. [cap_of_split](Backup.lean#L480) reduces that assumption to at most 1,960 ordinary starts and 1,198 exceptional records per program for one round and ten gates. It charges at most one correct start to each exceptional record. The numerical recurrence and telescoping identity are checked in Lean.

## Interpolation and the stronger bounds

[bank_of_interpolation](Backup.lean#L537) assumes an injective record on a finite set of $N$ starts. If every subset of at most $m$ starts can be handled by a single allowed program and $m>0$, a bank of $k$ programs suffices whenever $N \le km$. The proof ranks the inputs and partitions by the quotient on division by $m$. Distinct remainders in each block bound its size by $m$. [ceil_bank](Backup.lean#L574) chooses $k=\lceil N/m\rceil$. [minimum_of_interpolation](Backup.lean#L636) specializes to $m=L$ in the straight-line syntax. [matching_cap](Backup.lean#L579) gives the exact label threshold if no program can win on more than $m$ starts.

For $2^{64}$ distinct starts the following counts are hypotheses of the Lean arithmetic results. Each row applies to its own specified input and decoder class.

| Decoder result | Assumed maximum successes per program | Proved lower bound on backup bits |
|---|---:|---:|
| [Uniform, ten gates](Backup.lean#L604) | 2,040 | 54 |
| [Uniform, ten gates, weaker cap](Backup.lean#L662) | 4,076 | 53 |
| [One live wire, ten gates](Backup.lean#L609) | 14 | 61 |
| [Generic, eight gates](Backup.lean#L614) | 15 | 61 |
| [Generic, ten gates](Backup.lean#L619) | 19 | 60 |

The first two arithmetic implications apply separately to any record satisfying the displayed cap. The [one-round proof](../Uniform.md) obtains 1,977, which satisfies the 2,040 hypothesis. For a claim about every positive round count, the chosen cap must hold in each such round. The [first all-round analysis](../AllRounds.md) gives 4,076. The [derivative analysis](../FourClasses.md) gives 2,040, sharpened to 1,612 in its final section. Both of these latter bounds satisfy the 2,040 hypothesis.

[exact_61](Backup.lean#L624) shows that interpolation on at least eight starts and an upper cap of at most fifteen, for the *same* program and input class with injective records, suffice to achieve 61 bits and rule out 60. [bit_window](Backup.lean#L588) proves the underlying inequalities for arbitrary sizes. The Lean proof treats the program type abstractly in these statements. The proof of interpolation in the projective model and the derivations of the caps are external to this formalization.

## Exact powers of two

[dyadic](Backup.lean#L669) proves that $2^p$ starts with injective records require exactly $p-q$ bits if $q\le p$, every set of up to $L=2^q$ starts can be handled by one program, and every program handles strictly fewer than $2L$ starts. One bit less would give fewer than $2^p$ successful starts. The grouping proof supplies the matching upper bound, including the case $p=q$.

[dyadic_chain](Backup.lean#L698) applies this argument simultaneously to **every positive round count**, assuming injectivity, interpolation and the $L+4$ cap at each count. The condition $q\ge3$ ensures $L+4<2L$. [dyadic_generic](Backup.lean#L712) instead assumes the $2L-1$ cap for the given input set. In both statements the decoder class, the success cap and the interpolation property are explicit inputs. The algebraic proofs in [Chain.md](../Chain.md) and [Generic.md](../Generic.md) remain separate.

These theorems concern the indexed model and the stated program syntax. The geometric identification with projective ports and the rational-function argument bounding ordinary starts and exceptional records remain written mathematics. The finite example uses only a partner triple within the grid. Arbitrary exchanges on real ports need not preserve the grid. Enlarging the set of constants does not affect the zero-gate proof because a constant can recover at most one start. A one-gate upper bound needs only the partner operation.

## Replay

Run from this folder with a built Obelisk v6 checkout and its existing Lake dependencies.

~~~sh
bash replay.sh /Users/will/Developer/obelisk-v6
~~~

The script compiles into a temporary directory with warnings treated as errors. It prints the dependency revision, Lean version, source digest and axiom reports. The proof uses kernel reduction for finite arithmetic.
