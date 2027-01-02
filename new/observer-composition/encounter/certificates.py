"""Exact minimum number of individual incidence answers in an opening grant."""
from walk import *
from itertools import chain
entries=list(combinations(R,2))
def read(M,p):
    return sum(((M[p[i]]>>p[j])&1)<<h for h,(i,j)in enumerate(entries))
def minimum(F):
    basic=[]
    for d in sorted(F,key=lambda x:(x.bit_count(),x)):
        if not any(d&b==b for b in basic):basic.append(d)
    live=(1<<len(basic))-1
    clear=[sum(1<<j for j,d in enumerate(basic) if not d>>i&1) for i in range(28)]
    def search(ix,m,skip):
        if not ix:return m
        room=budget-m.bit_count()
        if not room:return
        H=basic[(ix&-ix).bit_length()-1]&~skip
        while H:
            x=H&-H;H-=x
            answer=search(ix&clear[x.bit_length()-1],m|x,skip)
            if answer:return answer
            skip|=x
    for budget in range(29):
        z=search(live,0,0)
        if z:
            assert all(z&u for u in F)
            return budget,fmt([e for h,e in enumerate(entries)if z>>h&1]),len(basic)
def permute(M):
    for i,j in OFFERS:
        if M[i]>>j&1 and (i,j)not in legal(M):
            for p in permutations([k for k in R if k not in(i,j)]):
                yield read(M,(i,j)+p)
if __name__=='__main__':
    rows=json.loads(Path('evidence/atlas.json').read_text())['states']
    bad=set(chain.from_iterable(permute(tuple(z['gram']))for z in rows))
    print('distinct rooted refusals among positive proposals',len(bad))
    for n,w in W.items():
        x,y=w[0];G=gram(opening(n))
        P=(x,y)+tuple(k for k in R if k not in (x,y))
        m=read(G,P)
        D={q^m for q in bad};assert min(D)>0
        print(n,P,minimum(D))
