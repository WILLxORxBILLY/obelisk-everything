"""Joint exact costs and certificates for once-only equal-grade stale presentation."""
from gate import *
from service import q
def freshness(n):
 Y=population(n)
 rows=[w['g'][:5]+w['g'][4:] for w in Y]
 E=[(i,j)for i,j in it.combinations(range(10),2)if any(v[i]==v[j]for v in rows)]
 clique=max((g for k in range(1,11)for g in it.combinations(range(10),k)if all(e in E for e in it.combinations(g,2))),key=len)
 colors=[0]*5+[1]*5 if n!=44 else [0,0,1,1,2,3,2,4,3,5]
 assert len(set(colors))==len(clique) and all(colors[i]!=colors[j]for i,j in E)
 assert all(v[4]==v[5]for v in rows)
 return dict(conflicts=E,clique=clique,colors=colors)
def chart():
 # The two layouts share the third coordinate on the pass space.
 zcode={}
 for z in Z0:
    for r in O+[s['final']for s in L]:
        new=r in O
        i=0 if new else 1
        v=roster(r,z)
        u,t,b,c=(B(H[k]^z,v[j])for k,j in [(0,i),(0,4),(1,3),(3,2)])
        assert bool(t and not(b if u else c))==(z==0)
        tag=r[i] in (1,2)
        beta=b&c
        assert beta==B(8,z)
        alpha=u^(int(tag)if not beta else 1)
        assert alpha==B(1,z)
        if not beta:assert (c==tag)and(tag^u==alpha)
        assert (z==231)==bool(u and not t and beta)
        code=alpha,1^t,beta
        assert zcode.setdefault(code,z)==z
 assert len(zcode)==8
 return [{'coordinates':list(i),'z':j,'q':q(j)} for i,j in sorted(zcode.items())]
def mapcount(n):
 Y=population(n);ans=[]
 for e in [0,1]:
    moved=0
    for h in Y:
        t=h['effects'][e]['permutation']
        i,j=ord(t[0])-65,t.index('*')-1
        w=h['w'];word=w[:4]+'E'*e+w[4:]
        S=set()
        for z in Z0:
            columns=[]
            for k in range(8):
                y=1<<k;v=y
                for a in numbers(word):v=T(H[a]^z,v)
                d=B(y,z)
                assert v==effect(word,y)^(((H[j]*d)^((B(y,H[i])^d)*z))if i>=0 else 0)
                columns.append(v)
            S.add(tuple(columns))
        assert len(S)==(8 if i>=0 else 1)
        moved+=i>=0
    ans.append(moved)
 return ans
def total(n,wit,c,broad,task,stale,fast=False):
 d=load('data/clock.json')[str(n)]['sizes'][:]
 if fast:
    assert broad and task==0 and n==44
    d=load('inputs/fast.json')['sizes'][:]
    d[-1]*=2
 # All figures at a stop including depth and branch. If stale, the stop also asks parity so far.
 early=8 if broad else 0
 seed=1 if wit else 2
 cap=n if not broad else 2*n
 if broad and task:
    cap=2*n+6*mapcount(n)[task-1]
 size=cap*2*(1+stale)
 # Charge the independent final change and optional early rollback.
 prefix=(9 if wit else 7+2)+early
 finish=(8+wit)*size+c*(size//2)
 low=[0]*8;high=low.copy()
 if stale:
    low=[0,0,0,0]+d[4:]
    high=low.copy()
    if n==44:
        low[1:4]=[1,2,3]
        high=low.copy()
 discount=2*int(stale and n==44 and not wit) # paired orientation support saves two labels across the two cuts
 return dict(terminal=size+int(broad),prefix=prefix,tail=finish,
          live=[seed*v for v in d],low=prefix+seed*(sum(d)+sum(low))+finish-discount,
          high=prefix+seed*(sum(d)+sum(high))+finish-discount)
def run():
 out={}
 for n in [2,16,44]:
    movers=mapcount(n)
    bills={}
    for w,c,b,t,s in it.product(range(2),[0,1,6,8],range(2),range(3),range(2)):
        if b and c==6:continue
        if not b and c==8:continue
        bills[f'{w},{c},{b},{t},{s}']=total(n,w,c,b,t,s)
    out[n]=dict(roles=freshness(n),movers=movers,prices=bills)
    print(n,'tag clique',out[n]['roles']['clique'],'movers',movers)
 out['coordinates']=chart()
 out['fast']=[total(44,w,1,1,0,0,True)for w in [0,1]]
 assert [r['low']for r in out['fast']]==[1801,1833]
 print('fixed minimum, original temporal / witness',out['fast'])
 save('bills',{str(k):v for k,v in out.items()})
if __name__=='__main__':run()
