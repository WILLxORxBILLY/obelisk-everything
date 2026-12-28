"""A local, portable reader with selected replayable proof packages. Excludes the session archive."""
import os, zipfile, hashlib, re, json, urllib.parse as url
from pathlib import Path
os.chdir(Path(__file__).resolve().parent.parent)
def sha(b):return hashlib.sha256(b).hexdigest()
files={}
def add(p):
 p=Path(p);name=p.as_posix()
 assert '..' not in p.parts and not p.is_absolute()
 if p.name.startswith('.') or p.suffix in ('.olean','.pyc') or not p.is_file():return
 b=p.read_bytes()
 if p.suffix in ('.html','.md','.log','.sh','.py','.tsv','.lean','.txt','.cjs','.json'):
  t=b.decode()
  if p.suffix=='.sh':
   t=t.replace('/Users/will/Developer/','$HOME/Developer/')
  else:
   t=t.replace('/Users/will/Developer/obelisk-v6-wt/Obeliskal-Theory/checks/fresh/', './fresh/')
  if p.name=='Read.html':
   t=re.sub(r'<nav>.*?</nav>','<nav><a href="Atlas.html">Atlas</a><a href="Loop.html">Phase</a><a href="Bearing.html">Light</a><a href="Verifier.html">Verifier</a></nav>',t)
   t=re.sub(r'<div class="entry"><div class="num">0[45]</div>.*?</p></div>\s*','',t)
   t=t.replace('>06</div>','>04</div>').replace('>07</div>','>05</div>').replace('>08</div>','>06</div>')
   t=t.replace('<a href="Verification.html">Verification scope</a>','<a href="START.txt">Proof guide</a>')
   t=t.replace('<a href="output/Obeliskal-Reader.zip">Offline reader and proof kit</a>','<a href="START.txt">Reader and proof kit</a>')
   t=t.replace('The research catalogue is for local use. Some references lead to original session files or online papers. The book, interactive plates, essays and catalogue work offline.', 'This portable edition includes the experiments and the proof kit. The original session catalogue and research notes remain in the full local edition.')
  t=t.replace('Companion.html#Joins','output/pdf/Otherness.pdf#page=34')
  if p.name=='Bearing.html':
   t=re.sub('<p>The common algebra .*?</p>','<p>Read the <a href="checks/SensorProof/README.md">sensor proof</a> and the <a href="output/pdf/Otherness.pdf#page=30">connection to entropy</a>. This model leaves the cellular mechanism open.</p>',t)
  t=t.replace('/Users/will/Developer/','~/Developer/')
  b=t.encode()
 files[name]=b
for x in ('Read.html Theorems.html Atlas.html Bearing.html Loop.html Verifier.html Otherness.tex output/pdf/Otherness.pdf output/pdf/Collected.pdf output/prior/Atlas.pdf output/prior/Exchange-and-Reconstruction.pdf').split():add(x)
for p in Path('plates').rglob('*'):add(p)
for d in ('fresh','block','General','SensorProof','Orientation','Loop','Coordinates'):
 for p in (Path('checks')/d).glob('*'):
  if p.is_file() and p.name!='SHA256SUMS':add(p)
for x in ('lean-toolchain proofbook.py theorems.tsv statement_audit.py statement-audit.log base_cases.py base_cases.log cases.json cases.py Cases.md loop.cjs loop.log loop.py edition.py edition.log paper.log paper.sh threshold.sh threshold.log extended/ReplayRepairs.lean subsets.txt verify_page.py block-run.log general-run.log check-bearing.cjs bearing.log plates.cjs plates.log export.cjs exports.log bind.py').split():add(Path('checks')/x)
plan=json.load(open('checks/plan.json'))
selection={}
for m in 'Terms Identity Origin Span Dual Split RepoBridge Cohen'.split():
 key=next(h for h in plan if h.endswith('/'+m+'.lean'))
 path='checks/input/'+key
 add(path);assert sha(files[path])==plan[key]['sha256']
 selection[key]={k:v for k,v in plan[key].items() if k in ['sha256','deps']}
