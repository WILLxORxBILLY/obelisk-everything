# Handoff for the integration owner

[Theorem](README.md) · [Uniform error](ERROR.md) · [Checks](replay.txt) · [Discovery ledger](LEDGER.md)

Add the 11–42 interval to the stationary closed-qubit entry and preserve the 42 construction and its mean $51/2$. Only the worst-case lower endpoint changes. Record the ten-call error floor separately. The proof is computer-assisted. [Phase.lean](Phase.lean) checks the signed row transfer, paired and majority arithmetic, scaled step inequalities and abstract finite-tree obstruction. It does not formalize the quantum reduction, table generation, maximum principle or finite game evaluation. The two game implementations share the exact table. No hardware trial or external novelty claim.

## Pins

Repository WILLxORxBILLY/obelisk-everything, isolated branch research/native-signed-sections-0de3535d, parent 5b91444bc45e963bf6fa8af6c1248cf25177836c. The later main cut inspected was acde69717cbfd9a07463863d7b0ab8e35e03551e. Nothing is written to main. The earlier [source record](../oriented-contact/HANDOFF.md) supplies the algorithm, recovered foundations, compiler and external manuscript pins. The mathematical dependencies here are small.

* 813ebe5b179ab4e027eb8b3bf1a471dea8849e90, new/correspondences/26/Mask.md, Deadline.md and nine.py. The rational path elimination and stabilizer support reduction come from this work. The fresh Python generator reproduced all 512 class arrays obtained in development using its kernel function.
* 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b, new/correspondences/27/Theorem.md, physical.py, native-build.sh. This is the model, upper bound and paired input reduction. The newer Papers 30 at 92efb2c0e61d076337a7ecc45a65de3086e274ce concerns acquisition and reconstruction.
* 8fc51d762f22f08218e857ce0f2c51ba7ccb8ccc, new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVI-ROBUST-SIGNED-TENSOR.md. Later joint head inspected at 89c0e38732af1c217f8cca8ace9661601c207963. The [E/U calculation](../oriented-contact/CODES.md) stays separate. The generic rank-three comparator is outside the single quadratic-code flattening law.

## Replay

Use Python 3.12.14 with NumPy and Matplotlib 3.10.8, g++ 14.2, Lean 4.24.0 and Rust 1.88.0. Leave assertions enabled and allow several GB of RAM. Run from the repository root with the sibling oriented-contact directory present. With a partial clone include the pinned source trees as needed.

~~~bash
set -eu
work=$(mktemp -d)
p=3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b
r=d92abba426b55635cc47e15e88d22c280556e9bf
git fetch --filter=blob:none --depth=1 origin "$p" "$r"
git show "$p:new/correspondences/27/native-build.sh" > "$work/build.sh"
export RUSTUP_TOOLCHAIN=1.88.0
bash "$work/build.sh" "$work/build" "$PWD"
export B="$work/build/w/fundamental/rust/target/debug/obelisk-lang"
cd new/phase-deadline
sha256sum -c SHA256SUMS
bash replay.sh > "$work/output"
diff -u replay.txt "$work/output"
~~~

The quick argument skips regeneration of relations.txt. The full command recomputes it and checks bytes before evaluating both games. This run regenerated the table and compared the classes against the development table separately, then ran the quick replay on that file. The figure and native source regenerate in place. Fonts can affect PNG bytes. The Rust binary used the pinned original language tree fb4005dcd47245e9395014c049f1dfdba70d6698 with the historical core stand-in d3fa6b7f50383c662c439463be8903eea9ac8aa5. The v8 Space/receipt dependency remains missing.

In Transfer.obl the generators are normal ordered words $X^hZ^t$. Squaring reads the sign $t\cdot h$ mod two. Python expands the coefficients of $L_{672}-L_{13}$ with multiplicity and proposes a rowwise matching. Native enact computes the sign bits and other compares each matched pair with the required offset. Force checks that every residual is zero. Replacing the 672 phase by zero fails. The E header provides a legal model, while the Walsh sign uses the word primitive directly. The two sibling E/U eight-port fixtures are also executed. The language check covers the example. The full relation and decision computations run in Python and C++.

The fixed ten-call calculation has 512 report rows of 1024 classes. For general $L$, generating the analogous dense table alone requires $2^{2L-1}$ entries, with polynomial exponent-count storage per monomial for fixed dimension and alphabet. The affine game has at most $2^{O(L^2)}$ possible states including a first lost half and its depth. The game uses at most $2^L$ cuts per state. The proof supplies no polynomial synthesis procedure or mean-cost lower bound.
