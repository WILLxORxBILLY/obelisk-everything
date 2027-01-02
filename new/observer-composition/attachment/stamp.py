"""Global reconstruction without a labelled old or new register. All alternatives include idle."""
from law import *
from pathlib import Path
import json,sys
from collections import Counter
seq=U+W+(U+W)[::-1]
clock=len(seq)
def total(it):return reduce(xor,it,0)
def L(g,v):return total(x for x in g if B(x,v))
@lru_cache(None)
def stamp(g):
    x=L(g,total(g));y=L(g,x)
    return x,y^L(g,y)
def signatures(b,cmd):
    g=b;all=[]
    for i,j in cmd:
        if i!=j:g=step(g,i,j)
        all.append(stamp(g))
    return all
gold=tuple(MENU[k]for k in seq)
def checks(target,t,k):
    return [(2*t,2*t+1,B(*target[t]))]+[(2*i+a,2*t+b,B(target[i][a],target[t][b]))
        for i in range(max(0,t-k),t)for a,b in product((0,1),repeat=2)]
def automorphisms(g):
    A=mat(g)
    def visit(p):
        i=len(p)
        if i==8:
            yield p
            return
        for k in range(8):
            if k not in p and all(A[k][x]==A[i][j] for j,x in enumerate(p)):yield from visit(p+(k,))
    return tuple(visit(()))
@lru_cache(None)
def opportunities(g):
    return [((0,0),g,stamp(g))]+[((i,j),s,stamp(s))for i,j in actions(g) for s in (step(g,i,j),)]
def audit(n,m,k,mode='full'):
    g=BANKS[n];target=signatures(BANKS[m],gold);group=automorphisms(g)
    # Keep each history orbit only once, multiplying back its exact size.
    # Selecting one edge divides the current stabilizer by its orbit. Idle uses (0,0) as a sentinel.
    frontier=[(g,(),(),group)]
    profile=[]
    for t,(x,y)in enumerate(target):
        pre=target[max(0,t-k):t]
        value=B(x,y)
        req=tuple((B(z,x),B(z,y))for row in pre for z in row)
        nxt=[]
        for v,h,w,stab in frontier:
            done=set()
            for (i,j),s,(u,r)in opportunities(v):
                if (i,j)in done or B(u,r)!=value:continue
                if any(B(z,u)!=a or B(z,r)!=b for z,(a,b)in zip(h,req)):continue
                if i==j:fix=stab
                else:
                    done.update((p[i],p[j]) for p in stab)
                    fix=tuple(p for p in stab if p[i]==i and p[j]==j)
                nxt.append((s,(h+(u,r))[-2*k:],w+((i,j),),fix))
        frontier=nxt
        profile.append(sum(len(group)//len(z[-1])for z in frontier))
        if not frontier:break
    orbit={tuple((p[i],p[j])for i,j in gold)for p in group}
    S={w for g,h,w,p in frontier}
    assert len(orbit)==len(group) and len(S&orbit)==1
    assert len({w[:4]for w in orbit})==profile[3]==len(group)
    counter=next((w for v,h,w,p in frontier if w not in orbit),None)
    if mode=='full':assert len(S)==1
    else:
        assert counter
        test=signatures(g,counter)
        flat=sum(test,())
        assert all(B(flat[a],flat[b])==y for i in range(clock) for a,b,y in checks(target,i,k))
    print(n,'template',m,'lag',k,'surviving words',profile[-1],'opening symmetries',len(group),'orbits',len(S))
    return dict(prefix=profile,counter=counter)
def laws():
    rows={}
    A,Q=BANKS.values()
    F=(14,13,11,7,224,208,176,112)
    assert gram(F)==gram(A)
    for h in live(A):
        assert tuple(choose(x,F)for x in stamp(h))==stamp(tuple(choose(x,Q) for x in h))
    X,Y=[sum(signatures(g,gold),())for g in (A,Q)]
    assert gram(X)==gram(Y)
    assert tuple(choose(x,F)for x in X)==Y
    print('One symplectic map for both templates and all 54 cuts. 128-output Gram equality.')
    for n,g in BANKS.items():
        cases=live(g)
        assert len(cases)==54
        count=0
        for v in cases:
            for a in MENU.values():
                z=step(v,*a)
                if z!=v:
                    assert [p for p,s,m in opportunities(v)if m==stamp(z)]==[a]
                    count+=1
        print(n,'menu hits identified against all offers plus idle',count)
        assert count==216
        canon=signatures(g,gold)
        assert len(canon)==64 and run(g,U[:-1])==g and run(g,U)==run(g,'Y')
        assert phase(n,run(g,U))==1
        k=5 if n=='E' else 8
        rows[n]=dict(good=audit(n,n,k),short=audit(n,n,k-1,'control'),common=audit(n,n,8),
            cross=audit(n,'U' if n=='E'else 'E',8))
    return rows
def color(g):
    M=gram(g);a=255;d=[0]*8
    for t in range(16):
        a=choose(a,M)
        for j in range(8):d[j]|=(a>>j&1)<<t
    out={}
    for v,k in zip(g,d):out[k]=out.get(k,0)^v
    return out
def lower():
    examples=[('E',(4,6),{65535:18}),('U',(6,3),{43690:77}),('U',(1,4),{43690:23,65535:23})]
    for n,p,want in examples:
        g=BANKS[n];u=step(g,*MENU['D']);v=step(g,*p)
        assert v!=g
        a,b=color(u),color(v)
        diff={k:d for k in set(a)|set(b)if(d:=a.get(k,0)^b.get(k,0))}
        assert diff==want
        print(n,'first D versus',p,'difference',{hex(k):x for k,x in diff.items()})
    assert not any(j and k and (j^k) for j,k in product(range(2),repeat=2))
def save(path,data):
    out=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
    path=Path(path)
    if '--record'in sys.argv:path.write_text(out)
    assert path.read_text()==out
if __name__=='__main__':
    lower()
    save('evidence/paths.json',laws())
    print('Joint continuation proof replayed.')
