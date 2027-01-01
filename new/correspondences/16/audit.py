import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from blocks import *
from pathlib import Path
def read(p):return json.loads(Path(p+'.json').read_text())
M=read('fixed');ms=read('masks')
def scan():
 assert len(ms)==len(rows)==48 and len(M)==4
 obs=set();n=0
 for w,r,m in zip(W,rows,ms):
    a=w['a'];d,ends=r
    assert len(m)==3
    for ds in ends:
        assert ds[a,7]==d and list(ds.values()).count(d)==1
        odd=[i for i in range(9) if i!=a and sum(i==j for j,k in ds)%2]
        assert odd
        for i in range(9):assert not reduce(xor,(v for (j,k),v in ds.items() if i==j))
        n+=len(ds)+1
    assert all(sig(v,m) and sig(v,M) for v in bans(r))
    obs.update(bans(r))
 print('cuts',n,'forbidden',len(obs),'raw support',reduce(int.__or__,M).bit_count(),'weights',[m.bit_count()for m in M])
 for t in tags:
    V=enter(t,0);z=104
    assert [i for i in range(1,256)if all(not hit(i,b)for j,b in enumerate(V)if j!=7)]==[z]
    assert hit(z,128)and mul(z,z)==256
    assert all(mul(v,v)==0 for v in H)
    ds=[dict(steps(V))[grades(V).index(a),7] if hit(a,128)else next(d for w,(d,u) in zip(W,rows)if w['tag']==t and w['start'][w['a']]==a) for a in H[:4]]
    bad=set.union(*(bans((d,e[:1]))for w,(d,e)in zip(W,rows)if w['tag']==t))
    assert len(set(mask(i,ds)for i in range(16)))==16 and all(mask(i,ds) in bad for i in range(1,16))
    assert len(set(sig(mask(i,ds),M)for i in range(16)))==16
    print(t,'ABCD',ds,'images',[sig(v,M)for v in ds])
def solve(w,k,cut=False):
 dp=[[]]
 for j in range(1,len(w)+1):
    dp.append(min((dp[i]+[j] for i in range(max(0,j-k),j)if len(set(w[i:j]))==j-i and not(cut and i<4<j)),key=len))
 return dp[-1]
def check():
 seen=set();hist=Counter();rival=Counter();trip=[];covered=set()
 for t,w,i,V,ids in windows():
    R=V;g=tuple(grades(V));covered.add((t,ids[0],g))
    for k,a in enumerate(ids[:4],1):
        R=nexts(R)[a,7];u=w[i:i+k];P=tuple((x,7)for x in ids[:k])
        if (g,P)in seen:continue
        seen.add((g,P))
        if len(set(u[:min(k,3)]))<min(k,3):
            if k>3:continue
            if u[0]==u[1] or u[-1]==u[-2]:
                alt=(None,None)+P[2:] if u[0]==u[1] else P[:1]+(None,None)
            else:
                b=next(j for j,v in enumerate(V)if (v&255) in H and j!=ids[0]and hit(v,V[7]))
                alt=((b,7),P[1],(b,7))
            Q=V
            for e in alt:Q=nexts(Q)[e]
            assert Q==R and P!=alt
            rival['repeat'+str(k)]+=1
        elif k==2:
            assert [p for p,r in two(g)[gram(V)^gram(R)]]==[P]
            rival['unique pair']+=1
        elif k==3:
            D=two(g);L0=[];diff=set()
            for e,Q in nexts(R).items():
                for p,Y in D.get(gram(V)^gram(Q),[]):
                    path=p+(e,);T=V
                    for step in path:T=nexts(T)[step]
                    assert gram(T)==gram(R)
                    diff.add((T[7]^R[7])&255)
                    if (T[7]^R[7])&8==0:
                        assert grades(T)==grades(R)
                        L0.append(path)
                        assert (T[7]==R[7])==(path==P)
            assert set(L0)=={P,P[::-1]} and diff<={0,9,104}
            hist[tuple(sorted(diff))]+=1
            trip.append([t,u,g[7],sorted(diff)])
        elif k==4:
            # Exhaustive parity-preserving replacements on the eight non-target roles.
            for q in product([j for j,v in enumerate(V)if j!=7],repeat=4):
                if q==ids[:4] or any((q.count(v)-ids[:4].count(v))%2 for v in range(9)):continue
                s=V[7]
                for v in q:
                    if not hit(s,V[v]):break
                    s=mul(s,V[v])
                else:
                    if s==R[7]:break
            else:raise AssertionError((t,u,g))
            rival['four']+=1
 assert covered=={(w['tag'],w['a'],tuple(w['start']))for w in W}
 print('triple X differences',sorted(hist.items()),'other blocks',sorted(rival.items()))
 return trip
def routes():
 out=[]
 for word,p in words():
    w=label(word);V=enter('E',0);x=V[7]
    for j,a in enumerate(word):
        if j==4:assert not hit(V[7],100)
        move(V,grades(V).index(H[a]),7)
    assert V[7]==x^(256*p)
    out.append(dict(w=w,p=p,c=[solve(w,k,c) for c in [False,True]for k in [2,3]]))
 assert len(out)==44 and sum(len(set(u['w'][:4]))==4 for u in out)==16
 for n in [44,16]:
    for j in range(4):print(n,j,sorted(Counter(len(u['c'][j])for u in out if n==44 or len(set(u['w'][:4]))==4).items()))
 return out
def restoration():
 for t in tags:
    for m in range(256):
        base=enter(t,m)
        for w,p in words():
            V=base.copy()
            for j in w:move(V,grades(V).index(H[j]),7)
            assert V[7]==base[7]^(p<<8)
            for j in w[::-1]:move(V,grades(V).index(H[j]),7,True)
            assert V==base
            exitbank(t,V);assert V==roots(t,m)
 print('signed inversions',2*256*44)
if __name__=='__main__':
 scan();data=dict(trip=check(),routes=routes());restoration()
 out=json.dumps(data,separators=(',',':'))+'\n'
 if '--write'in sys.argv:Path('cases.json').write_text(out)
 assert Path('cases.json').read_text()==out