assert all(dep in selection for x in selection.values() for dep in x['deps'])
files['checks/plan.json']=(json.dumps(selection,indent=1)+'\n').encode()
files['START.txt']='''THE OBELISKAL THEORY OF OTHERNESS
A general theory of special otherness    /    Obelisk v6    /    12 December 2026

Extract the complete folder and open Read.html. Everything needed for reading
and interactive use is local. The links to scientific papers require the web.

The new volume is output/pdf/Otherness.pdf. The collected edition adds the
prior Formula Atlas and Exchange and Reconstruction. Start at page 3, try
Atlas.html#4, and end with the exact threshold on pages 34 and 35.
Loop.html and Bearing.html compare the quantum and biological examples.
For print, use the PDF or the vector drawings. The 8K exports are PNGs.

THE PROOF KIT

Use a copy to repeat checks, as they may regenerate reports. From this folder,
Python 3 checks the 44 models and the integer data. The shipped compiler log
is the reference for the first pass.

    python3 checks/base_cases.py
    python3 checks/cases.py
    python3 checks/edition.py

Lean 4.36.0 and Python 3 suffice for the arbitrary subset theorem. Read
checks/General/README.md. The second command starts from the empty kernel.

    bash checks/General/replay.sh
    bash checks/threshold.sh

The rest of the Lean proofs rely on a built Obelisk v6 checkout at
b52ee00427ee9f7ac1e694f1b616ac3aac4450c8 with its Mathlib dependencies.
Use the pinned Lean toolchain. Define V6 as the absolute path of the checkout.

    export V6="$HOME/Developer/obelisk-v6"
    bash checks/fresh/run.sh > checks/fresh/check.log
    python3 checks/edition.py
    bash checks/block/check.sh "$V6"
    bash checks/SensorProof/replay.sh "$V6"
    bash checks/paper.sh
    bash checks/Coordinates/run.sh
    bash checks/Orientation/run.sh
    python3 checks/statement_audit.py

See the packages' own README files for hypotheses and scope. The eight
dependencies in checks/input are the ones used by the new core proofs.
The catalogue, session excerpts, companion, local history and full audit
are confined to the original research edition. References to those items
and other workspace sources in the books still refer to the original edition.
Logs have local paths shortened. File digests here belong to this package.

To verify on macOS from the extracted folder use

    shasum -a 256 -c SHA256SUMS
'''.encode()
def manifest(prefix):
 return ''.join(sha(b)+'  '+p[len(prefix):]+'\n' for p,b in sorted(files.items()) if p.startswith(prefix)).encode()
for d in ('General','SensorProof','block','Loop','Orientation','Coordinates'):
 pre='checks/'+d+'/'
 if any(p.startswith(pre) for p in files):files[pre+'SHA256SUMS']=manifest(pre)
for name,b in files.items():
 if name.endswith('.html'):
  for href in re.findall(r'(?:href|src)="(.*?)"',b.decode()):
   u=url.urlparse(href)
   if u.scheme in ('http','https','data') or not u.path:continue
   assert u.path in files or any(x.startswith(u.path.rstrip('/')+'/') for x in files),(name,u.path)
 assert b'/Users/will/' not in b,(name,'local path')
 assert b'KERNEL_REPORT' not in b
files['SHA256SUMS']=manifest('')
path=Path('output/Obeliskal-Reader.zip')
folder='Obeliskal-Reader/'
with zipfile.ZipFile(path,'w') as z:
 for p,b in sorted(files.items()):
  info=zipfile.ZipInfo(folder+p,(2026,12,12,19,4,18))
  info.external_attr=(0o100755 if p.endswith('.sh') else 0o100644)<<16
  z.writestr(info,b,compress_type=zipfile.ZIP_DEFLATED,compresslevel=6)
with zipfile.ZipFile(path) as z:
 assert z.testzip() is None
 for p,b in files.items():assert z.read(folder+p)==b
print(path,len(files),'entries',path.stat().st_size,'bytes',sha(path.read_bytes()),'PASS')
