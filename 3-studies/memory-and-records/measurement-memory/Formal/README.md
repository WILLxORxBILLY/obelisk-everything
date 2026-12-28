# Lean certificates for the measurement experiment

On the eight prepared starts, a silent reading can hide eight distinct exact coordinates. With the full 33-reading cycle, the count of equally spaced matching triples recovers the start even if phase, unit stride and symbol names are unknown.

## Which records are available?

The target is the original start. A label can depend on that start. The decoder knows the experiment and can perform arbitrary exact lookup. One label means zero auxiliary bits. A fixed budget of $b$ bits gives $2^b$ labels. [`fiber_cost`](FirstReading.lean#L120) proves that $k$ labels suffice exactly when every fiber of the available record contains at most $k$ starts. A transcript includes the first reading. A single requested position supplies just one tuple and its index, with the same backup label required to work for every index.

| Theorem | Lean statement | What is checked |
|---|---|---|
| The First Reading Theorem | [`first_reading`](FirstReading.lean#L252) | The first reports form four pairs. Under midpoint reset every later state is $1/4$ in units of $\pi$, with tuple $(2,6,6,2)$. Every nonempty transcript costs one bit. Any later report by itself costs three bits. Two or more passive reports in sequence from the first need zero bits. |
| The Silent Reading Theorem | [`silent_reading`](FirstReading.lean#L265) | With $\lambda=1/9$ every start gives $(3,7,5,1)$ at the second read. The exact coordinates remain pairwise distinct at every common index. Read two alone costs three bits, the first two together cost one, and reads one and three together need zero. |
| The Hidden Clock Theorem | [`hidden_clock`](FirstReading.lean#L437) | With zero-based indices, passive index $n$ matches partial-write index $2n\bmod 33$ in both state and report. Doubling permutes the 33 positions with inverse multiplication by 17. A single requested position from the whole menu costs eight labels under either clock. |
| The Three-Reading Invariant Theorem | [`three_reading_invariant`](Three.lean#L143) | The ordered triple score identifies all starts from a full cycle. This survives any phase, any invertible stride modulo 33 and any renaming that preserves and reflects equality. The three aggregate pair scores together require one auxiliary bit. |

[`weak_table`](FirstReading.lean#L87) and `fourteenth` check a limit to the silence. Counting the first report as one, even reports 2 through 12 are constant. Report 14 splits the starts into groups of five and three. [`exact_writes`](FirstReading.lean#L338) also proves distinctness immediately after each write for either periodic setting.

## Integer representation

[Precision.lean](Precision.lean) supplies the eight numerators over $D=(3^{33}-1)/2$. The first read follows two rounds of multiplication by $-3$ modulo one. Before each write the denominator is $M=36D$. At numerator $u$, the four reports use nine equal bins on the residues of $u,u+18D,36D-u,54D-u$ modulo $M$. The integer bin function takes the floor.

Write $u=2Di+r$ with $0\le r<2D$. For $\lambda=a/9$, the [post-write numerator](FirstReading.lean#L27) at denominator $9M$ is

$$W=18Di+(9-a)D+ar.$$

After four further rounds the next pre-read numerator is $9W\bmod M$. The three certified settings are $a=0,1,9$. The partial and passive maps reduce to $9u$ and $81u$ modulo $M$ on the whole integer lattice. [`two_ticks`](FirstReading.lean#L360) gives their composition identity. Each returns to the initial read state after 33 steps on all eight starts. These certificates use a period of 33 without assuming it is minimal.

## What survives an unknown clock?

[`T`](Three.lean#L13) counts ordered pairs $(i,d)$ modulo 33 with $d\ne0$ and equal four-wire reports at $i,i+d,i+2d$. Lean computes the scores directly from the measurement recurrence. [`affine`](Three.lean#L21) reindexes the two finite sums by the phase-shifted unit stride on $i$ and the unit stride on $d$. [`identify`](Three.lean#L89) shows that a single anonymous word compatible with two candidate starts forces those starts to be equal, even if the candidates use different transformations.

| Start | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Ordered triples | 60 | 54 | 46 | 50 | 52 | 36 | 48 | 108 |

The pair profile counts matches at $i,i+d$ grouped by $\gcd(d,33)=1,3,11$. Starts 3 and 4 both give $(138,58,10)$. [`pair_cost`](Three.lean#L119) proves that one bit distinguishing start 3 from the rest resolves all ties. The exact cost here is for these three counts as computed on the partial-write words. The theorem makes no lower-bound claim about every possible function of pairs.

The scope is exact integer arithmetic, these prepared states, and the stated observation and decoding rules. The general continuous clock criterion, other gains, robustness to errors, and shortest identifying windows are outside this Lean package.

## Replay

Run from this directory with an existing built checkout of the Lean and Mathlib environment.

```sh
./replay.sh /Users/will/Developer/obelisk-v6
```

The script copies all five source files into a temporary directory, compiles them with warnings as errors, and removes the temporary directory on exit. [Backup.lean](Backup.lean), [Persistent.lean](Persistent.lean) and [Precision.lean](Precision.lean) are bundled unchanged from the persistent-memory package. The replay needs no sibling certificate folders or generated data files. [check.log](check.log) records Lean 4.36.0, the dependency checkout, source hashes and 115 axiom reports. The finite evaluations use kernel reduction. The reported dependencies are confined to `propext`, `Classical.choice` and `Quot.sound`.
