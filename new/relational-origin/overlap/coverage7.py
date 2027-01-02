"""Every charged 7-circuit and every possible one-existing-reader arm.
A positive occurrence may pick a different guard from another occurrence
of the very same actor. This admits arbitrary unions of guarded arms."""
from rigid import graphs,bits,product
from collections import Counter
from pathlib import Path
import sys,json
def save(name,text):
    if '--write'in sys.argv:Path(name).write_text(text)
    assert Path(name).read_text()==text
def profile(H,source):
    hist=Counter();labeled=Counter();count=depth=0;best=0;example=[]
    def go(x,rows,word,guards,mask):
        nonlocal count,depth,best,example
        count+=1;depth=max(depth,len(word))
        if x in rows:
            if x==source:
                k=mask.bit_count();m,s=product(H,word)
                assert m in [0,127]
                hist[k]+=1
                if not m and not s or m==127: # either closing sign in odd case
                    labeled[k]+=1
                    if k>best:best=k;example=word
            return
        for i in bits(x):
            # For an arm desired at r, a guard must read differently at every
            # wrong hot cut of that same actor. Intersect separating columns.
            g=[];own=127
            for r,j,v in zip(rows,word,guards):
                if i!=j:
                    if x>>j&1:v&=x^r
                    if r>>i&1:own&=x^r
                if not(v and own):break
                g.append(v)
            else:go(x^H[i],rows+[x],word+[i],g+[own],mask|1<<i)
    go(source,[],[],[],0)
    return [count,depth,max(hist,default=0),best,hist[7],example]

if __name__=='__main__':
    bundle=[];audit=[]
    for k,(H,charge,labels)in enumerate(graphs()):
        res={x:profile(H,x)for x in range(1,128)if x.bit_count()%2==0}
        top=max(res,key=lambda x:res[x][3])
        biggest=max(v[2] for v in res.values())
        hits=sum(v[4]for v in res.values())
        if charge==36:assert biggest<=5
        assert bool(hits)==(k in (3,9))
        print(k,charge,'size',labels,'nodes',sum(v[0]for v in res.values()),'depth',max(v[1]for v in res.values()),'max raw',biggest,'max exact',res[top][3],'all-seven circuits',hits)
        bundle.append(dict(H=H,charge=charge,labels=labels,best=top,rows=res))
        for x,v in res.items():audit.append(' '.join(map(str,[k,*H,x,*v[:5]])))
    save('guard-audit.txt','\n'.join(audit)+'\n')
    save('guards.json',json.dumps(bundle,separators=(',',':'))+'\n')
