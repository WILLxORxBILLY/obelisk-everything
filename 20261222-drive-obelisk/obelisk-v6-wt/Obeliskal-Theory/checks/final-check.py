"""Validate local source inventory, exact report links, PDFs, compressed groups and visual exports."""
from pathlib import Path
import re,json,base64,gzip,hashlib,csv,os,struct,zipfile
from pypdf import PdfReader
os.chdir(Path(__file__).resolve().parent.parent)
def rows(fn):
 with open(fn,encoding='utf8',newline='') as f: return list(csv.reader(f,delimiter='\t'))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
for f,count in [('sources/messages.tsv',3333),('sources/segments.tsv',208),('sources/threads.tsv',203),('sources/turns.tsv',972),('sources/formulas.tsv',85734),('sources/tools.tsv',38485),('sources/lean-declarations.tsv',54474),('sources/artifacts.tsv',22957),('sources/wall.tsv',10990),('checks/theorems.tsv',254),('checks/Bisector/delta.tsv',14)]:
 assert len(rows(f))==count+1,f
for f in ['checks/General','checks/SensorProof','checks/block','checks/extended','checks/diagnostic','checks/Loop','checks/Coordinates','checks/Orientation']:
 for ln in Path(f,'SHA256SUMS').read_text().splitlines():
  digest,path=ln.split('  ',1);assert sha(Path(f,path))==digest,(f,path)
print('All individual proof-package manifests match.')
for p in ['checks/Bisector/ci.json','checks/ci.json']:
 data=json.load(open(p));L=[x for i,x in data['kernel_log_extract']]
 assert all(j['conclusion']=='success' for j in data['jobs'])
 assert any(x.endswith(data['commit_sha']) for x in L)
 assert any('Lean default kernel accepts the solution' in x for x in L)
 assert any(x.endswith('Uses axioms: propext, Quot.sound, Classical.choice') for x in L)
print('CI acceptance, commit and standard axioms for both repository snapshots.')
assert Path("checks/Bisector/kernel.log").read_text().splitlines()==[
 "PASS ObeliskV6.Analysis.Information.MemoryBisectorCone 11 6",
 "PASS ObeliskV6.Analysis.Information.MemoryBisectorEdge 10 8"]
assert "14 matching additional reports" in Path("checks/Bisector/comparison.log").read_text()
bc=Path("checks/Bisector/replay.log").read_text()
for dig,name in re.findall(r"(?m)^([a-f0-9]{64})  (.+[.]lean)$",bc):
 assert sha(Path("checks/Bisector",name))==dig
assert bc.count("depends on axioms:")==14
print('Supplemental guard reports, exact comparisons and both local kernel replays present.')
plan=json.load(open('checks/plan.json'));assert len(plan)==460
for p,d in plan.items():assert sha(Path('checks/input',p))==d['sha256'],p
print('460 replay inputs match the pinned source SHA-256 digests.')
h={r[1]:r[4] for r in rows('sources/BM/members.tsv')[1:]};assert len(h)==3862
for p,n in [('formulas',8107),('statements',292),('reports',19)]:
 sub=rows('sources/BM/'+p+'.tsv')[1:];assert len(sub)==n
 for row in sub:assert h[row[1]]==row[2 if p=='reports' else -1]
print('3,862 archive signatures agree with the locator tables.')
build=Path('checks/sourcebook-build.log').read_text()
groups=re.findall(r'^(\w+) (\d+) (\d+)$',build,re.M)
assert len(groups)==32 and sum(int(n) for k,n,z in groups)==311623
data=Path('Sourcebook.html').read_text()
for k,n,z in groups:
 hit=re.search('id="d-'+k+'">([A-Za-z0-9+/=]+)</script>',data);assert hit,k
 assert len(hit[1])==int(z)
 recs=json.loads(gzip.decompress(base64.b64decode(hit[1])));assert len(recs)==int(n)
print('All 311,623 rows across 32 source collections decompressed.')
for p,k in [('Otherness',36),('Collected',100)]:
 pdf=PdfReader('output/pdf/'+p+'.pdf')
 assert len(pdf.pages)==k
 print(p,k,'pages and',len(pdf.named_destinations),'named destinations')
assert 'Verified 249 internal link destinations' in Path('checks/bind.log').read_text()
for n in [str(i).zfill(2) for i in range(1,18)]+['Loop']:
 hdr=Path('plates/8K',n+'.png').read_bytes()[:24];assert struct.unpack('>II',hdr[16:24])==(8192,5734)
 svg=Path('plates/vector',n+'.svg').read_text();assert 'NaN' not in svg and 'width="8192"' in svg
print('All 18 vector images and 8K plates match the expected dimensions.')
for fn in ['reader.log','sourcebook-test.log','test-package.log','statement-audit.log','edition.log','threshold.log','loop.log','bearing.log','exports.log']:
 log=Path('checks',fn).read_text()
 assert 'PASS' in log or log.strip().endswith('Errors []'),fn
print('All offline tests passed.')
for f in ['Verification.html','Verification.md','README.md','Read.html','Companion.html','Otherness.tex']:
 s=Path(f).read_text()
 assert 'KERNEL_REPORT' not in s and '311,605' not in s,f
print('PASS')
