"""Archive the committed strand, F sources and both exact native trees."""
import hashlib
from pathlib import Path
import subprocess
import sys
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
root = Path(__file__).resolve().parents[3]
path = Path(sys.argv[1]).resolve()

def git(*args):
    return subprocess.check_output(['git',*args],cwd=root)

def txt(*args):
    return git(*args).decode().strip()

tip = txt('rev-parse','HEAD')
base = 'd92abba426b55635cc47e15e88d22c280556e9bf'
src = '1-obl-language/20261222-repo-obelisk-obl-foundations'
stand = 'obl-20261223/obl/obelisk-core-stand-in'
rust = src+'/fundamental-9d56c052/rust'
assert txt('rev-parse',base+':'+rust)=='fb4005dcd47245e9395014c049f1dfdba70d6698'
assert txt('rev-parse',base+':'+stand)=='d3fa6b7f50383c662c439463be8903eea9ac8aa5'
files = {}
def collect(tree,pre='',paths=()):
    for row in git('ls-tree','-r',tree,'--',*paths).decode().splitlines():
        meta,name = row.split('\t',1)
        mode,kind,oid = meta.split()
        assert kind=='blob' and mode in ('100644','100755')
        data = git('cat-file','blob',oid)
        assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()==oid
        if tree==tip:
            assert (root/name).read_bytes()==data
        files[pre+name] = data

