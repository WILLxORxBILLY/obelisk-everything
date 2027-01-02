# The relationship quotient

Obelisk · 17 December 2026 · [Proofs](RESULTS.md) · [Interactive 3D viewer](index.html) · [General calculator](quotient.py) · [26-line index](indexer.py)

**The original six-bit addresses do not determine the commutators by bilinearity. The product relationships supply a larger space that does.** For the [26 triples](lines.json) the active space has ten binary coordinates. Exactly one exchange matrix on the 35 active labels can work at dimension 16 under the common scalar sign condition. Its two verified extensions to the full alphabet establish 289 exact price jumps.

For each compatible outside triple t, a set of common additions T exists with

    β(M ∪ T) = 16          β(M ∪ T ∪ {t}) = 64.

The lower bounds allow arbitrary devices in the [original experiment](Contract.md). T depends on t. In particular, these are not the prices of adding each t directly to M. If a relationship is free when adding it never changes β under any common future, the full record here is exactly M. The previous 26-bit result already gave this equality. This proof sharpens all the witness prices and explains how little the exchange law needs to vary.

## How it works

Give each active label its own binary symbol. Impose just the selected sums and take the quotient W. A scalar exchange sign is forced to be bilinear there because exchanging a letter past a product adds the two exchange bits. W still maps to the original addresses, so it retains the offset information needed for calibration. The distinction between these two maps matters. A commutation matrix can exist on W even when every nonzero matrix on the addresses is ruled out.

The verification separates three questions.

| Question | Answer for M | Evidence |
|---|---|---|
| Which laws allow distinct three-qubit words at zero? | Eight of 524,288 alternating forms satisfying the tests | [scan.cpp](scan.cpp) · [pool.py](pool.py) · [pool.log](pool.log) |
| Which of those can keep the active exchange signs fixed through every offset at dimension 16? | One, with two remaining offset bits | [capacity.py](capacity.py) · [capacity.log](capacity.log) |
| How many full exchange matrices suffice to witness all 289 exact jumps? | Two are sufficient and necessary if the cheaper realizations have one common scalar law per device | [verify_pair.py](verify_pair.py) · [verify.log](verify.log) · [minimal.py](minimal.py) · [minimal.log](minimal.log) |

Each station has two eight-dimensional blocks. A source selects one block on each side. The two chosen block indices correct the two offset bits that ordinary Pauli conjugation cannot implement. There are 16 offsets per block pair, with offset directions 1 and 16 for the two corrections. The two completions agree on the original symbols. Their sign choices can change with the requested future. The [integer matrix audit](moments.py) checks 131,072 transfer equations and orthonormality, verifying 8,388,608 calibrated moments across all 32 choices. [Saved results](moments.log)

The price increase uses forced commutations and equalities of products in an arbitrary device. In particular, 64 is a proven lower bound as well as the classical upper bound. For (25,34,59), the longer word table extends a 32-label commuting set to 54 labels and yields six independent spectral bits. [Discovery replay](rediscover.log) · [Proof data](final.json)

## Scaling the result

For n≥3 append n−3 otherwise unconstrained cells and require the products of all pure original labels with all pure appended labels, retaining the full calibration and the chosen original witness. If q=2ⁿ, each comparison has the exact prices **2q and 8q**. All six-bit certificates appear either in [final.json](final.json) or [upgrade.json](upgrade.json). [Proof](RESULTS.md#the-spectator-theorem) · [Additional search](six.py) · [Search output](six.log) · [Independent replay](verify_six.py) · [Replay output](verify_six.log)

[8K target map](plates/map.png) · [8K offset routes](plates/routes.png) · [8K commuting labels](plates/clique.png) · [8K sectors](plates/sector.png)

## What is efficient

[quotient.py](quotient.py) takes n and a file of integer triples. It decides the threshold 2q for common scalar exchange signs. It computes all constraints directly, extends the active alphabet only as necessary to exceed half the labels including identity, and searches at most 2ᶠ candidates for f free form bits. This is exponential in f. A search limit returns null if it prevents a decision. [26-line run](quotient.log) · [Cross-check](audit.py) · [Output](audit.log)

[indexer.py](indexer.py) handles arbitrary additions above this particular M. Its 2,177,280-byte [index](profiles.bin) stores admissibility and sign masks across all 27,648 completions. Each extra triple needs at most 63 row XORs on these masks. The local [benchmark](index.log) took about 1.86 seconds to make the index and 22 milliseconds to check all 41,616 unordered pairs of outside additions, with the index resident. Exactly 85 single additions and 3,253 pairs permit dimension 16 in this class. The list of positive singles is [here](singles.json). A positive result proves unrestricted β=16 by the earlier gap bound. A negative result excludes this type of realization only.

The [central block reduction](RESULTS.md#the-central-block-theorem) also permits different exchange signs in different irreducible blocks when all commutators are central on the used space. It gives finite type selection and linear feasibility. It is a mathematical reduction, with no runtime claim or general implementation here. The two earlier witness constructions and this new one do not imply that every optimal device must have central commutators. An efficient unrestricted calculator for every possible input remains open.

## Reproduction

Run from this directory with normal, assertion-enabled Python 3.9 or newer. Only Python's standard library and individual C++17 helper programs are needed for the proof checks. Numbered targets and completion indices in JSON begin at zero. The 315 triples are sorted lexicographically. A bit mask on labels uses bit x for label x. A mask in the final certificate is a nonnegative integer in decimal. The viewer converts large masks to hexadecimal strings.

    export TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1
    c++ -O3 -std=c++17 scan.cpp -o scan
    c++ -O3 -std=c++17 long.cpp -o long
    python3 pool.py
    python3 capacity.py
    python3 quotient.py 3 lines.json
    python3 verify_pair.py
    python3 moments.py
    python3 minimal.py
    python3 verify_six.py
    python3 indexer.py --audit
    python3 audit.py
    python3 render.py

For direct queries use `python3 -B indexer.py additions.json`. Its input contains only the additions above M, in the same triple format. The output names the first surviving zero-based completion when there is one. The general calculator always takes the entire selection.

To repeat the heuristic discovery of the 32 supports after the census, use `sh rediscover.sh`. It compiles the two small C++ search helpers and runs the search stages in order. It rewrites the generated intermediate files. The saved proof check needs no heuristic search. The [replay](rediscover.log) reproduced final.json byte for byte. The extra spectral certificates can be regenerated via `python3 -B six.py` and checked with verify_six.py. Some early search stages intentionally report remaining cases. The subsequent longer-word and verification steps settle them.

The stand-alone viewer needs no server. The optional browser test uses Playwright via PW_PATH and CHROMIUM. [Browser results](browser.log) cover all 289 target selections, four views, and desktop and mobile layout. SHA256SUMS lists the distributable files.
