# Lean proofs and source replay

The proofs use Lean 4.36.0 and [Mathlib at fc4f59e5](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842), the versions in the pinned [v6 manifest](../../../2-core-and-proofs/20261222-repo-obelisk-v6/lake-manifest.json). New results stay outside the v6 library. None extends the language or assumes that its compiler supplies a measure.

## What is formalized

[Sharp.lean](Sharp.lean) uses Mathlib's actual logarithmic binary entropy. Its `G` is in nats, `bits` divides the weighted sum by $\log 2$, and the local helper `H` means $G(x)/(1-x)$. For `Law w b d q`, the finite list has strictly positive weights summing to one, signed biases $b_i\in[-1,1]$, mean $d$ and second moment $q$. A sign reversal makes the mean nonnegative when needed. These are hypotheses on an attained list. The choice of which records to admit remains separate.

| Checked theorem | Precise scope |
|---|---|
| `floorFlat`, `attainFlat` | The global $1-q$ bound, its exact equality support, and three weights attaining it for $0\le d\le q\le1$. |
| `floorTilt`, `attainTilt` | Sharp stronger bound at $d^2\le q<d$, exact equality support $\{a,1\}$ with $a=(d-q)/(1-d)$, and the two weights. The proof of `support` treats negative bias separately. |
| `ceiling`, `attainCeiling` | Upper bound and equality at constant absolute bias, including endpoint moments. The displayed two-weight construction is for positive magnitude. |
| `equilibrium` | Exact sum maximum and equality conditions given $2a^2=1+d^2=r^2+q$ and $a,r\in[0,1]$. |

[Refinement.lean](Refinement.lean) works with a separate child type $J_i$ behind each old label $i$. Each child law averages back to the parent bias $d_i$. This condition derives from the ordinary finite disintegration of the same weighted encounter. The proof takes it explicitly. For the ceiling the signs can be oriented parent by parent.

* `refinementRecovery` uses the actual [v6 recovery theorem](../../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean) on the dependent sum of the children. The second moment increases weakly. Equality holds exactly when the old record decodes the child bias. This leaves open the recovery of other targets.
* `thresholdExists` obtains a threshold for every attained second-moment budget by the intermediate value theorem. `refinementCeiling` proves the logarithmic upper bound and its full equality condition at $m_i=\max(d_i,c)$, including $c=0,1$. The coefficient `price 0` evaluates to zero by Lean's field convention. The endpoint proof uses the entropy maximum directly, so it makes no derivative claim there.
* `realizeChildren` constructs one or two positive-weight children with any requested common magnitude $a\in[d_i,1]$, exact first and second moments, and one child exactly when $a=d_i$. This is a weighted construction. A fixed indivisible source can fail to split that way.

[Lower.lean](Lower.lean) proves the matching lower bound for a frozen record. Orient each old bias so $d_i\ge0$, and put $q_0=\sum w_i d_i^2$, $B_0=\sum w_i d_i$ and $Q=\sum w_i q_i$.

* At $Q=q_0$, `refinementInitial` proves that every child must retain its parent bias and gives the resulting entropy.
* At $q_0<Q<B_0$, `lowerThreshold` supplies a threshold $0<c<1$. With $a_i=\min(d_i,c)$, `refinementFloor` proves the sharp lower bound and equality criterion. Below the threshold all biases are unchanged. At or above it the only allowed values at equality are $c$ and $1$. The explicit first and second moments and entropy follow from `attainClipped`. The argument never divides by $1-d_i$ for a deterministic parent.
* For $B_0\le Q\le1$, `refinementFlat` proves the $1-Q$ bound and its equality criterion. `flatAllocation` provides moments for the three-weight construction `attainFlat` in each parent.

[Counts.lean](Counts.lean) tests feasibility for equally weighted occurrences that can be partitioned arbitrarily. `polarBias` translates a nonempty child's prescribed magnitude $(u-v)/(u+v)$ into the two possible count ratios. `integerSplit` proves the exact lattice criterion for reduced $u:v$ by factoring every child and collecting the two orientations. Empty slots in the two-column construction carry no mass and are discarded. `uniqueCounts` proves uniqueness of the aggregate multiplicities for $u>v$. The theorem concerns count tables. It makes no claim that a given restricted menu of reads can implement the required partition.

[Atlas.lean](Atlas.lean) imports the original [FormEntropy.lean](../../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/FormEntropy.lean). `shannon_eq` proves the sign convention equivalent, and `recordChart` derives cell membership from $0\le h<1$, $r\ge0$, the record law with mean $1-h$ and the chart hypothesis $r^2+q=1+(1-h)^2$. It identifies the lateral interface with zero conditional entropy, spectral/comparison equality with deterministic fibres, and the wall with unchanged conditional bias. The theorem excludes the upper disk, as the original `IsCell` does.

[Reach.lean](../native/Reach.lean) proves the real scalar two-level criterion and the three-level construction in the stated cosine model. See the [native lane](../native/) for separate executable checks. The packet proofs have their [own imports and replay](../crossing/).

## Replay from this directory

Set `MATHLIB` to an absolute checkout of the stated Mathlib commit and `WORKDIR` to an existing absolute scratch directory. The latter receives a fresh isolated module tree for each replay. With elan available, the following prepares the Mathlib cache and runs both checks.

```bash
(cd "$MATHLIB" && lake exe cache get)
export MATHLIB WORKDIR
./check.sh new > new.log 2>&1
./check.sh archive > archive.log 2>&1
python3 verify_logs.py
```

The [script](check.sh) uses the Lake environment of that checkout. It copies unchanged source files in dependency order and compiles them with both implicit-variable options disabled. [new.log](new.log) records nine compiles and 36 declaration checks for the new development, including three archived inputs and the native reach proof. Warnings count as errors for every new proof. [archive.log](archive.log) records the 66 archived inputs listed in [archive.modules](archive.modules), followed by [ArchiveAudit.lean](ArchiveAudit.lean) for 110 named declarations across the nine requested v6 modules and Recovery. The archive emits deprecation and linter warnings. Treating them as errors stopped an initial diagnostic pass at `Sums.lean`, and `FormEntropy.lean` has an unused simp argument. The final commands retain the warnings with the original files unchanged.

[verify_logs.py](verify_logs.py) compares each SHA-256 and compilation count to the current files, checks the recorded exits, and validates the selected `#print axioms` dependency sets against the three standard Lean axioms. The logs cover these local compiles only. They do not record a full v6 Lake build, a guardrail sweep, a physical interpretation, or a replay of unavailable historical files.
