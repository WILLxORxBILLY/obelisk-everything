"""What does full-domain admission do to the peer's live inverse?"""
import json,subprocess,sys,os
sys.path.insert(0,os.getcwd())
from program import Span,pack,row,save
spec='0572035d4cf71d4c830a8406290907968fa3d8b8:new/discovery-recursion/joint/guard.json'
p=json.loads(subprocess.check_output(['git','-C',sys.argv[1],'show',spec]))
I=json.load(open('inverse.json'))['keys']
vlist={}
for x in range(1024):
    v=[0,1]+row(x,10)
    for op,a,b in p['gates']:
        assert op in ('other','change')
        v.append(v[a]^v[b]if op=='other' else v[a]&v[b])
    t=pack(v[i]for i in p['outputs'])
    assert t==p['labels'][x] and v[p['valid']]==int(x in I)==int(t>=16)
    if x in I:assert t not in vlist
    vlist[t]=x if x in I else 0
assert set(range(16))<=set(vlist)and len(vlist)==247
result={}
for mode in ('live','returnZero'):
    Y=sorted(t for t in vlist if mode!='live'or t>=16)
    Q=[pack(vlist[t]>>j&1 for t in Y) for j in range(10)]
    def scan(d):
        src=[];s=Span()
        for m in range(256):
            if m.bit_count()<=d and s.put(pack(t&m==m for t in Y)):src.append(m)
        return src,s
    ranks=[]
    for d in range(9):
        src,s=scan(d)
        n=len(s.src)
        for v in Q:s.put(v)
        ranks.append((n,len(s.src)-n))
        if len(s.src)==n:break
    formulas=[[m for j,m in enumerate(src)if s.get(v)>>j&1] for v in Q]
    for t in Y:
        assert pack(sum(t&m==m for m in c)%2 for c in formulas)==vlist[t]
    print(mode,len(Y),'least degree',d,'monomial rank and residual',ranks)
    result[mode]=dict(ranks=ranks,formulas=formulas)
save('guard.json',result)
