# Blueprint 25 · Actual Core finite compiler

[Finite.swift](upstream/Finite.swift) is the implementation identified by [Algorithm §§2.2–2.4 and §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md). It is compiled directly. [Sign.swift](upstream/Sign.swift) supplies the original `Exchange.other`, `crossing`, `choose`, binary masks and signed products. [Wire.swift](upstream/Wire.swift) supplies Core's parser, canonical values, frame reader and work budget. The three original files are byte-identical to the [pinned sources](https://github.com/WILLxORxBILLY/obelisk-everything/tree/0915b42525b9813d12ab2dc58effe1f08fc95a93/3-studies/apps-and-tools/earlier/obelisk-core/Sources). [Blob IDs](UPSTREAM.git) and [SHA-256](UPSTREAM.sha256) are recorded separately.

The [build](build.sh) changes only two OS names in a temporary **copy** of Wire on Linux. `import Darwin` becomes `import Glibc` and `Darwin.read` becomes `Glibc.read`. The new [JSONL entry point](main.swift) dispatches directly to these functions. It replaces the macOS application's command dispatcher and receipt envelope, which depend on CryptoKit. It executes one query per line with a fresh upstream budget. There is no new language operation, substitute partition routine or dependence on the app's other commands.

## Build and test

From `new/blueprint-derive` use a Swift 6.0.3 toolchain, GNU sha256sum and Python 3. The build explicitly selects Swift 5 language mode.

~~~sh
work=$(mktemp -d)
bash core/build.sh "$work/finite"
python3 -B core/smoke.py "$work/finite" | diff - core/smoke.log
echo '{"op":"finite","input":{"records":[0,0,1],"targets":[1,0,2],"actions":[[0,2,1]],"probes":[[1,0,1]]}}' | "$work/finite"
~~~

The [smoke test](smoke.py) runs each valid batch twice, compares complete output bytes, checks collision order, two equally small repairs, unavailable probes, action closure, left-only and right-only composition splits, and applies the generated decision graphs to every valid key. It also checks the rank-two comparison, crossing and signed product. The deliberately invalid action goes out of range and must yield exit 2 with no answer. [Recorded result](smoke.log). Successful build and test exit 0.

The tested system was Debian 13 on x86-64 with the official Swift 6.0.3 Debian 12 toolchain. For a fresh Linux setup, the commands below install into a new scratch directory without touching system files. The 781,316,673-byte toolchain archive is separate from the study. Its detached signature verified against the Swift 6.x release key with fingerprint `52BB 7E3D E28A 71BE 22EC 05FF EF80 A866 B47A 981F` downloaded from the Swift site. This verifies the signature relative to that key. GnuPG did not establish an independent trust path for the key.

~~~sh
tools=$(mktemp -d)
url=https://download.swift.org/swift-6.0.3-release/debian12/swift-6.0.3-RELEASE/swift-6.0.3-RELEASE-debian12.tar.gz
curl --fail --location --output "$tools/release.tar.gz" "$url"
echo "6f78203e4b0037c8ecfae89096433eb0ef198d20ae4b2ebfadf3c04209d2cde2  $tools/release.tar.gz" | sha256sum -c - &&
  tar -xzf "$tools/release.tar.gz" -C "$tools" --strip-components=1
export PATH="$tools/usr/bin:$PATH"
swiftc --version
~~~

## What the algorithm does

* `{"op":"finite","input":...}` takes an object with `records` and `targets` of the same length in fixed order. Canonical classes are numbered on first appearance. A decoder returns a **target class ID**. The caller must map that ID to the corresponding target by its first representative. `collision` finds the first conflicting second row, returning the first member of its record class and that row. This ordering can differ from lexicographic pair order.
* Optional `probes` are columns, each with one observation per row. Core's `protection` marks the agreement mask of each conflicting pair, propagates failure down to every subset and finds the smallest successful mask by cardinality, counting all optima. Every selected subset is sufficient exactly when it cuts all conflicting pairs. A minimum is relative to the declared columns and their unit price.
* Optional `actions` are arrays of total destination indices. A partial operation needs an observable denial outcome or equivalent totalization if availability matters. Optional `table` is square and includes both argument contexts. Core's `closePartition` refines **the supplied record only**, comparing every successor class until stable. Targets remain a separate decoding question. If an output must be visible after every operation, include it in the starting observation. The returned `memory.actions` and `memory.compose` are compiled decision graphs on the quotient.
* `apply` or `applyDecision` evaluates a returned graph using `program`, `ids` and a parallel `right` list for binary composition. Decision nodes are evaluated by `Exchange.choose`. `comparison`, `word` and `frame` use their upstream argument formats. There is no policy for issuing the next request.
* Frame and output sizes are bounded by 1 MiB each. The parser admits at most 50,000 JSON nodes to depth 28. `finite` accepts 1–512 cases, up to 12 probes and 24 actions. `Decision.compile` caps its graph at 45,000 nodes. The original budget is 4,000,000 units per request. A limit rejection stops the adapter with exit 2. It gives no mathematical judgment.
