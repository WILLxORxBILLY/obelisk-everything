#!/usr/bin/env bash
# Export the committed package and its pinned sources to a fresh ZIP.
set -euo pipefail
out=${1:?Supply a fresh absolute path ending in .zip}
[[ "$out" == /*.zip && ! -e "$out" ]]
cd "$(git rev-parse --show-toplevel)"
base=d92abba426b55635cc47e15e88d22c280556e9bf
src=1-obl-language/20261222-repo-obelisk-obl-foundations
rust=$src/fundamental-9d56c052/rust
stand=obl-20261223/obl/obelisk-core-stand-in
tip=$(git rev-parse --verify HEAD)
test "$(git rev-parse "$base:$rust")" = fb4005dcd47245e9395014c049f1dfdba70d6698
test "$(git rev-parse "$base:$stand")" = d3fa6b7f50383c662c439463be8903eea9ac8aa5
tmp=$(mktemp -d)
root="$tmp/obelisk-53"
mkdir -p "$root"/{w/fundamental/rust,obelisk-v8/rust/crates/obelisk-core,.cargo,peer-texts}
mkdir -p "$root/new/observer-composition"
part="$root/new/observer-composition"
git archive "$tip:new/observer-composition" REPORT-53.md reach REPORT-52.md interlock/{Group.md,evidence/metric.json} REPORT-51.md encounter/{First.md,walk.py,emit.py,edge.py,lower.py,evidence/edge.json,formal/Cycle.lean} REPORT-50.md compulsion/bypass/README.md compulsion/evidence/roots.json REPORT-49.md REPORT-47.md REPORT-48.md attachment/{ATLAS.md,native.py,stamp.py,machine.py,internal.py,law.py,evidence/panels.json,controls/ESplit.obl} quantum/peer/ALGORITHM.md |tar xf - -C "$part"
(cd "$part" && find . -type f ! -name SHA256SUMS -print0|LC_ALL=C sort -z|xargs -0 sha256sum >SHA256SUMS)
git archive "$base:$rust" | tar xf - -C "$root/w/fundamental/rust"
git archive "$base:$stand" | tar xf - -C "$root/obelisk-v8/rust/crates/obelisk-core"
for d in sources/spec fundamental-9d56c052/rust/src; do
  mkdir -p "$root/$src/$d"
  git archive "$base:$src/$d" | tar xf - -C "$root/$src/$d"
done
mkdir -p "$root/$src/fundamental-9d56c052/lean"
for file in DICTIONARY.md lean/UnifiedDots.lean; do
  git show "$base:$src/fundamental-9d56c052/$file" >"$root/$src/fundamental-9d56c052/$file"
done
echo "WILLxORxBILLY/obelisk-everything
new/observer-composition $tip
foundations $base
rust $(git rev-parse "$base:$rust")
obelisk-core-stand-in $(git rev-parse "$base:$stand")" >"$root/SOURCE.txt"
(cd "$root/w/fundamental/rust" && cargo vendor --locked "$root/vendor" >/dev/null)
cat >"$root/.cargo/config.toml" <<'CONFIG'
[source.crates-io]
replace-with = "vendored-sources"
[source.vendored-sources]
directory = "vendor"
CONFIG
cat >"$root/REPLAY.sh" <<'RUN'
#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
exec bash new/observer-composition/reach/offline.sh
RUN
chmod +x "$root/REPLAY.sh"
cat >"$root/README.txt" <<'README'
Obelisk Observer 53 | Which encounters remain possible?
Open new/observer-composition/REPORT-53.md and reach/index.html under the study.
Run bash REPLAY.sh in this extracted root, preserving .cargo and hidden files.
The build is offline. See SOURCE.txt and new/observer-composition/reach/pins.tsv.
Supply Linux, Bash, GNU coreutils, g++ with C++17, Python 3.12 with Playwright and pypdf, Chromium
at /usr/bin/chromium, Lean 4.36.0 and Rust/Cargo 1.90 with a linker. The Rust
interpreter, stand-in core and locked dependencies are included. The browser
tests use offline HTML. The ZIP includes Reports 53 and 52 and extracts of earlier reports
required for this replay. Links to the wider repository are for reference.
README
(cd "$root" && find . -type f ! -path ./MANIFEST.sha256 -print0 | LC_ALL=C sort -z | xargs -0 sha256sum > MANIFEST.sha256)
(cd "$tmp" && zip -q -r "$out" obelisk-53)
unzip -tq "$out"
sha256sum "$out"
