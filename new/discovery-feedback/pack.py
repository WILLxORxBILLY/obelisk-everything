"""Specialize the native network on its reachable hit histories. No bank at dispatch time."""
from replay import *
from controller import dispatch
import struct
p=json.load(open('native/controller.json'))
codes=[];edges={}
def put(row):
    if row not in edges:
        edges[row]=len(codes)
        codes.append(row)
    return edges[row]
def pack(t,h,s,f):
    if h.bit_count()==4:return 0
    a=dispatch(p[t],h)
    if a>10:
        nxt=pack(t+1,h,s,step(f,a-11))
        return put((a,0,nxt,nxt))
    v,ref=f[a-1];ix=s&hits[v]
    no=pack(t+1,h,s^ix,f) if s^ix else 0
    yes=pack(t+1,h|1<<t,ix,f) if ix else 0
    return put((a+32*ref,v,no,yes))
put((0,0,0,0))
root=pack(0,0,allS,[(v,0) for v in start])
assert root==len(codes)-1
fixed=next(z for z in json.load(open('../discovery-walk/deployment/plans.json')) if z['contract']=='open' and z['reads']==38)
seq=[]
for z in fixed['stops']:
    if z['actor']!=None:seq.append((11+z['actor'],0))
    for j in z['read']:
        v,b=z['frame'][j];seq.append((j+1+32*b,v))
assert len(seq)==50
(D/'feedback.bin').write_bytes(b''.join(struct.pack('<BBHH',*z) for z in codes))
(D/'fixed.bin').write_bytes(bytes(y for x in seq for y in x))
(D/'bank.bin').write_bytes(bytes(A[x][i] if x in A else 1 for i in range(4320) for x in range(256)))
print('records',len(codes),'bytes',6*len(codes),'fixed bytes',2*len(seq))
# Verify callbacks, decoded signed answer strings and physical frame traces.
seen=set()
policy=json.load(open("evidence/best.json"))
for i in range(4320):
    pc=root;f=[(v,0) for v in start];word='';tr=[];path=[]
    while pc:
        a,v,n,y=codes[pc];j=(a&31)-1
        if j>=10:
            word+=str(j-10);f=step(f,j-10);pc=n;continue
        assert f[j]==(v,a>>5)
        tr.append((word,j,v,a>>5));val=2-A[v][i] if a>>5 else A[v][i]
        path.append(val);pc=y if val!=1 else n
    assert (bytes(path),word,tr)==record(policy,i)
    seen.add(bytes(path))
assert len(seen)==4320
