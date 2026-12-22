"""Bind every local theorem name to its source line, digest, compiler output and proof pass."""
import collections,hashlib,re,csv,os,json
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
logs={'fresh':('fresh/check.log',95),'block':('block-run.log',40),'SensorProof':('SensorProof/replay.log',48),'General':('general-run.log',36),'Loop':('Loop/replay.log',18),'Coordinates':('Coordinates/replay.log',7),'Orientation':('Orientation/replay.log',10)}
reports=[]
def digest(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
for dirname,(source,count) in logs.items():
 log=Path(source).read_text()
 assert ('PASS' in log or log.strip().endswith('Passed: BlockDeletion, Carrier, Link, Profiles, Probe')) and 'sorryAx' not in log and 'error:' not in log and 'warning:' not in log,source
 pool=collections.defaultdict(list)
 for i,line in enumerate(log.splitlines(),1):
  match=re.fullmatch(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",line)
  if not match:continue
  ax=set((match[2] or '').replace(',',' ').split())
  assert ax<={'propext','Classical.choice','Quot.sound'},(source,i,ax)
  pool[match[1].rsplit('.',1)[-1]].append((i,match[1],','.join(sorted(ax))))
 n=0
 for p in sorted(Path(dirname).glob('*.lean')):
  text=p.read_text()
  assert not re.search(r'\b(?:sorry|admit|native_decide|unsafe|extern|axiom|implemented_by|ofReduceBool)\b',text),p
  for k,m in enumerate(text.splitlines(),1):
   d=re.search(r'^(?:private )?theorem\s+([^\s(:]+)',m)
   if not d:continue
   name=d[1]
   choices=pool[name]
   if dirname=='fresh':
    checked={name for fname,name,_,_ in csv.reader(open('fresh/reports.tsv'),delimiter='\t') if fname==p.name}
    choices=[e for e in choices if e[1] in checked]
   if dirname=='block':
    choices=[e for e in choices if '#print axioms '+e[1] in text]
   assert choices,(p,k,name)
   assert len({(e[1],e[2]) for e in choices})==1,(p,k,name,choices)
   i,key,ax=choices[0]
   reports.append((str(p),k,key,ax,source,i,digest(p)))
   n+=1
 assert n==count,(dirname,n,count)
 print(dirname,n,'reported local theorems')
assert len(reports)==254 and len({r[2] for r in reports})==len(reports)
with open('theorems.tsv','w',newline='') as out:
 t=csv.writer(out,delimiter='\t');t.writerow('source line declaration axioms log log_line sha256'.split());t.writerows(reports)
modules=[Path(k).stem for k in sorted({r[0] for r in reports})]
assert len(modules)==27
for line in Path('threshold.log').read_text().splitlines():
 if line.endswith('.lean'):
  val,p=line.split()
  assert val==digest(Path('General')/p)
  modules.remove(Path(p).stem)
assert Path('threshold.log').read_text().strip().endswith('PASS')
total=0;thms=0
for f in ['paper.log','Coordinates/replay.log','Orientation/replay.log']:
 content=Path(f).read_text()
 assert content.strip().endswith('PASS')
 for m,a,b in re.findall(r'^PASS (\w+) (\d+) (\d+)$',content,re.M):
  modules.remove(m);total+=int(a);thms+=int(b)
assert not modules,modules
print(total,'declarations including',thms,'theorem entries above imports, plus 5 threshold files replayed from an empty kernel')
print(collections.Counter(row[3] for row in reports))
print('PASS')
