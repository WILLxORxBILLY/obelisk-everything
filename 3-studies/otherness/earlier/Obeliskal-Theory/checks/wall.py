from pathlib import Path
import csv,subprocess,os,re,collections,tempfile,hashlib
out=Path(__file__).resolve().parent
os.chdir(out)
repo=Path(os.environ.get('V6',Path.home()/'Developer/obelisk-v6'))
os.environ['LEAN_PATH']=':'.join(map(str,[repo/'.lake/build/lib/lean',*sorted(repo.glob('.lake/packages/*/.lake/build/lib/lean'))]))
rows=list(csv.DictReader(open('../sources/wall.tsv'),delimiter='\t'))
names=[r['fully_qualified_name'] for r in rows]
assert len(set(names))==len(names)==10990
with tempfile.TemporaryDirectory() as tmp:
 p=Path(tmp)/'WallCheck.lean'
 p.write_text('import Obelisk\nimport ObeliskV6\n'+''.join('#print axioms '+n+'\n' for n in names))
 with open('wall.log','w') as dest:
  ret=subprocess.run(['lean','-j1','-DwarningAsError=true',p],stdout=dest,stderr=subprocess.STDOUT)
log=Path('wall.log').read_text().replace('\n',' ')
a=dict(re.findall(r"'([^ ]+?)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",log))
a={k:' '.join(v.split()) for k,v in a.items()}
bad={k:v for k,v in a.items() if v and set(v.split(', '))-{'propext','Classical.choice','Quot.sound'}}
missing=set(names)-set(a);changed=[]
for r in rows:
 n=r['fully_qualified_name'];ev=r['evidence_as_printed']
 if n in a and set(re.findall('propext|Classical.choice|Quot.sound',ev))!=set(v for v in a[n].split(', ') if v):changed.append(n)
print(len(names),'expected,',len(a),'reports,',len(missing),'missing,',len(changed),'differences,',len(bad),'nonstandard')
print('Missing',sorted(missing)[:8],'changed',changed[:8], 'nonstandard',list(bad.items())[:8])
print(collections.Counter(a.values()))
assert ret.returncode==0 and not missing and not bad and not changed
