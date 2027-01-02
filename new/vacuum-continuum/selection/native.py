"""Historical J8 panel, actual interpreter values, replay from the observed move table."""
import sys,subprocess,json,hashlib
from pathlib import Path
from itertools import combinations
import numpy as np
assert __debug__
exe=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
J=[22,41,73,134,97,146,148,104]
W=['iXIII','iZIII','iZXII','iXIXI','iZIZI','iXZII','iIZXX','iIXZZ']
def B(x,y):
    return sum((r&y).bit_count() for i,r in enumerate(J) if x>>i&1)%2
def q(x):
    return (x.bit_count()+sum((r&x&((1<<i)-1)).bit_count() for i,r in enumerate(J) if x>>i&1))%2
seeds=[1<<i for i in range(8)]
def arr(xs):return '['+','.join(map(str,xs))+']'
book=['model Bank { port '+arr('p'+str(i) for i in seeds)+' compare = '+str([[B(i,j) for i in seeds] for j in seeds])+' }','read z = [0]']
receipts={}
def run(name,src,bad=None,save=False):
    f=out/(name+'.obl')
    f.write_text('\n'.join(src)+'\n')
    def once():
        r=subprocess.run([exe,'run',f],capture_output=True)
        assert r.returncode==(2 if bad else 0),(name,r.stderr[:350],r.stdout[:100])
        return r.stdout
    raw=once()
    assert raw==once()
    payload=json.loads(raw)['payload']
    h=hashlib.sha256(f.read_bytes()).hexdigest()
    assert payload['input']['source_sha256']==h
    data=payload['result']
    fail=[j['index'] for j in data['judgments'] if not j['satisfied']]
    assert fail==(bad or []),fail[:12]
    receipts[name]=[h,hashlib.sha256(raw).hexdigest(),len(data['judgments']),fail]
    if save:(out/(name+'.json')).write_bytes(raw)
    else:f.unlink()
    return data['values']
panel=set(seeds);tested=set()
while True:
    jobs=[p for p in combinations(sorted(panel),2) if p not in tested]
    v=run('round'+str(len(panel)),book+[f'a{k} = produce(p{x},p{y})' for k,(x,y) in enumerate(jobs)]+['prove force(z,0,z,0)'])
    size=len(panel)
    for k,(x,y) in enumerate(jobs):
        r=v[f'a{k}']['coord']
        assert r==((x^y) if B(x,y) else 0)
        if r and r not in panel:
            panel.add(r)
            book.append(f'p{r} = produce(p{x},p{y})')
    tested.update(jobs)
    print('production',size,'tests',len(jobs),'retained',len(panel))
    if size==len(panel):break
assert panel=={i for i in range(256) if q(i)} and len(tested)==7140
def first(V,k):
    if k==0:return []
    for j,x in enumerate(V):
        a=first([y for y in V[j+1:] if B(x,y)],k-1)
        if a is not None:return [x]+a
frame=first(sorted(panel),8)
print('frame',frame)
assert frame==[1,2,5,34,63,69,185,209]
src=book+[f'word w{i} = word("{w}")' for i,w in enumerate(W)]
for i,g in enumerate(frame):
    words=[f'w{j}' for j in range(8) if g>>j&1]
    s=words[0]
    for w in words[1:]:s=f'enact({s},{w})'
    src+=[f'word g{i} = {s}', f'prove force(z,0,[enact(enact(g{i},g{i}),"sign")],1)']
for i,j in combinations(range(8),2):
    src+=[f'prove force(z,0,[compare(p{frame[i]},p{frame[j]})],1)',
          f'prove force(z,0,[enact(enact(enact(g{i},g{j}),enact(enact(g{j},g{i}),"inv")),"sign")],1)']
