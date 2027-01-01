"""Native terms for the original E and U installations and all 44 hit words."""
from law import *
from programs import names,ports,J,run,emit,vec

def test(t):
    roots=ROSTER[t]
    z=ports(J,names(8),roots)
    memo={}
    def put(expr):
        if expr not in memo:memo[expr]=emit(z,expr)
        return memo[expr]
    cmp=lambda i,j:put(f'compare({i},{j})')
    step=lambda i,j:put(f'turn({i},{j})')
    prod=lambda i,j:put(f'produce({i},{j})')
    plus=lambda i,j:put(f'other({i},{j})')
    G=names(8)
    good=[cmp(G[0],G[1])]
    G.append(prod(G[0],G[1]))
    bad=[cmp(G[8],G[6])]
    G[8]=plus(G[8],G[6])
    for i,j in pin(t)[1]:
        good.append(cmp(G[i],G[j]));G[j]=step(G[i],G[j])
    good.append(cmp(G[X],G[A]));G.append(prod(G[X],G[A]))
    witnesses=[G[pin(t)[0].index(x)]for x in H]
    q=witnesses[4]
    terms={};old=[];changed=[];transported=[];drops=[];rises=[];pre=[];post=[];expected=[]
    for request in WIDE:
        x=G[X];v=start(t)
        for k,a in enumerate(request):
            y=witnesses[a]
            if k==4:
                bad.append(cmp(q,x))
                x=step(q,x)
                terms[x]=v[X][0]
                old.append(cmp(q,x))
                good.append(cmp(y,q))
            good.append(cmp(y,x))
            prior=x;x=step(y,x)
            before=row(v)[X]
            v=trace(v,[(pin(t)[0].index(H[a]),X)])
            terms[x]=v[X][0]
            pre.append(cmp(G[W],prior));post.append(cmp(G[W],x))
            expected.append(int(before<row(v)[X]))
            if before>row(v)[X]:
                drops.append(cmp(G[W],prod(y,prior)))
                rises.append(cmp(G[W],prod(y,x)))
            if k==4:
                changed.append(cmp(q,x))
                transported.append(cmp(step(y,q),x))
    for key,values in [('hits',good),('miss',bad),('initial',old),('live',changed),('moved',transported),
                       ('productBefore',drops),('productAfter',rises),('before',pre),('after',post),
                       ('ones',[1]*len(pre)),('riseExpected',expected)]:
        z.append('read '+key+' = '+vec(values))
    z+=['read increase = change(other(ones,before),after)',
        'prove force(other(hits,hits),0,hits,1)',
        'prove force(other(miss,miss),0,miss,0)',
        'prove force(other(initial,initial),0,initial,0)',
        'prove force(initial,0,live,1)',
        'prove force(initial,0,moved,0)',
        'prove force(other(productBefore,productBefore),0,productBefore,0)',
        'prove force(productBefore,0,productAfter,1)',
        'prove force(increase,1,riseExpected,1)',
        'prove force(increase,0,riseExpected,0)']
    ans=run(z,'Refusal'+t)
    for k,x in terms.items():assert ans[k]['answers']==[B[x][u]for u in roots]
    assert ans['initial']==ans['moved']==[0]*44 and ans['live']==[1]*44
    assert ans['increase']==expected and sum(expected)==132
    assert ans['productBefore']==[0]*132 and ans['productAfter']==[1]*132
    print(t,len(terms),'distinct computed target terms. All 44 scripts, 352 hits, 44 refusals, 132 W rises, 132 positive product conflicts')
if __name__=='__main__':
    for t in ROSTER:test(t)
