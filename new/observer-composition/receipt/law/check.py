"""Independent enumeration, exact evidence fibres, policy synthesis and accounting."""
from model import *
import json,struct,hashlib,sys
from collections import Counter
from pathlib import Path
from itertools import product
P=Path(__file__).resolve().parent
def counts(z):return dict(sorted(Counter(z).items()))
@cache
def bitset(n,w):
    # Wedge rows, handled as masks over the entire coefficient cube
    out=0
    for j in range(len(coords(n))):
        if w>>j&1:
            s=1<<j;out^=((1<<(1<<len(coords(n))))-1)//((1<<s)+1)<<s
    return out
@cache
def nd(n):
    if n==0:return 1
    def pf(V):
        if not V:return (1<<(1<<len(coords(n))))-1
        return add(bitset(n,wedge(n,V[0],V[i]))&pf(V[1:i]+V[i+1:]) for i in range(1,len(V)))
    v=pf(axes(n))
    assert v==sum(1<<a for a in laws(n))
    return v
def trace(n,rows,cert):
    Y=R=nd(n);out=[]
    for i,(u,v,z) in enumerate(rows):
        Z=bitset(n,wedge(n,u,v))
        Y &= Z if z else ~Z
        if i in cert:
            assert z;R &= Z
        out.append([u,v,z,int(i in cert),Y.bit_count(),R.bit_count()])
    return out
def audit(n):
    M=len(coords(n));m=M-n//2;L=laws(n);D=max(0,M-1)
    assert len(L)==(1 if not D else (28 if n==4 else 13888))
    assert (len(L)-1).bit_length()==D
    # Verify all-signed fixed lower directly via nonempty intersections of translated populations.
    d=nd(n)
    if D:
        # general argument in report, finite check by bitwise coordinate permutation
        ones=[bitset(n,1<<k) for k in range(M)]
        def check(H,k):
            if k==M:return int(bool(H&d))
            a=ones[k];s=1<<k
            return check(H,k+1)+check(((H&a)>>s)|((H&~a)<<s),k+1)
        assert check(d,0)==1<<M
    records={};hist=[];nodes={};signednodes={};samples={};archive=bytearray()
    def insert(tree,rows,cert=(),cap=0):
        idx=1
        for j,(u,v,b) in enumerate(rows):
            if idx not in tree:tree[idx]=[u,v,int(j<cap),None,None]
            row=tree[idx]
            assert row[:3]==[u,v,int(j<cap)]
            if row[3+b]!=None:assert row[3+b]==int(j in cert)
            row[3+b]=int(j in cert)
            idx=2*idx+b
    for h in L:
        F=form(n,h)
        S,law=signed(n,F)
        assert len(S)==D and law==h
        insert(signednodes,S,cap=D)
        rows,C,k,frame=acquire(n,F)
        assert len(rows)==2*m and len(set(C))==m and original(frame)==h
        assert m<=k<=D and all(z for _,_,z in rows[k:])
        hits=sum(b for u,v,b in rows)
        assert hits>=m
        tr=trace(n,rows,C)
        if m:
            assert tr[k-1][-2]==1 and tr[-1][-1]==1
            assert all(tr[i][-1]>1 for i in range(2*m-1))
        addr=sum(b<<j for j,(u,v,b) in enumerate(rows[:k]))
        assert addr not in records and addr<1<<D
        records[addr]=h
        insert(nodes,rows,C,k)
        hist.append((k,hits))
        archive+=struct.pack('<HHB',h,addr,k)+bytes(x for i,(u,v,b) in enumerate(rows) for x in (u,v,b+2*(i in C)))
        for tag,cond in [('standard',h==standard(n)),('hard',hits==m),('complete',h==(1<<M)-1)]:
            if tag not in samples and cond:samples[tag]=dict(h=h,code=addr,k=k,frame=frame,rows=tr,signed=S)
    assert min(x[1] for x in hist)==m
    assert max(x[0] for x in hist)==D
    # Decision ROM. One instruction per reachable proper prefix, explicit halt and fault words.
    def rom(t):
        ids={i:j+2 for j,i in enumerate(sorted(t))}
        width=(len(t)+1).bit_length()
        mem=bytearray()
        for i in sorted(t):
            u,v,retain,r0,r1=t[i]
            assert r0!=1
            a=ids.get(2*i,int(r0 is not None));b=ids.get(2*i+1,int(r1 is not None))
            field=u|(v<<n)|(retain<<(2*n))|(int(r1==1)<<(2*n+1))|(a<<(2*n+2))|(b<<(2*n+2+width))
            size=2*n+2+2*width
            mem+=field.to_bytes((size+7)//8,'little')
        return dict(nodes=len(t),counter=width,bitsPerNode=2*n+2+2*width,
                    bits=(2*n+2+2*width)*len(t),sha=hashlib.sha256(mem).hexdigest(),bytes=len(mem)),mem
    p,mem=rom(nodes);s,mem2=rom(signednodes)
    for tag,buf in [('positive',mem),('signed',mem2),('paths',archive)]:
        (P/f'{tag}{n}.bin').write_bytes(buf)
    data=dict(n=n,N=M,m=m,lawCount=len(L),address=D,fixed=0 if n==2 else M,depth=2*m,
        hits=counts(y for _,y in hist),learn=counts(x for x,_ in hist),samples=samples,
        positiveROM=p,signedROM=s,pathsSHA=hashlib.sha256(archive).hexdigest())
    print('law',n,len(L),p,s,flush=True)
    return data

def fixed4():
    W=[1,3,4,5,9,10,16,17,20,52,55,61]
    names={}
    for a,b in combinations(range(1,16),2):names.setdefault(wedge(4,a,b),(a,b))
    assert len(names)==35
    Y=[];Z=[]
    for h in laws(4):
        mask=sum(dot(w,h)<<j for j,w in enumerate(W))
        wins=[]
        for J in combinations([i for i in range(len(W)) if mask>>i&1],4):
            c=nd(4)
            for i in J:c&=bitset(4,W[i])
            if c==1<<h:wins.append(J)
        assert wins
        Y.append(mask);Z.append([h,mask,wins[0]])
    assert all(a&~b and b&~a for a,b in combinations(Y,2))
    return dict(queries=[names[w] for w in W],wedge=W,all=Z)
if __name__=='__main__':
    data={n:audit(n) for n in [2,4,6]}
    data['fixed4']=fixed4()
    (P/'results.json').write_text(json.dumps(data,indent=2)+'\n')
