"""Compile an involution and its clean error-fibre extension. No live lookup."""
from kit import *
from functools import reduce
from operator import xor
P=norm.P+(53,59,61)
H=tuple(i for i in range(1,16) if i.bit_count()>=2)+(1,2,4,8)
G=tuple(1<<j for j in range(11))+tuple(pack(h>>i&1 for h in H[:11]) for i in range(4))
def encode(z):return pack(parity(z&m) for m in G)
def synd(w):return reduce(xor,(H[i] for i in selected(w)),0)
def unerr(w):
    s=synd(w)
    return (w^(1<<H.index(s) if s else 0))&2047
def acquire():
    # The historic (two odd primes, both 1 mod 8) specification.
    by={m:[] for m in G};tests=0
    for k in range(1,10000000):
        q=8*k+1
        if not norm.prime(q):continue
        tests+=1
        m=pack(int(pow(q,(p-1)//2,p)!=1) for p in P)
        if m in by and len(by[m])<1+(m.bit_count()>1):by[m].append(q)
        if all(len(t)==1+(m.bit_count()>1) for m,t in by.items()):break
    else:raise ValueError("no panel within reconstruction budget")
    dmax=0
    for z in range(2048):
        d=math.prod(P[i] for i in selected(z))
        dmax=max(dmax,d)
        bits=[[int(pow(d,(q-1)//2,q)!=1) for q in by[m]] for m in G]
        assert all(len(set(row))==1 for row in bits)
        assert pack(r[0] for r in bits)==encode(z)
    print('primes checked, last q',tests,q,'data max and bits',dmax,dmax.bit_length(),'max ratio',max(math.prod(row) for row in by.values()))
    a.save('generated/arithmetic.json',dict(data=P,H=H,G=G,primes=list(by.values())))
def correction(net,pins):
    s=[lin(net,[v for j,v in enumerate(pins) if H[j]>>k&1]) for k in range(4)]
    # Span all syndrome monomials with exactly eleven products.
    mons={0:1}
    for m in range(1,16):
        a=m&-m;mons[m]=net.gate('change',s[a.bit_length()-1],mons[m^a])
    def indicator(h):return lin(net,[mons[t] for t in mons if t&h==h])
    u=[net.gate('other',pins[i],indicator(H[i])) for i in range(11)]
    return u,s
def raw():
    Y,K,f=live_data()
    labels={enc(x,f):x for x in K}
    assert len(labels)==231
    records=[]
    for z in range(2048):
        j,r=z&255,z>>8
        if j not in labels:
            records.append((z,0));continue
        k=labels[j];y=Y[k*8+r];b=y>>48&1023
        if b==k:
            records.append((z,y));continue
        back,=[q for q in range(8) if Y[b*8+q]>>48&1023==k]
        records.append((enc(b,f)+(back<<8),y))
    assert all(records[t][0]==j for j,(t,_) in enumerate(records))
    return labels,records
def pool(net,Z,targets):
    # deterministic repeated pair factoring in an affine output matrix
    import heapq
    rows=[set(selected(x)) for x in targets]
    pairs={}
    for i,row in enumerate(rows):
        for pair in itertools.combinations(sorted(row),2):
            pairs.setdefault(pair,set()).add(i)
    heap=[(-len(v),p) for p,v in pairs.items() if len(v)>1];heapq.heapify(heap)
    wires=list(Z)
    while heap:
        n,p=heapq.heappop(heap)
        I=pairs[p]
        if len(I)<-n:
            if len(I)>1:heapq.heappush(heap,(-len(I),p))
            continue
        a,b=p;t=len(wires)
        wires.append(net.gate('other',wires[a],wires[b]))
        added=set()
        for i in sorted(I):
            r=rows[i];r.remove(a);r.remove(b)
            for j in r:
                for k in p:pairs[min(j,k),max(j,k)].remove(i)
                pairs.setdefault((j,t),set()).add(i);added.add(j)
            r.add(t)
        for j in added:
            n=len(pairs[j,t])
            if n>1:heapq.heappush(heap,(-n,(j,t)))
    return [lin(net,[wires[j] for j in sorted(r)]) for r in rows]
def core(net,D,labels,T):
    # Factor by label and by request. The only runtime inputs are ordinary bit wires.
    lo=basis_keys(net,range(16),D[:4]);hi=basis_keys(net,range(16),D[4:8])
    zs=[net.gate('change',lo[z&15],hi[z>>4]) for z in labels]
    # Each request has a constant Boolean coefficient matrix at compilation time.
    def select(l):
        for b in D[8:]:
            l=[mux(net,b,u,v) for u,v in zip(l[::2],l[1::2])]
        return l[0]
    def row(j,z,q):
        v=z+(q<<8);t,y=T[v]
        return ((t^v)|(y<<11))>>j&1
    V=Space()
    table=[pack(row(j,z,q) for z in labels) for j in range(75) for q in range(8)]
    for c in sorted(set(table),key=lambda x:(x.bit_count(),x)):V.take(c)
    w=pool(net,zs,V.accepted)
    o=pool(net,w,[V.coef(x) for x in table])
    return [select(o[j:j+8]) for j in range(0,len(o),8)]
def lift(g,D,labels,T):
    u,s=correction(g,D)
    v=core(g,u,labels,T)
    delta=[lin(g,[v[j] for j in selected(m)]) for m in G]
    return [g.gate('other',x,y) for x,y in zip(D,delta)]+v[11:]
def main():
    acquire()
    labels,T=raw();print('live packets',len(labels)*8)
    c=Net(15);t,s=correction(c,list(range(2,17)))
    assert netstats(c)[0]==11
    allwords=range(32768)
    native('Correct',15,c,t+s,allwords,[unerr(x)|(synd(x)<<11) for x in allwords])
    assert all(encode(unerr(w))^w==(1<<H.index(synd(w)) if synd(w) else 0) for w in allwords)
    g=Net(11);D=list(range(2,13));out=core(g,D,labels,T)
    native('Motion',11,g,out,list(range(2048)),[(x^j)|(y<<11) for x,(j,y) in enumerate(T)])
    q=Net(15);pins=range(2,17);v=lift(q,pins,labels,T)
    truth=[];bad=0;counts=[0]*16
    for x in allwords:
        z=unerr(x);j,y=T[z]
        nxt=x^encode(z^j)
        assert synd(nxt)==synd(x) and unerr(nxt)==j
        assert x==nxt^encode(j^T[j][0])
        if y:counts[synd(x)]+=1
        else:assert x==nxt;bad+=1
        truth.append(nxt|(y<<15))
    assert counts==[1848]*16 and bad==3200
    assert evalnet(15,q,allwords,v)==cols(truth,79)
    cases=[encode(z)^(1<<(z%15) if z%16 else 0) for z in range(2048)]
    native('Packet',15,q,v,cases,[truth[x] for x in cases])
    print('checked all 32768 received words with 79 outputs; unused fixed points',bad,'live per syndrome',counts)
    # Prove a wrong assumption fails on an actually used packet, not only on padding.
    e=next((x,i,j,unerr(encode(x)^(1<<i)^(1<<j))) for x,(_,y) in enumerate(T) if y
           for i,j in itertools.combinations(range(15),2) if T[unerr(encode(x)^(1<<i)^(1<<j))][1] and unerr(encode(x)^(1<<i)^(1<<j))!=x)
    x,i,j,w=e
    print('two errors misroute live packet: packed, positions, new packed',e)
    attack=encode(x)^(1<<i)^(1<<j)
    assert (attack^encode(w)).bit_count()==1
    a.lang('TwoLies','\n'.join(a.model('E')+[f'read same = [{attack},{attack}]',f'read wanted = [{x},{w}]',
           'refute covers(same,wanted)',f'prove force(same,{attack},[1,0],"free")']))
    a.save('evidence/packet.json',a.native)
    a.save('generated/bad.json',dict(packet=x,faults=[i,j],received=attack,wrong=w))
if __name__=='__main__':main()
