"""Synthesize and verify actual E/U entrances, every shortest full service word,
native arm repair, sector closure, and optimal current-row acquisition."""
import sys,itertools,json
from pathlib import Path
from rigid import bits,path,certificates,product,q
from coverage7 import save
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'contact'))
from gate import ROSTER,SIG,ALL,B,C,literal,mul,dot,inv
from functools import reduce
from operator import xor

def setup(t,idle,j,seq):
    v=[(g,s)for g,s in zip(ROSTER[t],SIG)]
    expected={'E':0x6894926186492916,'U':0x679b9d6e76b9d9e6}
    assert sum(dot(x,y)<<(8*i+k) for i,x in enumerate(v)for k,y in enumerate(v))==expected[t]
    for m in seq:
        a,b=map(int,m);assert dot(v[a],v[b]);v[b]=mul(v[b],v[a])
    r=[i for i in range(8)if i not in (idle,j)]
    u=r.pop(0);L=[v[u]];cap=v[u];order=[u]
    while r:
        u=next(i for i in r if sum(dot(v[i],v[k])for k in order)==1)
        r.remove(u);order.append(u);L.append(v[u]);cap=mul(cap,v[u])
    L.append(cap);T=v[j]
    h=lambda x:sum(dot(x,y)<<i for i,y in enumerate(L))
    H=list(map(h,L));assert reduce(xor,H)==0
    assert all(C[a][a] for a,s in L+[T])
    return L,T,H,h(T),order,v[idle]

def walk(L,T,w):
    z=[T]
    for i in w:
        assert dot(z[-1],L[i])
        z.append(mul(z[-1],L[i]))
    return z

def synth(L,T,H,h,idle):
    P=range(7)
    charge=set(x for x,s in L[:6])
    while True:
        y=charge|{x^z for x in charge for z in charge if B[x][z]}
        if charge==y:break
        charge=y
    assert all(C[x][x] for x in charge)
    assert len(charge) in [21,36]
    tests=[]
    for w in itertools.permutations(P):
        r=h
        for i in w:
            if not(r>>i&1):break
            r^=H[i]
        else:
            states=walk(L,T,w);assert states[-1]==T or states[-1]==inv(T)
            rows=path(H,h,w)[:-1];assert len(set(rows))==7
            # Find exact least guard width per arm and least preformed charged reader.
            raw=[];prices=[];available=[];rep=[];alts=[];panel=[]
            for l,i in enumerate(w):
                wrong=[n for n,x in enumerate(rows)if x>>i&1 and l!=n]
                ds=[rows[l]^rows[n] for n in wrong]
                assert ds
                feasible=[m for m in range(1,128)if all(m&d for d in ds)]
                raw.append(min(feasible,key=int.bit_count))
                af=[m for m in range(1,128)if all((m&d).bit_count()%2 for d in ds)]
                c=[m for m in af if q(H,m)]
                prices.append([raw[-1].bit_count(),min(map(int.bit_count,af)),min(map(int.bit_count,c),default=0)])
                available.append(all(dot(states[n],idle)!=dot(states[l],idle)for n in wrong))
                if prices[-1][0]>1:
                    # Minimum number of positive productions with sharing.
                    # Residue masks are canonical up to the all-ones relation.
                    desired={m if m<64 else 127^m for m in af}
                    def install():
                        from collections import deque
                        base=tuple(1<<k if k<6 else 63 for k in range(7))
                        todo=deque([(base,[])]);seen={frozenset(base)}
                        while todo:
                            bank,steps=todo.popleft()
                            for a,b in itertools.combinations(range(len(bank)),2):
                                p=bank[a]^bank[b]
                                if p in bank or not q(H,p):continue
                                trace=steps+[[a,b]]
                                if p in desired:return p,trace
                                key=frozenset(bank+(p,))
                                if key not in seen:
                                    seen.add(key);todo.append((bank+(p,),trace))
                        raise AssertionError(c)
                    m,witness=install()
                    rep=[i,l,wrong,m,witness]
                    alts=[(k,next(n for n in wrong if not ((rows[l]^rows[n])>>k&1)))for k in P]
            for mask in range(1,128):
                if len({x&mask for x in rows})==7:panel.append(mask)
            # Exact affine reconstruction by the 7 at most 6-coordinate differences.
            for z in range(7):
                assert any(len({(x&m).bit_count()%2 for i,x in enumerate(rows)if i!=z})==1
                         and ((rows[z]^rows[(z+1)%7])&m).bit_count()%2 for m in range(128))
            guards=[None]*7
            for i,m,x in zip(w,raw,rows):guards[i]=[m,x&m]
            for l,(i,x) in enumerate(zip(w,rows)):
                enabled=[j for j,(m,g) in enumerate(guards)if x>>j&1 and x&m==g]
                assert enabled==[i]
                # Verify actual inverse order, and single-call omission after prescribed contacts.
                u=states[l+1]
                assert mul(u,L[i],True)==states[l]
                y=T
                for b,a in enumerate(w):
                    if b!=l and dot(y,L[a]):y=mul(y,L[a])
                assert y!=T
            assert (states[-1]==T)!=(walk(L,T,w[::-1])[-1]==T)
            # Every reading decoded by closure of selected columns. Collision for all smaller masks.
            panel=min(panel,key=int.bit_count)
            tests.append(dict(word=w,good=states[-1]==T,rows=rows,values=list(map(literal,states)),
                guards=guards,prices=prices,rep=rep,twins=alts,panel=panel,
                idleWorks=bool(rep and available[rep[1]])))
    return len(charge),tests

def build():
    data={}
    for s in Path('../evidence/ov-prep.txt').read_text().splitlines():
        if 'word' not in s:continue
        t,name,_,d,_,idle,_,target,_,tip,_,*seq=s.split()
        L,T,H,h,order,extra=setup(t,int(idle),int(target),seq)
        charge,tests=synth(L,T,H,h,extra)
        assert len(tests)==(2 if name=='A6'else 6)
        assert all(sum(a[0]for a in r['prices'])==(7 if name=='A6'else 8)for r in tests)
        assert all(not r['rep'] or [2,2,3]in r['prices']for r in tests)
        c=certificates(H,h,product(H,list(range(7)))[1]^int(reduce(mul,L)[1]&1))
        good=[r for r in tests if r['good']]
        print(t,name,'roots',order,'actors',list(map(literal,L)),'target',literal(T),'closure',charge,'row',h)
        print('  price (word, min panel, idle works, exception + colliding positions + mask + positive order)')
        for r in good:print(' ',''.join(map(str,r['word'])),r['panel'].bit_count(),r['idleWorks'],r['rep'])
        print('  unguarded certificates',c)
        for p,w in c:
            z=walk(L,T,p+w+w);assert z[-1]==z[len(p)]==z[len(p)+len(w)]
        data[t+name]=dict(bank=t,source=name,idle=int(idle),target=int(target),seq=seq,order=order,actors=list(map(literal,L)),H=H,
                          h=h,charge=charge,tests=tests,certificates=c)
    save('banks.json',json.dumps(data,separators=(',',':'))+'\n')
    return data
if __name__=='__main__':build()
