# Replay Blueprint 28

Use Linux, Python 3.12.14 with assertions, GNU sha256sum, Bash, Rust/Cargo 1.90, Lean 4.36.0, Swift 6.0.3 and Node 24.22.3. Browser tests and print use Python Playwright with Chromium. Registry packages in the Cargo lock files must be cached or downloadable. The package includes the exact engine and historical study inputs. Toolchains and registry caches are external.

~~~sh
# From the extracted Obelisk-Incidence-28 folder
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-incidence
python3 -Bu replay.py --browser
~~~

A successful [runner](replay.py) ends with `PASS Blueprint 28` and exit 0. Omit `--browser` for arithmetic and generation checks without browser rendering. The runner uses temporary directories, rebuilds the pinned December engine and Core, checks the 77 historical programs and 289 judgments, both original charts, new generation and individual flips, independent Rust, Lean, archive restoration and the two visual applications. The two deliberately blocked import probes must fail as documented in [archive status](archive/README.md). The unmodified historical files are evidence. Only the adapted checks and stated fresh module set are rerun.

For an already built engine and Core use `--exe /absolute/path/to/obelisk-lang --finite /absolute/path/to/finite`. This skips the engine rebuild and December regression only. Build persistent executables separately as follows, starting in this study and keeping this shell.

~~~sh
T=$(mktemp -d)
export CARGO_TARGET_DIR="$T/cargo"
bash ../blueprint-symbolic/core/build.sh "$T/finite"
python3 -B ../blueprint-dec21/replay.py "$T/engine" > "$T/dec21.tsv"
diff ../blueprint-dec21/evidence/archive.tsv "$T/dec21.tsv"
cargo build --manifest-path "$T/engine/w/fundamental/rust/Cargo.toml" --locked --release
export OBL="$T/cargo/release/obelisk-lang" FINITE="$T/finite"
export DEST="$T/rebuilt"
python3 -B compiler/discover.py
python3 -B tests/acquire.py
python3 -B tests/packets.py
cargo build --manifest-path rust/Cargo.toml --release --locked
python3 -B tests/cross.py "$T/cargo/release/incidence28"
~~~

Do not use a new empty DEST with downstream programs before discovery. Unset DEST for the published evidence. The [pin checksums](pins.sha256) identify the precise archived inputs. Additional Git checks in a repository with the original objects use `python3 -B archive/replay.py --git --audit-only`.

## Passive path, two terminal-only gates

~~~sh
unset DEST
s=$(python3 -c 'print("110"+"0"*34)')
echo "$s" | python3 -B compiler/path.py
echo "$s" | "$T/cargo/release/incidence28"
python3 -B compiler/emit.py "$s" > "$T/two.obl"
"$OBL" run "$T/two.obl"
~~~

The bit protocol is specified in §5. The two answers are $N=14$ and $C=36$. The raw circuit outputs, in order, are the three nontrivial relation bits 01,10,11 per site, free-boundary bits including ends, live-switch bits, the upper triangle of same-group membership in lexicographic pair order, then the little-endian integers $N,C$ in $2m+1,3m+1$ bits. Each output is named output0, output1, etc. The checked batched panels and expected wires are in [panels.json](evidence/panels.json). The aligned diagnostic adds an alarm, without changing those wires.

## Routed programs, one triangle

~~~sh
graph=11101110000101101000
python3 -B compiler/packets.py queries "$graph" > "$T/queries"
first=$(head -1 "$T/queries")
python3 -B compiler/route.py "$first" > "$T/impulses.obl"
"$OBL" run "$T/impulses.obl" > "$T/observed.json"
python3 -B compiler/packets.py columns "$first"
python3 -B compiler/packets.py witness "$first" 00000000
python3 -B compiler/packets.py combine "$graph" \
  "$(python3 -c 'print("1"*8+"0"+bin(248)[2:])')" \
  "$(python3 -c 'print("1"*10+"0"+bin(856)[2:])')"
~~~

`queries` writes two program strings or `empty` for the edge-free base. `columns` invokes the native engine on basis cases. `witness` verifies a single canonical semantic certificate using those discovered columns. `combine` takes the two values of the numerical oracle in §5's unsigned encoding. Here they are the independently counted small rows from [the direct test](tests/acquire.py). The returned string `11110111111010` encodes 15 and 2. Numeric combination cannot by itself validate an oracle response. The general graphic price problem is not implemented as an oracle.

The fixed interpreter and Core have practical frame limits. For the 1,936-case two-site check the runner erases only duplicate (record, target) pairs before Core, then splits by disjoint complete record classes of at most 128 classes per call. A binary target gives at most 256 rows per chunk. This preserves every collision question. All multiplicities remain in the history computation. All-size time claims are for uniform gate generation and tape evaluation, not an assertion of unbounded interpreter input capacity.

## Evidence and visual checks

- [Acquisition and shape log](evidence/discover.log), [Core](evidence/joint-core.json), [local judgments](evidence/local-native.json) and [joint judgments](evidence/joint-native.json) include reproducible source digests. An individually inverted statement must return exit 2 with exactly that unsatisfied index and unchanged values.
- [Routing log](evidence/routing.json) distinguishes full-cube controls from the zero and one-change calibration. [Packet controls](tests/packets.log) cross-check accepted witness totals on the small fixtures.
- [Visual replay](visual/replay.py) regenerates the observation explorer and two mathematical plates. [Wiring replay](visual/route.py) regenerates the other explorer and switch plate. `python3 -B visual/print.py plates.pdf` renders all three offline. Timing and PDF metadata are not used for deterministic checks.
- [Package script](dist.py) reassembles from the exact working tree or publication checkout. The outer delivery folder is excluded from its own ZIP. The inner SHA256SUMS covers each other member.

