# Search and routing ledger

Continuation of [SOURCES.md](SOURCES.md) at 52237402ea1d203a10d54622f9c642468acb8157.
The original exchange, F4, F8, F11–18 and F20–22 commitments carry over.
See in particular F18/text.md lines 1–6 and 20 and the native reference
obl-20261223/obl/2-Pair.obl. The first gives the equation and preserves
the execution caveat. The second illustrates actual turn and compare on
case profiles. This branch adds synthesized actors and inverse checks.
The new claims are scoped derivations, not a literature-wide priority claim.

## Primary dependencies

* Montgomery and Vaughan, [The large sieve](https://doi.org/10.1112/S0025579300004708),
  Mathematika 20 (1973), 119–134. We use the Brun–Titchmarsh interval
  bound with numerator 2Y and denominator φ(m) log(Y/m), Y>m. The
  two-character intersection and correction step in §5 are the argument
  here. Ordinary prime number asymptotics in fixed residue classes and
  Linnik for the exceptional labels are separate classical inputs.
* [Voight, Quaternion Algebras, ch. 14](https://doi.org/10.1007/978-3-030-56694-4_14)
  and [book](https://jvoight.github.io/quat-book.pdf). Use the quaternion
  splitting criterion over global fields, local invariants and restriction
  by degree. In the quadratic case this is also the embedding criterion:
  no ramified place of the quaternion algebra may split in the quadratic
  extension. These are imported theorems, not fresh Lean statements.
* [Lehmer, Lehmer and Shanks (1970)](https://doi.org/10.1090/S0025-5718-1970-0271006-X)
  and [Hanson, Vaughan and Zhang](https://arxiv.org/abs/1605.05584)
  address prescribed character questions. Finding an integer in a sign
  class by CRT is not the same output task as finding a prime leaf.
  [Croot, Helfgott and Tao](https://doi.org/10.1090/S0025-5718-2011-02542-1)
  discuss deterministic prime finding. A smaller exponent in the numeric
  search bound alone would not give polynomial bit time here.
* Gaussian elimination, the minimum dependence characterization of
  parity-check matrices, binary entropy-free counting, and shortened
  Hamming coding are standard. The branch uses a local-symbol dependence
  to identify the *exact compatible fibre* and then the adaptive price.
  There is no reliance on a generic computational hardness conjecture.

## Claims and reproducible evidence

* SYNTHESIS §§2–5 give the literal search equivalence, exact tree law,
  circuit characterization and hard-bank proof on paper. The obstruction
  theorem is existential in its inputs. It does not give a polynomial
  algorithm writing the hard family. No GRH or conjectured generator
  is used. The reduction to one prescribed prime only states equivalence.
* §§6–9 specify which positive compilers use auxiliary storage, a
  calibrated extension or recoded data. The algorithms use known prime
  labels. The search cost of acquiring arbitrary externally supplied
  lists is not attributed to the compiler. The fixed example uses
  trial division, Euclid, exact integers and no unbounded constants.
* synthesis.py writes synthesis.json. It computes every strict leaf
  breakpoint through 313, the fixed-field coefficients, the F18 actors
  and the shared-carrier panel. The scaling study uses the first n odd
  primes inert for √2. It reports generated bit lengths, not timings.
  verify_synthesis.py uses independent residues at both sets of places
  and acceptance counts for all 8,191 nonempty subsets. It checks 249,984
  state/unequal-mask pairs of two-turn maps, the capacity threshold at
  every h,k≤N≤12, the CRT carrier basis, field coefficients and all 640
  panel decisions. The exact rational answer and controls are mathematical
  implementations, not evidence that a physical norm sensor is available.
* Synthesis.lean checks the turn components, preservation of the first
  control under the update, and the piecewise capacity recurrence and
  its tail bound. Seven new declarations, no sorry or added axioms.
  See synthesis-lean.txt. The geometric action, analytic prime bound,
  global arithmetic and the entire compiler are not formally verified.
* field_replay.py emits actual historical programs. DyadicRoute runs
  the 12-axis F18 transforms, recovers all original comparisons after
  undo, tests the odd product mod 8 and rejects using the rational OR.
  Rational313 does the same routing, with one explicit residue circuit
  confirming the fixed sign mask, reused on all rows. Both reject an
  unclean one-turn intermediate. SharedField receives the **public**
  reduced carrier residues and F mod q, forms local characters and
  verifies demand and joint closure. The host computes field calibration,
  coprime basis and CRT. The interpreter does not derive local-global
  arithmetic. No new opcode or historical source modification.

|program|cases|judgments|change occurrences|other occurrences|turn occurrences|source bytes|
|---|---:|---:|---:|---:|---:|---:|
|DyadicRoute|64|202|245|3341|3904|109027|
|Rational313|64|198|533|4150|3520|140787|
|SharedField|64|21|24337|19364|0|1567323|

421 new judgments, plus one claim inverted and refused per program.
Occurrence counts include the audit, repeated case syntax and inverse
replays. Forward turn counts per one-state ten-read program are 20 and
18 respectively. Named vector operations run on all 64 cases. The
recorded depths 13 and 101 start after comparisons, and 17 is the
SharedField Boolean DAG depth. These are neither end-to-end runtimes
nor comparisons against hardware. Costs of parsing, checking, storing,
emitting and replaying are separate from black-box calls as in EXECUTION.

## Historical price of the new control

* Original F18 plane input uses the six data bits and their six dual
  axes. The benchmark assumes fixed ordered axes, addressable actors
  and clean return at every read. Ratios are unchanged after restoration.
* In the static shared-carrier experiment the ten new primes are
  17,41,73,89,97,113,137,193,233,241. There are 29 candidates on the
  1 mod 8 scan starting at 17, 71 total prime bits, 5 successful gcd
  refinements, 528 bits for the peak data product, 1110 bits for F.
  Setting identification needs 13 absolute bits for the ten primes
  (minimum gap 4/14157) and 444 for the 64 decorated data settings,
  compared with 20 for the original data. The exact large fraction is
  in synth-check.json. As a negative control D₀ is a square mod 41,
  yet 3 occurs once and (41/3)=−1. The rational pair fails. The
  calibrated quadratic field kills the data obstruction.