collect(tip,paths=('new/relational-origin',src+'/sources/spec'))
dictionary = src+'/fundamental-9d56c052/DICTIONARY.md'
files[dictionary] = git('show',base+':'+dictionary)
collect(base+':'+rust,'native/w/fundamental/rust/')
collect(base+':'+stand,'native/obelisk-v8/rust/crates/obelisk-core/')
files['START.md'] = f"""# Obelisk · Where the sign lives

[**Where the sign lives**](new/relational-origin/HOLONOMY.md) · [Interactive atlas](new/relational-origin/holonomy.html) · [95 · The pentagon](new/relational-origin/REPORT-95.md) · [96 · The moving marker](new/relational-origin/REPORT-96.md) · [97 · Local selection](new/relational-origin/REPORT-97.md) · [Handoff](new/relational-origin/HANDOFF-97.md)

[**Can the relationship assign the roles?**](new/relational-origin/BEARING.md) · [Interactive atlas](new/relational-origin/bearing.html) · [92 · Charge](new/relational-origin/REPORT-92.md) · [93 · Transport](new/relational-origin/REPORT-93.md) · [94 · Anonymous service](new/relational-origin/REPORT-94.md) · [Handoff](new/relational-origin/HANDOFF-94.md)

[**Two moving residents**](new/relational-origin/INTERLOCK.md) · [Interactive lab](new/relational-origin/interlock.html) · [89 · Forced motion](new/relational-origin/REPORT-89.md) · [90 · Safe reads](new/relational-origin/REPORT-90.md) · [91 · Return geometry](new/relational-origin/REPORT-91.md) · [Handoff](new/relational-origin/HANDOFF-91.md)

[Reports 87–88 and verification](new/relational-origin/OVERLAP.md) · [Laboratory](new/relational-origin/overlap.html) · [Structural theorem](new/relational-origin/REPORT-87.md) · [Price](new/relational-origin/REPORT-88.md) · [Handoff](new/relational-origin/HANDOFF-88.md)

[Reports 85–86 and verification](new/relational-origin/ONSET.md) · [Offline experiments](new/relational-origin/onset.html) · [Recurrent support](new/relational-origin/REPORT-85.md) · [Selection theorem](new/relational-origin/REPORT-86.md)

[Reports 82–84 and verification](new/relational-origin/CONTACT.md) · [Offline laboratory](new/relational-origin/contact.html) · [Network](new/relational-origin/REPORT-82.md) · [Boolean compiler](new/relational-origin/REPORT-83.md) · [Signed relay and guard](new/relational-origin/REPORT-84.md)

[Reports 80–81 and verification](new/relational-origin/RESIDUAL.md) · [Interactive experiment](new/relational-origin/residual.html) · [Exact memory](new/relational-origin/REPORT-80.md) · [Two-factor theorem](new/relational-origin/REPORT-81.md)

[Reports 78–79 and verification](new/relational-origin/REFUSAL.md) · [Interactive laboratory](new/relational-origin/refusal.html) · [Exact local criterion](new/relational-origin/REPORT-78.md) · [Gate costs](new/relational-origin/REPORT-79.md)

[Reports 76–77 and verification](new/relational-origin/CUSTODY.md) · [3D atlas](new/relational-origin/custody.html) · [Eight plates](new/relational-origin/evidence/cu-plates.pdf) · [CAD models](new/relational-origin/evidence/cu-CAD.zip) · [Reuse](new/relational-origin/REPORT-76.md) · [Exact inputs](new/relational-origin/REPORT-77.md)

[Reports 74–75 and verification](new/relational-origin/PASSAGE.md) · [Interactive atlas](new/relational-origin/passage.html) · [Otherness and reuse](new/relational-origin/REPORT-74.md) · [Signed pathways](new/relational-origin/REPORT-75.md)

[Reports 71–73 and proof ledger](new/relational-origin/SUCCESSION.md) · [Interactive experiment](new/relational-origin/succession.html) · [Joint transfer](new/relational-origin/REPORT-71.md) · [Composition](new/relational-origin/REPORT-72.md) · [Original-eight deployment](new/relational-origin/REPORT-73.md)

[Reports 67–70, proof ledger and checks](new/relational-origin/LIVE.md) · [Interactive gate](new/relational-origin/live.html) · [Odd crossing](new/relational-origin/REPORT-67.md) · [Signed discharge](new/relational-origin/REPORT-70.md)

[Reports 62–66, proof ledger and checks](new/relational-origin/ENABLE.md) · [Interactive experiments](new/relational-origin/enable.html) · [Occurrence](new/relational-origin/REPORT-63.md) · [Reversible pulse](new/relational-origin/REPORT-65.md)

[Reports 58–61 and checks](new/relational-origin/NEXT-ACT.md) · [Interactive local decisions](new/relational-origin/next.html) · [Sharp ten-act theorem](new/relational-origin/REPORT-58.md)

[Reports 54–57 and checks](new/relational-origin/MARKED.md) · [Interactive incidence atlas](new/relational-origin/mark.html) · [Refinement proof](new/relational-origin/REPORT-56.md)

[Reports 50–53 and checks](new/relational-origin/PULSE.md) · [Interactive per-call atlas](new/relational-origin/pulse.html) · [Rooted product](new/relational-origin/REPORT-50.md)

[Reports 47–49 and checks](new/relational-origin/RESIDENT.md) · [Interactive contact tests](new/relational-origin/resident.html) · [Three-turn proof](new/relational-origin/REPORT-48.md)

[Reports 44–46 and checks](new/relational-origin/APERTURE.md) · [Animated trajectories](new/relational-origin/aperture.html) · [Shared native fixture](new/relational-origin/aperture/README.md)

[Reports 42–43 and checks](new/relational-origin/SERVICE.md) · [Interactive trajectories](new/relational-origin/service.html)

[Reports 40–41 and checks](new/relational-origin/TOPOLOGY.md) · [Interactive traversal](new/relational-origin/topology.html)

[Reports 38–39 and checks](new/relational-origin/CAUSAL.md) · [Interactive causal atlas](new/relational-origin/causal.html)

[Reports 35–37 and checks](new/relational-origin/ENACTMENT.md) · [Five interactive experiments](new/relational-origin/enact.html)

[Reports 31–34 and checks](new/relational-origin/PARTITION.md) · [Interactive laboratory](new/relational-origin/partition.html)

[Reports 27–30 and checks](new/relational-origin/SILENCE.md) · [Interactive experiment](new/relational-origin/silence.html)

[Reports 24–26 and checks](new/relational-origin/JUNCTION.md) · [Interactive laboratory](new/relational-origin/junction.html)

[Repetition and persistence](new/relational-origin/PERSISTENCE.md) · [Boundary explorer](new/relational-origin/boundary.html) · [Reports 18–22](new/relational-origin/README.md)

[Earlier explorer](new/relational-origin/arrow.html) · [Report 15](new/relational-origin/REPORT-15.md) · [Report 16](new/relational-origin/REPORT-16.md) · [Report 17](new/relational-origin/REPORT-17.md)

Extract the archive first. Open `new/relational-origin/holonomy.html` in a browser. The numbered reports, source specifications, proofs, static plates and tests are included. Relative links to work on other branches require access to those branches.

Snapshot `{tip}` of `new/relational-origin` and the F specifications. The collected Rust interpreter and the core stand-in are from `{base}`. The two trees have been laid out for their relative Cargo dependency. To build the native interpreter without Git, start in the extracted folder with Rust and Cargo 1.90, Python 3.12 and **Lean 4.15.0** for the Lincoln imports. Set `LEAN415` to its absolute executable path if needed. Run

```sh
(cd native/w/fundamental/rust && cargo build --locked --release)
export B="$PWD/native/w/fundamental/rust/target/release/obelisk-lang"
cd new/relational-origin
bash holonomy/replay.sh --visual
# Optional previous checkpoint
bash bearing/replay.sh --visual
bash interlock/replay.sh --visual   # C++17 compiler required
# For the previous overlapping rings run bash overlap/replay.sh --visual
# For the previous ring tests run bash onset/replay.sh --visual
# For the previous contact tests run bash contact/replay.sh --visual
# For the two-factor tests run bash residual/replay.sh --visual
# For the refusal tests run bash refusal/replay.sh --visual
# For witness protection run bash custody/replay.sh --visual
# For the working paths run bash passage/replay.sh --visual
# For previous joint tests run bash succession/replay.sh --visual
# For the previous live tests run bash live/replay.sh --visual
# For the preceding square checks run bash enable/replay.sh --visual
# For the previous selection checks run bash next/replay.sh --visual
# For the marked comparison checks run bash mark/replay.sh --visual
# For the earlier per-call checks run bash pulse/replay.sh --visual
# For the preceding stable-route tests run bash resident/replay.sh --visual
# For the preceding omission and selection work run bash aperture/replay.sh --visual
# For service and PairFold feedback run bash obligation/replay.sh --visual
# For the preceding topological work run bash topology/replay.sh --visual
# For the preceding causal reports run bash causal/replay.sh --visual
# For the preceding enactment reports run bash enact/replay.sh --visual
# For the preceding experiments run bash partition/replay.sh --visual
# For the earlier Lincoln checks, also run bash silence/replay.sh
```

The earlier resident packet replay uses Node 24. Omit --visual if Playwright and Chromium are unavailable. Cargo needs the locked crates locally or network access on first build. Follow [CHECKS](new/relational-origin/CHECKS.md) from there, skipping the Git-only native build and bundle commands. The other numbered strands may require a different Lean version. The interactive file itself needs no build. The visual tests require Chromium and Python Playwright.
""".encode()
with ZipFile(path,'x') as z:
    for name,data in sorted(files.items()):
        zi = ZipInfo(name)
        zi.external_attr = 0o100644 << 16
        z.writestr(zi,data,compress_type=ZIP_DEFLATED,compresslevel=9)
with ZipFile(path) as z:
    assert z.testzip() is None and set(z.namelist())==set(files)
    for name,data in files.items():
        assert z.read(name)==data
print(tip,len(files),'files',path.stat().st_size,'bytes',hashlib.sha256(path.read_bytes()).hexdigest())
