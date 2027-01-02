"""Breadth-first character closure with at most two taps, or with full logging."""
from cells import *
def rank(M):
    # lower by a nonzero prime minor, upper by lifting row relations on free columns
    p=1000003
    m,n=M.shape; piv=[];row=[];z=M%p
    for i in range(n):
        k=len(piv)
        nz=np.flatnonzero(z[k:,i])
        if len(nz)==0:continue
        j=k+int(nz[0]);z[[j,k]]=z[[k,j]]
        z[k]=z[k]*pow(int(z[k,i]),-1,p)%p
        f=z[:,i].copy();f[k]=0
        z=(z-f[:,None]*z[k])%p;piv.append(i)
    for j in set(range(n))-set(piv):
        for d in range(1,301):
            v=np.zeros(n,np.int64);v[j]=d
            v[piv]=(-d*z[:len(piv),j]+p//2)%p-p//2
            if not (M@v).any():break
        else:raise ValueError('lift failed')
    return len(piv)
def audit():
    out={}
    plus=[106,108,120,126,131,133,145,151]
    minus=[107,109,121,127,130,132,144,150]
    t=np.array([(x in plus)-(x in minus) for x in even])
    assert (C@t==-8*t).all()
    weights=L@t
    assert (weights@L==896*t).all()
    print('late lift',np.unique(weights,return_counts=True))
    for name in ['pair','tape']:
        store={0:([],[]),1:([],[0])}
        first={};table=[]
        one=store.copy()
        for n in range(7):
            labels=sorted(store)
            index=[even.index(x) for x in labels if x in even]
            mat=1-2*A[np.ix_(labels,even)]
            if n<=5:assert not (mat@t).any()
            for j,x in enumerate(labels):
                if x in plus+minus and not first:
                    w,reads=store[x];first=dict(actor=x,word=w,taps=reads)
                    for i in V:
                        a=i;k=0
                        for h,u in enumerate(w+[None]):
                            if h in reads:k^=B[1][a]
                            if u:a=turn(u,a)
                        assert k==B[x][i]
                    assert abs(mat[j]@t)==16
            table.append([n,len(labels),len(index),rank(R[index]),rank(mat)])
            nxt=store.copy()
            for x,(w,reads) in store.items():
                for i in E:
                    v=turn(i,x);u=[1+k for k in reads]
                    nxt.setdefault(v,([i]+w,u))
                    if name=='tape' or len(u)<2:nxt.setdefault(v^1,([i]+w,[0]+u))
            single=one.copy()
            for x,(w,reads) in one.items():
                for i in E:
                    v=turn(i,x);u=[1+k for k in reads]
                    single.setdefault(v,([i]+w,u))
                    nxt.setdefault(v^1,([i]+w,[0]+u))
            one=single
            store=nxt
        assert table[-1][-1]==135 and table[-2][-1]==(131 if name=='pair' else 133)
        print(name,table,first)
        if name=="pair":archive={x:one[x] if x in one and len(one[x][0])<=6 else v for x,v in store.items()}
        out[name]=dict(first=first,table=table)
    # give a combination procedure using at most 6 turns per experiment
    store=archive;basis=[];piv={}
    for label in sorted([x for x in store if len(store[x][0])<=6 and len(store[x][1])<=2],key=lambda x:(x in even,len(store[x][1]),x)):
        v=(1-2*A[label,even])%1009
        for i,r in piv.items():v=(v-r*v[i])%1009
        if v.any():
            k=int(np.flatnonzero(v)[0]);piv[k]=v*pow(int(v[k]),-1,1009)%1009
            basis.append([label,*store[label]])
    return dict(**out,late=[plus,minus],basis=basis)
if __name__=='__main__':
    data=audit()
    assert len(data['basis'])==135 and sum(x in even for x,_,_ in data['basis'])==50
    Path('data/deadline.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
# Check every decoded label, full positivity and contrast, and both chart lifts.
    for label,w,reads in data['basis']:
        assert len(w)<=6 and len(reads)<=2
        for x in E:
            v=x;k=0
            for h,j in enumerate(w+[None]):
                if h in reads:k^=B[1][v]
                if j:v=turn(j,v)
            assert k==B[label][x]
    panel=json.loads(Path('data/panel.json').read_text())
    U=json.loads(Path('data/cells.json').read_text())
    for laws,w,(i,j) in [(data['late'],data['pair']['first']['word'],(2,6)),(U['trade'],[2,4],(0,2))]:
        t=np.array([(x in laws[0])-(x in laws[1])for x in even])
        m=L@t
        assert np.array_equal(np.unique(m,return_counts=True),[[-2,0,2],[1792,8512,1792]])
        J=[];scores=[]
        for x in even:
            h=[x]
            for a in w:h.append(turn(a,h[-1]))
            def law(v):
                k=int(panel['K'][v^1])
                assert k==8*(1-2*B[1][v])
                return [2,223+15*k//8,225-15*k//8]
            p,r=map(law,[h[i],h[j]])
            assert min(p+r)>0 and sum(p)==sum(r)==450
            J.append(np.outer(p,r).ravel())
            scores.append([B[1][h[i]],B[1][h[j]]])
        for a in laws:assert np.array_equal(np.sum([scores[even.index(x)]for x in a],axis=0),[4,4])
        assert abs(t@J).sum()*225==2*8*450**2
        assert abs((m//2)@L@J).sum()*1125==2*1792*10*450**2
    print('Both triple channels positive, every basis path valid, exact variation 1/225 and 1/1125.')
    t=np.array([(x in data["late"][0])-(x in data["late"][1])for x in even]);m=L@t
    swap=np.array([[int(i^j==1) for j in O]for i in O],np.int64)
    signs=1-2*A[O,:]
    assert swap.sum()==56 and (swap@swap@swap==swap).all()
    assert ((signs*(swap@signs)).sum(0)==56*(1-2*A[1])).all()
    W=[]
    for x in even:
        seq=[x]
        for a in data['pair']['first']['word']:seq.append(turn(a,seq[-1]))
        v=1-2*B[1][seq[-1]]
        W.append(np.outer(law(seq[2]),[15+7*v,15-7*v]).ravel())
    assert abs(t@W).sum()*225==2*8*450*30*7
    assert abs((m//2)@L@W).sum()*1125==2*1792*10*450*30*7
