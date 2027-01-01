"""Execute a single RUN permutation at every tick with no phase input. Four tariffs."""
from bench import *
K0=28
tp=load('data/trace')['plans'][-1]
blocks=[]
for j in range(K0):
    block={}
    for w,v in zip(F,tp['labels']):
        if v==j:block.setdefault(I[w],{})[S[w][1]+1]=names[w]
    blocks.append(block)
def size(i):return len((U[i]['words'][0] or U[i]['words'][1])[0])
def orders():
    base=[];mirror=[];opp=[];work=[]
    for b,(f,r) in zip(blocks,tp['routes']):
        a=r+[I[F[f]]];assert sorted(b)==sorted(a) and len(b[a[-1]])==1
        base.append([a,a])
        x=sorted(a,key=lambda i:(-len(b[i]),-size(i)))
        mirror.append([x,x])
        h=sum(len(g)==2 for g in b.values())
        work.append([x,x[:h][::-1]+x[h:][::-1]])
        p=x[-1:]+x[:-1]
        opp.append([p,p[::-1]])
    return {'studio':base,'mirror':mirror,'cross':opp,'work':work,'fast':load('data/routes')}
# Public receiver codes. The two trees can differ, including in which support is left out.
Q=556
test=K0;view=test+Q;clean=view+h;cap=clean+Q;popbase=cap+h;N=popbase+h
assert N==3600
def forest(plan,side):
    first=[];nodes=[];who={};n=test if not side else clean
    for j,(block,orders) in enumerate(zip(blocks,plan)):
        a=orders[side]
        assert sorted(a)==sorted(block)and len(block[a[-1]])==1 and 2<=len(a)<=21
        first.append(n)
        for pos,i in enumerate(a[:-1]):
            e={t:view+y for t,y in block[i].items()}
            e[0]=n+1 if pos<len(a)-2 else view+next(iter(block[a[-1]].values()))
            for t,y in e.items():
                assert y not in who
                who[y]=(n,i,t)
            nodes.append((n,i,e));n+=1
    assert len(nodes)==Q and len(who)==Q+h-K0
    return first,nodes,who
def audit(plan):
    # source not inspected at any pure state. Spill slots reuse idle capture codes
    # only on *unreachable RUN inputs*. Never visited by an admissible trace.
    f,g=[forest(plan,q)for q in range(2)]
    fixed={**dict(enumerate(f[0])),**{v:k for k,v in enumerate(g[0])}}
    gate={}
    for rev,tree in enumerate([f,g]):
        t=cap
        for n,i,e in tree[1]:
            out=list(e.values());entry=[n]+list(range(t,t+len(e)-1))
            t+=len(e)-1
            for j in range(len(e)):
                x=out[j]if rev else entry[j]
                dest=[];channel=i
                for tr in [0,1,2]:
                    y=e.get(tr,e[0]);u=out.index(y)
                    p=u if j==0 else 0 if j==u else j
                    dest.append(entry[p]if rev else out[p])
                assert x not in gate and x not in fixed
                gate[x]=(channel,dest)
        assert t==cap+h-K0
    def mapof(key):
        p=list(range(N))
        for x,y in fixed.items():p[x]=y
        for x,(i,targets)in gate.items():p[x]=targets[contact(key,i)]
        assert len(set(p))==N
        return p
    # Actual two-register recoding, including the empty boundary rearm.
    seal={(None,cap+a):(S[w],tp['labels'][a]) for a,w in enumerate(F)}
    discharge={v:(None,popbase+x-cap)for (t,x),v in seal.items()}
    assert len(seal)==len(discharge)==h
    by={};cases=[];joint=set();split=set()
    for i in range(h):by.setdefault(S[F[i]],[]).append(i)
    for key in [None]+R:
        pi=mapof(key)
        for a in by.get(key,[]):
            w=F[a];j=tp['labels'][a]
            supply=w;code=cap
            while True:
                joint.add((None,code));split.add((code,supply))
                if not supply:break
                code=cap+names[F[code-cap]+supply[0]];supply=supply[1:]
            t,off=seal[None,code];assert (t,off)==(key,j)
            vis=[];out=None
            for step in range(43):
                joint.add((key,off));split.add((off,key))
                assert off<cap and (off>=K0 or off==j)
                if view<=off<clean:assert off==view+a;out=len(vis)
                if off in gate:
                    u=gate[off][0];vis.append([u,contact(key,u)])
                off=pi[off]
                if off==j:break
            else:raise ValueError
            assert out and out<=20 and len(vis)-out<=20
            cases.append((a,out,len(vis)-out))
            t,code=discharge[t,off]
            while True:
                joint.add((t,code));split.add((code,supply))
                if code==popbase:break
                rec,actual=pop(addr(F[code-popbase]))
                code=popbase+names[word(rec)];supply=actual+supply
            code={popbase:cap,cap:popbase}[code]
            assert (code,t,supply)==(cap,None,w)
    cases.sort();assert [a for a,p,q in cases]==list(range(h))
    assert len(joint)==4*h+sum(p+q for a,p,q in cases)
    assert len(split)==len(joint)+2*sum(map(len,F))
    tally=lambda fun:max(fun(len(F[a]),p,q)for a,p,q in cases)
    return dict(depth=[[p,q]for a,p,q in cases],work=[sum(p for a,p,q in cases),sum(q for a,p,q in cases)],
        reads=tally(lambda l,p,q:p+q),ticks=tally(lambda l,p,q:2*l+p+q+4),
        peak=[max(x[d] for x in cases) for d in (1,2)],orders=plan)
def main():
    out={}
    for k,plan in orders().items():
        x=audit(plan);out[k]=x
        print(k,[(u,x[u])for u in ('peak','reads','work','ticks')])
    assert out['mirror']['ticks']==50 and out['mirror']['work']==[7472]*2
    assert out['work']['reads']==31 and out['work']['work']==[7472]*2
    assert out['cross']['reads']==22 and out['fast']['ticks']==37
    assert sum(len(a)*len(a[0])for (a,u),_ in groups)==3123
    assert sum(len(a)for (a,u),_ in groups if len(a[0])<=2)==30
    assert sum(len(a)+len(b)for (a,u),(b,v)in groups if len(a[0])<=2)==30
    print('Checked RUN permutation entries',len(out)*(len(R)+1)*N)
    emit('cycles',out)
if __name__=='__main__':main()