run('Witness',src,save=True)
fault=src.copy()
fault[-1]=fault[-1].replace('],1)','],0)')
run('Reversed',fault,[63],True)
sites=list(range(256))
x=[0]
base=book+['s0 = other(p1,p1)']
for i in sites[1:]:
    j=i.bit_length()-1
    x.append(x[i^(1<<j)]^frame[j])
    base+=[f's{i} = other(s{i^(1<<j)},p{frame[j]})']
assert len(set(x))==256
base+=['case all = '+arr(f's{i}' for i in sites)]
# Independently implement the transported sheet as F8 comparisons on all 256 subsets.
# The probe for a parity is mask transformed by the inverse frame pairing.
def toggles(drop):
    code=base+[f'read zeros = {arr([0]*256)}']
    for i,g in enumerate(frame):
        code+=[f'case moved{i} = '+arr(f'other(p{g},s{j})' for j in sites)]
    for i in range(8):
        mask=(2<<i)-1
        if drop and i==7:mask^=1
        probe=mask^(255 if mask.bit_count()%2 else 0)
        code+=[f'read f{i} = compare(s{probe},all)']
        for j in range(8):
            code+=[f'read f{i}on{j} = compare(s{probe},moved{j})']
        code+=[f'prove force(zeros,0,other(f{i},f{i}on{i}),1)']
    for i,j in combinations(range(8),2):
        code+=[f'read d{i}b{j} = other(other(f{i},f{j}on{i}),other(f{j},f{i}on{j}))',
               f'prove force(zeros,0,d{i}b{j},1)']
    return code
sheet=run('Diamond',toggles(False),save=True)
for i,j in combinations(range(8),2):assert sheet[f'd{i}b{j}']==[1]*256
wrong=run('MissingBit',toggles(True),[14])
assert wrong['d0b7']==[0]*256
print('Diamond 8 squares and 28 order tests at 256 roots. Dropped spectator wire rejects only index 14.')
T=[]
for i in range(7):
    actor=frame[i]^frame[i+1]
    base+=[f'read h{i} = compare(p{actor},all)']
    base+=[f'u{i}a{j} = turn(p{actor},s{j})' for j in sites]
    base+=[f'prove force(z,0,[compare(p{actor},p{frame[i]})],1)']
v=run('Turns',base,save=True)
index={g:i for i,g in enumerate(x)}
for i in range(7):
    row=[]
    for j in sites:
        k=index[v[f'u{i}a{j}']['coord']]
        hit=v[f'h{i}'][j]
        assert (k!=j)==bool(hit) and k==(j^((3<<i) if ((j>>i)^(j>>(i+1)))&1 else 0))
        row.append(k)
    T.append(row)
# Build the walk from evaluated outputs only. Other scripts independently rebuild it.
a=np.zeros((256,256),dtype=int)
for row in T:
    for j,k in enumerate(row):
        if j!=k:a[j,k]+=1
assert np.array_equal(a,a.T) and a.sum()==896
b=a+np.eye(256,dtype=int)
counts=[]
for step in [0,1,2,3,4,6,8,12,16]:
    # Sparse propagation with Python integers per root, no floating spectral weights.
    R=np.eye(256,dtype=object)
    for _ in range(step):
        Y=R.copy()
        for j,k in zip(*np.nonzero(a)):Y[j]+=R[k]
        R=Y
    Z=sum(v*v for v in R.flat)
    M=sum((R[j]@R[k]) for j,k in zip(*np.nonzero(a)))
    by=[sum(v*v for j in sites if j.bit_count()==r for v in R[j]) for r in range(9)]
    assert sum(by)==Z and by==by[::-1]
    counts.append(dict(m=step,Z=Z,marked=M,sectors=by))
print('actual F18 table',7*256,'hits',a.sum(),'m=16',counts[-1])
def dump(file,obj):(out/file).write_text(json.dumps(obj,sort_keys=True,indent=1)+'\n')
dump('counts.json',counts);dump('receipts.json',receipts)
print('Witness 64 judgments, Reversed rejected index 63, Turns 7 judgments. Duplicate bytes verified.')
