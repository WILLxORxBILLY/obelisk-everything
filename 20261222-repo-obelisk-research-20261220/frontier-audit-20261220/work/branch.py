import csv,hashlib,json,pathlib,base64,subprocess
P=pathlib.Path
base=P.home()/'ArkenOS/obelisk-v7-ship'
src=P('work/branch');src.mkdir(exist_ok=True)
tree=[l.strip().split('\t') for l in open('work/fulltree.tsv')]
idx={x['path']:'BR%02d'%(i+1) for i,x in enumerate(json.load(open('../obelisk-paper-discovery-20261220/branch-papers.json')))}
def sha(z):return hashlib.sha1(b'blob '+str(len(z)).encode()+b'\0'+z).hexdigest()
with open('BranchChecks.csv','w') as f:
 w=csv.writer(f);w.writerow(['entry','path','expected git blob','base comparison','bytes','verified','local branch source'])
 for h,s in tree:
  if not (s.startswith('papers/') and s.endswith('.tex')):continue
  orig=base/s; data=orig.read_bytes() if orig.exists() else b''
  same=sha(data)==h
  p=src/s
  if not same:
   p.parent.mkdir(exist_ok=True,parents=True);q=P('work')/('Forks-'+p.name)
   if q.exists() and sha(q.read_bytes())==h:p=q
   if not p.exists():
    r=subprocess.run(['gh','api','repos/WILLxORxBILLY/obelisk-v7-ship/git/blobs/'+h],stdout=subprocess.PIPE)
    if r.returncode==0:
     b=base64.b64decode(json.loads(r.stdout)['content'])
     if sha(b)==h:p.write_bytes(b)
  else:p=orig
  w.writerow([idx.get(s,''),s,h,'same' if same else ('changed' if orig.exists() else 'new path'),len(p.read_bytes()) if p.exists() else '',p.exists() and sha(p.read_bytes())==h,p.resolve().as_uri()]);f.flush()
