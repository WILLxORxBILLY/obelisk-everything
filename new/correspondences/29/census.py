"""Read all Git objects in the selected source tree. Static inventory, no source execution."""
from pathlib import Path
from collections import Counter,defaultdict
from hashlib import sha256,sha1
import json,sys,subprocess as sp,re,tempfile
root=Path(sys.argv[1])
main='9924a353b78b2920c20fdf585ae0e302d6206451'
mit='2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474'
def git(*args):return sp.check_output(['git','-C',str(root),*args])
paths=[]
for row in git('ls-tree','-rz',main).split(b'\0'):
    if not row:continue
    meta,p=row.split(b'\t',1)
    mode,kind,h=meta.decode().split()
    assert kind=='blob',p
    paths.append((p.decode(),h))
print('pin',main,'tree',git('rev-parse',main+'^{tree}').decode().strip())
print('compared to',mit,git('diff','--name-status',mit,main).decode().strip())
lean={p[:-5].replace('/','.') for p,h in paths if p.endswith('.lean')}
G={};stats={};heads={};extra=[];digest=sha256();other=Counter();flags=defaultdict(list);files={}
pattern=re.compile(rb'(?m)^[ \t]*(?:(?:public|private|meta|all)\s+)*import\s+(?:all\s+)?([^\s;]+)')
tokens=re.compile(rb'\b(?:sorryAx|sorry|admit|axiom|unsafe|implemented_by|native_decide|run_tac|run_cmd|extern|noncomputable)\b')
with tempfile.TemporaryFile()as inp:
    inp.writelines((h+'\n').encode()for p,h in paths)
    inp.seek(0)
    pr=sp.Popen(['git','-C',str(root),'cat-file','--batch'],stdin=inp,stdout=sp.PIPE)
    for p,h in paths:
        a,b,n=pr.stdout.readline().split()
        assert a.decode()==h and b==b'blob'
        raw=pr.stdout.read(int(n))
        assert pr.stdout.read(1)==b'\n'
        assert sha1(b'blob '+n+b'\0'+raw).hexdigest()==h
        digest.update(p.encode()+b'\0'+sha256(raw).digest())
        if p in ('Challenge.lean','comparator.json','lean-toolchain','lakefile.toml','lake-manifest.json'):files[p]=raw
        if not p.endswith('.lean'):
            extra.append(p);continue
        m=p[:-5].replace('/','.')
        raw.decode('utf-8')
        deps={d.decode()for d in pattern.findall(raw)}
        if m in ("Results.Main","Results.Beyond","Results.Definitions","Challenge"):
            src=raw.decode()
            if m=="Challenge":src=src.split("namespace Results\n",1)[1]
            heads[m]={key:" ".join(typ.split())for key,typ in re.findall(r"(?ms)^theorem (\w+) :(.*?) :=",src)}
        G[m]=deps&lean
        other.update(deps-lean)
        stats[m]=len(raw),raw.count(b'\n'),raw.count(b'\n')+int(not raw.endswith(b'\n'))
        for hit,c in Counter(tokens.findall(raw)).items():flags[hit.decode()].append((m,c))
    assert pr.wait()==0
print('manifest SHA256',digest.hexdigest(),'paths',len(paths),'lean',len(lean),'other',extra[:40])
for f in sorted(files):print(f,sha256(files[f]).hexdigest())
print('toolchain',files['lean-toolchain'].decode().strip())
names=json.loads(files['comparator.json'])['theorem_names']
print('target names',len(names),'unique',len(set(names)),'named Results',sum(s.startswith('Results.') for s in names))
print('challenge Results theorem headers',len(re.findall(rb'(?m)^theorem ',files["Challenge.lean"].split(b'namespace Results\n',1)[-1])))
def reach(start):
    seen=set();work=[start]
    while work:
        k=work.pop()
        if k in seen:continue
        seen.add(k);work.extend(G[k])
    return seen
cone=reach('Results.All')
def row(k,group):
    print(k,len(group),*(sum(stats[i][j] for i in group)for j in range(3)))
print('group files bytes newlines lines')
row('all',lean);row('Results.All',cone);row('outside',lean-cone)
for k in sorted(set(m.split('.')[0] for m in lean)):
    row(k,{i for i in lean if i.split('.')[0]==k})
print('outside sample',sorted(lean-cone)[:12])
print('internal import edges',sum(map(len,G.values())),'external',sorted(other.items(),key=lambda x:(-x[1],x[0]))[:15])
print('raw token occurrences (including comments and strings), challenge and solution closure')
for t,hits in sorted(flags.items()):
    print(t,sum(n for m,n in hits if m=='Challenge'),sum(n for m,n in hits if m in cone),sum(n for m,n in hits if m not in cone and m!='Challenge'))
    if t in ('sorry','sorryAx','admit','axiom'):print('sample',sorted(m for m,_ in hits if m in cone)[:6])
print('direct import cones, overlaps allowed')
for m in sorted(G['Results.All']):row(m,reach(m))

done={k:v for m in heads if m!='Challenge'for k,v in heads[m].items()}
for name in names:
    if name.startswith('Results.'):
        k=name.split('.')[1]
        print('header',k,'text matches' if heads['Challenge'].get(k) and heads['Challenge'][k]==done.get(k) else 'inspect')
