"""Compile the actual Joint.obl DAG. All instruction lists are data independent."""
import re, json, hashlib, struct
from pathlib import Path
from collections import Counter
from functools import lru_cache
HERE=Path(__file__).resolve().parent
PEER=HERE.parent/'peer'
TEXT=(PEER/'native/Joint.obl').read_bytes()
M=70964974101017809
T=('3','x358x5x5x853x3','x5x538x358y5x853y835y5y')
FAST=('3','5x5385x5835x53','x58x3y5x3y5y3x85x')
def read():
    lines=TEXT.decode().splitlines()
    names=['zero','unit']+[f'code{i}' for i in range(56)]+[f'actor{i}' for i in range(6)]+['undo0']
    assert [s.split()[1] for s in lines[1:66]]==names
    names={s:i for i,s in enumerate(names)}
    gates=[]; taps={}
    for line in lines[66:]:
        var,val=line[5:].split(' = ')
        assert var not in names
        if val in names:
            assert var not in taps
            taps[var]=names[val]
            continue
        m=re.fullmatch(r'(other|change)\((\w+),(\w+)\)',val)
        assert not taps and m and var=='w'+str(len(names))
        op,a,b=m.groups()
        x,y=names[a],names[b]
        assert 1<=x<y and (x>=2 or op=='other')
        names[var]=len(names)
        gates.append((int(op=='change'),x,y))
    assert len(taps)==808 and len(gates)==45523 and sum(t[0] for t in gates)==13501
    return gates,taps
G,O=read()
def inv(w):return [(~t,*c) for t,*c in reversed(w)]
def target(t):return t if t>=0 else ~t
def base(pins,first):
    v=[None,None]+pins
    w=[]
    for k,(prod,x,y) in enumerate(G):
        t=first+k;v.append(t)
        if prod:w.append((t,v[x],v[y]))
        else:w.extend([(t,v[y]),(t,v[x]) if x>1 else (t,)])
    return w,{s:v[i] for s,i in O.items()}
def section(pins,first,dest,status=None,all_taps=False,compiler=base):
    w,h=compiler(pins,first)
    mid=[]
    if all_taps:
        for t,q in zip(dest,h.values(),strict=True):
            assert q is not None
            mid.append((t,q))
    else:
        ok=h['valid0']
        if status is not None:mid.append((status,ok))
        for i,y in enumerate(dest):
            x=pins[i]
            mid.append((y,x))
            if i<56:
                z=h['outcode'+str(i)]
                assert z not in pins and z!=ok
                mid.extend([(z,x),(y,z,ok),(~z,x)])
            elif i<62:mid.append((y,ok,h['outactor'+str(i-56)]))
            else:mid.append((y,ok))
    return w+mid+inv(w)
def detect(pins,t):
    a=pins[56];w=[]
    for j,b in enumerate(pins[57:62]):
        z=t+j
        w.extend([(z,a),(z,b),(z,a,b)])
        a=z
    return w+[(a,)]
@lru_cache(None)
def build(mode='edge',compiler=base,nslots=len(G)):
    if mode=='taps':
        return 871+len(G),[('all',section(list(range(63)),871,list(range(63,871)),all_taps=True))]
    assert mode in ['raw','edge']
    n=62 if mode=='edge' else 63
    a=list(range(n));b=list(range(n+1,2*n+1))
    start=2*n+1
    def oracle(p,q,s):
        if n==63:return section(p,start,q,s,compiler=compiler)
        det=detect(p,start)
        return det+section(p+[start+4],start+5,q,s,compiler=compiler)+inv(det)
    A=oracle(a,b,n);D=oracle(b,a,None)
    carry=[op for i,j in zip(a,b) for op in [(i,j),(j,i)]]
    return start+(5 if n==62 else 0)+nslots,[('write',A),('clear',D),('return',carry)]
def letters(op,templates=T):
    w=templates[len(op)-1]
    return w[::-1] if op[0]<0 else w
def count(w,templates=T):
    c=Counter(len(op)-1 for op in w)
    init=[c[i] for i in range(3)]
    f=[sum(t.count(k)*n for t,n in zip(templates,init)) for k in '358xy']
    return dict(macros=len(w),byArity=init,letters=f,turns=sum(f))
def move(op):
    t=target(op[0]);c=op[1:]
    if not c:return 0
    if len(c)==1:return abs(t-c[0])-1
    u,v=sorted(c)
    return max(v,t)-min(u,t)-2+int(t<u or t>v)
def route(op):
    t=target(op[0]);c=list(op[1:]);a=[]
    if len(c)==2 and (t<min(c) or t>max(c)):
        i=min(range(2),key=lambda i:abs(c[i]-t))
        sign=1 if c[i]>t else -1
        while t!=c[i]:
            a.append((t,t+sign));t+=sign
        c[i]=t-sign
    for i,z in enumerate(c):
        sign=1 if z>t else -1
        while z!=t+sign:
            a.append((z,z-sign));z-=sign
        c[i]=z
    assert len(a)==move(op)
    return a,(t if op[0]>=0 else ~t,*c)
def adjacent(op):
    a,w=route(op)
    for x,y in a:yield from ((x,y),(y,x),(x,y))
    yield w
    for x,y in reversed(a):yield from ((x,y),(y,x),(x,y))
def rawpins(u):return u['code']+(u['actor']<<56)+(u['undo']<<62)
def schedule(mode):return [op for k,z in build(mode)[1] for op in z]
def digest(w):
    h=hashlib.sha256()
    for op in w:h.update(struct.pack('<iHH',*op,*([65535]*(3-len(op)))))
    return h.hexdigest()
def stats(mode):
    n,st=build(mode)
    w=schedule(mode)
    assert all(0<=target(t)<n and target(t) not in c and len(c)==len(set(c)) and all(0<=a<n for a in c) for t,*c in w)
    q=count(w);m=sum(move(op) for op in w)
    return dict(slots=n,coordinates=4*n,sha=digest(w),scratch=n-{'edge':63,'raw':64,'taps':871}[mode],
        narrow=q,fast=count(w,FAST),adjacentSwaps=2*m,adjacentTurns=q['turns']+84*m,
        stages={k:count(ops) for k,ops in st},fixedScheduleBits=32*q['turns'])
if __name__=='__main__':
    data={m:stats(m) for m in ['taps','raw','edge']}
    data['source']=hashlib.sha256(TEXT).hexdigest()
    data['unitXor']=sum(x==1 for _,x,y in G)
    print(json.dumps(data))
    (HERE/'ledger.json').write_text(json.dumps(data,indent=2)+'\n')
