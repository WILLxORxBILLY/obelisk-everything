"""Independently traverse checked branch modules through the edition's axiom collector."""
import os,json,subprocess,hashlib,csv,sys
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
lib=Path(os.environ.get('V6',Path.home()/'Developer/obelisk-v6'))
w=Path(os.environ['BRANCH_CACHE']);env=dict(os.environ,LEAN_PATH=':'.join(map(str,[w,lib/'.lake/build/lib/lean',*sorted(lib.glob('.lake/packages/*/.lake/build/lib/lean'))])))
cmd=['lean','-j1','-DwarningAsError=true']
subprocess.run([*cmd,'--root=..','-o',w/'ObeliskAuditEntries.olean','../ObeliskAuditEntries.lean'],env=env,check=True)
paths={Path(d['path']).stem:Path(d['path'].replace('core/','')) for d in csv.DictReader(open('files.tsv'),delimiter='\t')}
names=['.'.join(p.with_suffix('').parts) for k,p in paths.items() if (w/p.with_suffix('.olean')).exists()]
src=Path('../collect.lean.in').read_text().replace('Name.mkSimple modStr','modStr.toName').replace('-- INSERT_IMPORTS','\n'.join('import '+n for n in names))
for m in ['-- INSERT_MODULES','-- INSERT_TARGETS']:src=src.replace(m,json.dumps(names)[1:-1])
(w/'BranchReports.lean').write_text(src)
r=subprocess.run([*cmd,w/'BranchReports.lean'],env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
Path('axiom.log').write_text(r.stdout.replace(str(w),'CACHE'))
if r.returncode:print(r.stdout[-900:]);sys.exit(1)
entries=[json.loads(s[4:]) for s in r.stdout.splitlines() if s.startswith('AXS!')]
with open('declarations.tsv','w') as f:
 t=csv.writer(f,delimiter='\t');t.writerow(['module','declaration','kind','axioms'])
 for a,b,c,d,e in entries:
  assert set(b+c+d)<={'Classical.choice','propext','Quot.sound'} and a[2]!='axiom'
  t.writerow([*a[:3],','.join(sorted(c))])
print('PASS',len(names),'branch modules',len(entries),'constants',sum(a[0][2]=='theorem' for a in entries),'theorem records')
