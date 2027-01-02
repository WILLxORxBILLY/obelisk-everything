"""First appearance, two causal interventions and the sharp E bound."""
from walk import *
from lower import fixed,same
extra={'V':'07 41 01 35 70 07 06 70 07 61 13 70 03','E':'01 12 52 10 01 54 05 10 01 57 10 07','U':'01 12 43 10 01 16 10 01 46 63 10 03'}
words={n:parse(extra[n]) for n in 'EUV'}
def feature(M,i,j):
    h=walks(M)[3]
    return h[i],h[j],0
def setup():
    F=set();P=set();table={}
    for n,w in words.items():
        M=gram(opening(n))
        for k in range(len(w)+1):
            if k or n!='V':
                assert shape(M)not in table
                table[shape(M)]=n,k
            if k<len(w):
                e=w[k]
                assert M[e[0]]>>e[1]&1
                F.add(feature(M,*e));M=act(M,*e);P.add(feature(M,*e))
    assert not F&P
    return F,P,table
FW,BW,table=setup()
ALLOW=FW|BW
def permits(M):
    return [e for e in OFFERS if M[e[0]]>>e[1]&1 and feature(M,*e) in ALLOW]
def drop(w):return tuple(e for e in w[:-1] if e[1]not in w[0])
def test():
    yes=set();no=set();atlas=[];stats={}
    print(len(table),'unmarked shapes',len(ALLOW),'allowed pairs')
    for n,w in words.items():
        g=opening(n);M=gram(g)
        for k in range(len(w)+1):
            assert max(walks(M)[3])<1024
            if k or n!='V':
                atlas.append([n,k,M,permits(M)])
            for i,j in OFFERS:
                if M[i]>>j&1:(yes if (i,j)in permits(M) else no).add(feature(M,i,j))
            if k<len(w):M=act(M,*w[k])
    assert yes==ALLOW
    for bank,a in BANKS.items():
        R0=gram(a);q=[(a,())];D={};cnt=Counter();arcs=0;nb=Counter();cuts={}
        for g,w in q:
            M=gram(g)
            if M in D:assert D[M]==(g,w);continue
            D[M]=g,w
            n,d=table[shape(M)]
            for u in maps(M,M):
                assert all((u[i],u[j])==(i,j) for i,j in w)
            cuts.setdefault(shape(M),M)
            assert any(all(((R0[i]>>j)^(R0[u[i]]>>u[j]))&1==0 for i,j in OFFERS)
                       for u in maps(cuts[shape(M)],M))
            assert d==len(w)
            if d==0:assert set(permits(M))==set(legal(M))
            if d==len(words[n]):
                cnt[n]+=1
                p=w[0];x,y=w[-1];assert x==p[0]and y not in p
                assert w[-2]==p[::-1]
                assert tuple(e for e in w[:-1] if e[1] in p)==(p,p[::-1])*3
                r=a
                for e in w[:-1]:
                    assert not B(r[x],r[y])
                    r=step(r,*e)
                assert B(r[x],r[y]) and all(r[k]==a[k]for k in p)
                h=apply(a,drop(w));assert not B(h[x],h[y])
                assert all(r[k]==g[k]for k in R if k!=y)
                assert g[y]==r[x]^r[y]
                # The end of this reduced successful history fixes an actual response.
                for mu in maps(M,M):assert (mu[x],mu[y])==(x,y)
            links=permits(M);arcs+=len(links);back=0
            for e in links:
                f=step(g,*e);N=gram(f)
                assert e in permits(N)
                assert (feature(M,*e)in BW)==bool(w and e==w[-1])
                if w and e==w[-1]:
                    back+=1;assert D[N]==(f,w[:-1]);continue
                assert table[shape(N)][1]==d+1
                q.append((f,w+(e,)))
            nb[n,d,len(links)-back]+=1
            assert back==bool(d)
            assert (len(links)>back)==(d<len(words[n]))
        assert arcs==2*len(D)-2
        stats[bank]=[len(D),arcs,dict(cnt)]
        print('forward choices',sorted(nb.items()))
        print(bank,len(D),'states',arcs,'arcs',sorted(cnt.items()),'leaves')
    print('maximum feature',max(max(x)for x in yes|no))
    for n,w in words.items():
        g=opening(n);v=apply(g,w[:-1])
        print(n,fmt(w),'before',v,'after',apply(g,w),'deletion',apply(g,drop(w)))
    save('edge',dict(words=extra,forward=sorted(FW),reverse=sorted(BW),stats=stats,states=atlas))
    return yes,no
if __name__=='__main__':test()
