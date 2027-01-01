"""Turn the current paid actor by the initial profile, then form the post-hit comparison."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from stream import *
from collections import Counter
P=data['words'];F=data['signed'][-1];G=[states[f]['grade']for f in F]
K={w:i for i,w in enumerate(P)}
ids=range(len(P))
N=[[K.get(w+a,i)for a in abc]for i,w in enumerate(P)]
def add(S,x):return S|{s^x for s in S}
def trial(p):
    h=[0];H=[0];W=[frozenset([0])];T=[frozenset([0]) for _ in P]
    for i in range(1,len(P)):
        w=P[i];u=axes[abc.index(w[-1])]
        a=u^(pair(p,u)*p) if w[-1]!='E' else 0
        h.append(pair(a,G[i])*(a^G[i]));H.append(a)
        W.append(add(W[K[w[:-1]]],h[i]))
        for k in range(len(w)):
            r=K[w[:k]];T[r]=add(T[r],h[i])
    L=[u&v for u,v in zip(W,T)]
    inc=[tuple(int(i!=j and h[j]not in W[i])for j in n)for i,n in enumerate(N)]
    q=labels(zip(F,inc));Q=[q]
    while True:
        nxt=labels((c,tuple(q[j]for j in n))for c,n in zip(q,N))
        if nxt==q:break
        q=nxt;Q.append(nxt)
    I=[q.index(c)for c in sorted(set(q))]
    z=[sum(G[i]==G[j]for j in I[:c])for i,c in enumerate(q)]
    assert labels(zip(F,T))==F and labels(zip(G,z))==q
    assert len(set(zip(q,F,L)))==len(set(zip(F,L)))
    return dict(p=p,h=h,H=H,W=W,T=T,L=L,inc=inc,q=q,rounds=Q,I=I,z=z,
        counts=[len(I),len(set(zip(F,L))),max(z)+1])
def audit():
    entries=[trial(p)['counts'] for p in range(256)]
    x=trial(128)
    globals().update(x)
    assert counts==[125,137,17]
    for p in [0]+axes+[128]:print('probe',p,'closure, intersection, maximum at grade',entries[p])
    print('all probes strict',sum(a<b for a,b,c in entries),'five-bit',sum(c>16 for a,b,c in entries))
    print('root rounds',[len(set(u))for u in rounds], 'grade buckets',sorted(Counter(G[i]for i in I).items()))
    print('old buckets',Counter(Counter(F[i]for i in I).values()))
    print('first split',next((i,j,P[i],P[j])for j in ids for i in range(j)if F[i]==F[j]and q[i]!=q[j]))
    for i in ids:
        for a,j in enumerate(N[i]):
            v=I[q[i]]
            assert inc[i][a]==inc[v][a] and q[j]==q[N[v][a]]
            assert add(L[i],h[j] if j!=i else 0)&T[j]==L[j]
    assert F[27]==F[41] and q[27]==q[41] and L[27]=={0,227} and L[41]=={0,67}
    for i in (27,41):
        assert [s[len(P[i]):]for s in words if s.startswith(P[i])]==['DC']
        d=N[i][3];c=N[d][2]
        assert (N[i][2],h[d],h[c],inc[i][3],inc[d][2])==(i,160,67,1,0)
    print('witness',[(P[i],F[i],q[i],sorted(L[i]))for i in [27,41]])
    save('moving.json',dict(P=P,F=F,G=G,N=N,probes=entries,**{k:v if k not in ['W','L','T']else list(map(sorted,v))for k,v in x.items()}))
def acquisition():
    src=['model Moving {',' port '+array('p'+str(i)for i in range(8)),' compare = '+array(form),'}']
    for i,a in enumerate(axes[:4]):
        src+=['a'+abc[i]+' = '+plus('p'+str(k)for k in indices(a)),'m'+abc[i]+' = turn(p7,a'+abc[i]+')']
    src+=['blank = other(p7,p7)','g0 = other(p7,blank)','h0 = other(blank,blank)']
    for i,w in enumerate(P[1:],1):
        a=w[-1];u='g'+str(K[w[:-1]])
        src+=['g%d = '%i+('turn(a'+a+','+u+')'if a!='E'else 'other('+u+',blank)'),
              'h%d = '%i+('produce(m'+a+',g%d)'%i if a!='E'else 'other(blank,blank)')]
    src+=['case bank = '+array('h'+str(i)for i in ids),'read unit = '+array([1]*231)]
    for i in range(8):
        src+=['read a%d = compare(p%d,bank)'%(i,i),'read b%d = '%i+array(pair(1<<i,v)for v in h),
              'prove force(unit,1,other(a%d,b%d),0)'%(i,i)]
    for k,y in [('original',F),('closure',q),('larger',labels(zip(F,L))),('atTwin',[int(f==q[27])for f in q]),('latent',[int(67 in t)for t in L]),('denyC',[int(N[i][2]==i)for i in ids])]:
        src+=['read '+k+' = '+array(y)]
    src+=['prove covers(larger,closure)','refute covers(closure,larger)','refute covers(original,closure)',
          'prove force(atTwin,1,latent,"free")','prove force(atTwin,1,denyC,1)']
    vals,r=run(pathlib.Path(sys.argv[1]).resolve(),'Moving','\n'.join(src)+'\n')
    assert [sum(vals['a%d'%i][j]<<i for i in range(8))for j in ids]==[mix(form,v)for v in h]
    return r
if __name__=='__main__':
    audit()
    save('moving-native.json',acquisition())
