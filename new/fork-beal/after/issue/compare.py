"""Report 13. Construct literal comparison queries. Only the audit enumerates tapes."""
from pathlib import Path
from itertools import product, permutations
from collections import Counter
import json,sys
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/"replace"))
from examples import Bank,bits,gamma,parse,sizes

def query(source,words,shifts,repeats=None):
    # Every candidate uses its original prefix. The second suffix is XOR-shifted.
    n,ops,outputs=parse(source,False)
    a=len(words)
    assert a>=2 and len(set(words))==a and len(set(map(len,words)))==1
    h=n-len(words[0])
    assert shifts and all(0<=x<2**h for x in shifts)
    M=a*(a-1)*len(shifts)
    R=repeats if repeats is not None else 16*(a-1)*n*(2*M-1).bit_length()
    N=M*R*h
    k=Bank(N)
    g=k.gate
    def row(i,s):
        v=[N+int(x) for x in words[i]]+s+[N,N+1]
        for t in ops:v.append(g(*(v[j] for j in t)))
        return v[outputs[0]]
    cursor=0
    quals=[]
    for i in range(a):
        qualified=N+1
        for j in range(a):
            if i==j:continue
            for mask in shifts:
                ok=N
                for _ in range(R):
                    x=list(range(cursor,cursor+h))
                    cursor+=h
                    y=[g(t) if mask>>(h-1-b)&1 else t for b,t in enumerate(x)]
                    win=g(row(i,x),g(row(j,y)))
                    ok=k.either(ok,win)
                qualified=g(qualified,ok)
        quals.append(qualified)
    assert cursor==N
    seen=N
    payload=[N]*(a-1).bit_length()
    for i,q in enumerate(quals):
        first=g(q,g(seen))
        for j,bit in enumerate(bits(i,len(payload))):
            if bit=='1':payload[j]=k.either(payload[j],first)
        seen=k.either(seen,q)
    A=sum(len(z)==2 for z in k.ops)
    T=len(k.ops)-A
    w=len(payload)
    u=(N+A+T+1).bit_length()
    raw=''.join(gamma(i+1) for i in (N,A,T,w))+''.join(str(len(t)-1)+''.join(
        bits(i,u) for i in t) for t in k.ops)+''.join(bits(i,u) for i in [seen]+payload)
    assert parse(raw,False)==(N,k.ops,[seen]+payload)
    return raw,dict(M=M,R=R,N=N,A=A,T=T,H=len(raw),w=w)

def solve(source,m,exclude):
    """Uniform W2 execution on the promised identity / low-bit XOR menu class."""
    n,ops,out=parse(source,False)
    assert n<=len(source) and m>=1
    keep=['']
    audit=[]
    for depth in range(1,n+1):
        keep=[p+b for p in keep for b in '01']
        while len(keep)>m:
            batch=keep[:m+1]
            q,cost=query(source,batch,[0,1] if depth<n else [0])
            code=exclude(q)
            if not 0<=code<=m:code=0
            audit.append(dict(prefixes=batch,removed=keep.pop(code),code=code,**cost))
    for word in keep:
        v=list(map(int,word))+[0,1]
        for t in ops:v.append(1-v[t[0]] if len(t)==1 else v[t[0]]&v[t[1]])
        if v[out[0]]:
            return word,audit
    return None,audit

def vector(raw):
    n,ops,out=parse(raw,False)
    assert n<=16
    mask=(1<<(1<<n))-1
    v=[sum(1<<i for i in range(1<<n) if i>>(n-1-j)&1) for j in range(n)]+[0,mask]
    for t in ops:v.append(mask^v[t[0]] if len(t)==1 else v[t[0]]&v[t[1]])
    assert len(out)==2
    en,b=map(v.__getitem__,out)
    return [((mask^b)&en).bit_count(),(b&en).bit_count(),(mask^en).bit_count()]

def audit():
    K=Bank(3)
    result=K.xor(0,K.gate(1,2))
    rec=K.encode(result,[(list(map(int,bits(i,3))),int(i>=4) ^ int(i%4==3)) for i in range(8)])
    trials=[]
    for s in [[0,1],[0]]:
        raw,trace=query(rec['raw'],['0','1'],s,2)
        counts=vector(raw)
        assert (counts==[0,46080,19456]) if len(s)==2 else (counts==[112,135,9])
        print("Shifts, call, exact outputs 0/1/blank",s,trace,counts)
        trials.append(dict(shifts=s,raw=raw,counts=counts,**trace))
    # Constant replies below are used only on this fixture. Check against the
    # exact single-point supports at every queried restriction independently.
    runs=[]
    for m in (1,2):
        def receipt(q):
            if m==1:return 0 if not replies else 1
            return 0
        replies=[]
        def run(q):
            code=receipt(q)
            replies.append(code)
            return code
        w,path=solve(rec['raw'],m,run)
        for p in path:
            hist=[]
            for u in p['prefixes']:
                hist.append(sum(t['enabled'] for t in rec['cases'] if t['seed'].startswith(u)))
            # With one column or two, strict count dominance implies inclusion.
            # At three-bit root use both alignments. Audit possible qualifiers.
            rows=[[t['enabled'] for t in rec['cases'] if t['seed'].startswith(u)] for u in p['prefixes']]
            possible=[i for i,r in enumerate(rows) if all(any(r[x]>v[x^k] for x in range(len(r)))
                 for j,v in enumerate(rows) if i!=j for k in range(min(2,len(r))))]
            assert len(possible)<=1 and p['code'] not in possible
            p.update(hist=hist,possible=possible)
        assert w and rec['cases'][int(w,2)]['model']
        print("m, first checked witness, calls, printed bits",m,w,len(path),sum(p['H'] for p in path))
        runs.append(dict(m=m,word=w,calls=path))
    return dict(source=rec,runs=runs,trials=trials)

if __name__=='__main__':
    record=audit()
    data=json.dumps(record,separators=(',',':'))+'\n'
    f=root/'compare.json'
    if '--write' in sys.argv:f.write_text(data)
    assert f.read_text()==data
    print('PASS',len(data),'bytes')
