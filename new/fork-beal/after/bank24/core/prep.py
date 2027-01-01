"""Endogenous routing of four actual post-hit taps. No transition table is an input."""
import pathlib,sys,os,subprocess,tempfile,json
from pathlib import Path
r=Path(__file__).resolve().parent
up=r.parent.parent/'dynamic23'
sys.path.insert(0,str(up))
from history import *
def labels24(vals):
    seen={}
    return [seen.setdefault(x,len(seen)) for x in vals]
def lookup(U,F):
    S=[mix(U,t) for t in range(16)]
    assert len(set(S))==16
    N=[[S.index(s^(u*pair(u,s))) for s in S] for u in U]
    seq=[labels24(F)]
    while True:
        q=seq[-1]
        R=labels24((a,*(q[n[i]] for n in N)) for i,a in enumerate(q))
        if R==q:break
        seq.append(R)
    return S,N,seq
def main():
    exe=Path(sys.argv[1]).resolve()
    orig=(up/'Contacts.obl').read_text()
    base=orig.split('read parity = ')[0]
    truth=next(k for k in orig.splitlines()if k.startswith('read truth = '))
    taps=['aa','bb','cc','dd']
    rows=[[pair(traces[w][s-1]['post'],h)for w in words]for s,h in [(2,68),(3,103),(6,103),(7,68)]]
    assert panel()==list(data['terms'].values())
    labels=[sum(x<<i for i,x in enumerate(t))for t in zip(*rows)]
    assert set(labels)==set(range(16))
    reps=[labels.index(k)for k in range(16)]
    F=[data['terms'][words[i]] for i in reps]
    assert list(data['terms'].values())==[F[z]for z in labels]
    U=[1,16,32,4];S,N,Q=lookup(U,F)
    assert [len(set(q))for q in Q]==[2,12,15,16]
    L=[base,truth,'refute covers([aa,bb],truth)','refute derive([cc,dd],truth)',
       'prove force(zero,0,truth,"free")','prove force(zero,1,truth,"infeasible")',
       'prove covers([aa,bb,cc,dd],truth)','prove derive([aa,bb,cc,dd],truth)']
    menu=[(1,36),(2,68),(2,103),(3,103),(6,68),(6,103),(7,68)]
    for j,(s,h) in enumerate(menu):
        L+=['read test%d = compare(%s,s%d)'%(j,plus('p%d'%i for i in indices(h)),s)]
    order=list(dict.fromkeys(labels))
    L+=['prove force([aa,bb,cc,dd],%d,truth,%d)'%(i,F[j])for i,j in enumerate(order)]
    L+=['refute covers('+array(taps[:i]+taps[i+1:])+',truth)'for i in range(4)]
    L+=['leftTap = other(p2,p6)','rightTap = other(other(p0,p1),other(p2,other(p5,p6)))']
    seen={w:'v%d'%i for i,w in enumerate(data['words'][1:])}
    V=['p0','p4','p5','p2']
    for j,i in enumerate(reps):
        w=words[i]
        for k,(s,a,u) in enumerate(zip([2,3,6,7],['leftTap','rightTap','rightTap','leftTap'],V)):
            v=seen[w[:s]]
            L+=['l%da%d = other(turn(%s,%s),%s)'%(j,k,a,v,v),
                'r%da%d = other(turn(%s,l%da%d),l%da%d)'%(j,k,u,j,k,j,k)]
        L+=['z%d = '%j+plus('r%da%d'%(j,k)for k in range(4))]
    L+=['case cell = '+array('z%d'%j for j in range(16))]
    for i in range(8):L+=['read o%d = compare(p%d,cell)'%(i,i)]
    for k,v in enumerate(V):
        L+=['case image%d = '%k+array('turn(%s,z%d)'%(v,j) for j in range(16))]
        L+=['read act%dp%d = compare(p%d,image%d)'%(k,i,i,k)for i in range(8)]
    acts=array('turn('+u+')'for u in V)
    L+=['read signs = '+array(F),
        'refute reuse(cell,signs,'+acts+')',
        'prove reuse(cell,[o0,o1,o2,o3,o4,o5,o6,o7],'+acts+')',
        'refute compile(cell,signs,'+acts+',15)',
        'prove compile(cell,signs,'+acts+',16)']
    vals,out=run(exe,'Cell','\n'.join(L)+'\n')
    assert all(vals[k]==col for k,col in zip(taps,rows))
    assert [vals['z%d'%i]['coord']for i in range(16)]==S
    probes=[vals['test%d'%j]for j in range(7)]
    assert probes==[[pair(traces[w][s-1]['post'],h)for w in words]for s,h in menu]
    signatures=list(zip(*(vals['o%d'%i]for i in range(8))))
    assert len(set(signatures))==16
    actions=[[signatures.index(t)for t in zip(*(vals['act%dp%d'%(k,i)]for i in range(8)))]for k in range(4)]
    assert actions==N
    assert out['judgments'][-1]['evidence']['class_of']==list(range(16))
    print('Native signs',F,'labels',labels,'reps',reps)
    print('Profiles',S,'class counts',[len(set(v))for v in Q])
    save('cell.json',dict(native=out,taps=rows,labels=labels,representatives=reps,signs=F,states=S,actions=actions,menu=menu,probes=probes,rounds=Q))
if __name__=='__main__':main()
