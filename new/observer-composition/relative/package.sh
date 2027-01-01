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
root="$tmp/obelisk-cross-term"
mkdir -p "$root"/{w/fundamental/rust,obelisk-v8/rust/crates/obelisk-core,.cargo,peer-texts}
mkdir -p "$root/new/observer-composition"
git archive "$tip:new/observer-composition" | tar xf - -C "$root/new/observer-composition"
(cd "$root/new/observer-composition" && sha256sum --check --quiet SHA256SUMS)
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
while IFS=$'\t' read -r file sha commit path;do
  git show "$commit:$path" >"$root/peer-texts/$file"
  echo "$sha  $root/peer-texts/$file"|sha256sum --quiet --check -
  echo "$commit $path" >>"$root/SOURCE.txt"
done < "$root/new/observer-composition/quantum/descent/pins.tsv"
while read -r ref path; do
  commit=$(git rev-parse --verify "$ref^{commit}")
  echo "$commit $path" >>"$root/SOURCE.txt"
  git show "$commit:$path" >"$root/peer-texts/$ref-${path##*/}"
done <<'REFS'
1c4deb1e new/integration/report-07/05-junction.md
c6695e0b new/fork-beal/after/glue/FUTURES.md
05c42853 new/entropy-geometric-frontier-20261228/gluing/README.md
d7e352f8 new/blueprint-port/COMPILER.md
af3a4ee9 new/hidden-return/08/REPORT-08.md
af3a4ee9 new/hidden-return/08/REDUCTION.md
b3c3831d new/relational-origin/REPORT-06.md
d35d9017 new/integration/report-08/02-repair.md
d35d9017 new/integration/report-08/03-carrier.md
ce65596c new/integration/report-08/10-commitment.md
0dd690e6 new/relational-origin/REPORT-08.md
REFS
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
exec bash new/observer-composition/relative/offline.sh
RUN
chmod +x "$root/REPLAY.sh"
cat >"$root/README.txt" <<'README'
The nonreal comparison | Obelisk, Report 47
From new/observer-composition open relative/ATLAS.md, REPORT-47.md or relative/index.html.
Open relative/seam.html for the 64 histories. Nine plates are in relative/evidence/plates.pdf and seam.pdf.

Use bash REPLAY.sh from this unzipped directory on Linux. Extract hidden
directories too. No Git checkout or network is needed to run the checks.
The twelve literal programs are in complete-native/. Supply Lean 4.36.0, Rust/Cargo 1.90, g++ with C++20, a linker, Bash, GNU coreutils, grep,
awk, Python 3 with SymPy 1.14, Playwright, pypdf, and Chromium at /usr/bin/chromium.
Checkout tests used Python 3.12.14 and pypdf 6.21.4.
Keep the output path printed at the start for the rebuilt results.
The archive includes pinned Rust sources and locked dependencies, including
the repository replacement core. No historical v8 implementation is assumed.
See SOURCE.txt, peer-texts/ and new/observer-composition/relative/pins.tsv.
The replay covers Report 47 and the specified upstream components.
The earlier reports and their saved evidence are included for context.
Historical external links and pre-existing research archives are not mirrored.
README
unzip -q "$root/new/observer-composition/relative/complete-native.zip" -d "$root/complete-native"
(cd "$root" && find . -type f ! -path ./MANIFEST.sha256 -print0 | LC_ALL=C sort -z | xargs -0 sha256sum > MANIFEST.sha256)
(cd "$tmp" && zip -q -r "$out" obelisk-cross-term)
unzip -tq "$out"
sha256sum "$out"
