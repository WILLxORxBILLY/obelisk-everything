"""Protected local tag planes. The native evaluator supplies the specified wiring only."""
from route import bank
from slack import product,add,dot,apply
from resident import read,extract,diff,emit,combine,inv,profile,save,native,vec
import json

def run(n):
    J,E,U=bank(n)
    I=inv(J);u=(1<<n)-1
    def B(x,y):return dot(apply(J,x),y)
    # One physical tag plane per possible first socket, plus one uninstalled shadow.
    data=sorted(set(E+U))
    names=['v'+str(v) for v in data]+[s+str(i) for i in range(n+1) for s in 'ef']
    def pair(a,b):
        if a[0]==b[0]=='v':return B(int(a[1:]),int(b[1:]))
        return int(a[0]+b[0] in ['ef','fe'] and a[1:]==b[1:])
    z=['model Live {',' port '+vec(names),' compare = '+vec(vec(pair(a,b) for b in names) for a in names),
       '}','zero = other(v1,v1)']
    dual=[emit(z,profile(i,E)) for i in I]
    def through(y):return emit(z,combine(diff(v,y)for v in dual))
    def T(w,z0):return emit(z,f'turn({w},{z0})')
    def plus(a,b):return emit(z,f'other({a},{b})')
    receipt=[];answer=[];expected=[];restore=[];flags=[];meta=[]
    def trial(F,name,x,y,wire=None):
        X=emit(z,profile(apply(I,x),E))
        Y=wire if wire is not None else emit(z,profile(apply(I,y),E))
        V=['v'+str(v) for v in F]
        h=next(i for i,a in enumerate(F) if dot(a,x))
        j=next(j for j,a in enumerate(F) if B(a,F[h]))
        ds=[];ys=[];rs=[];marks=[];second=[]
        for i,v in enumerate(V):
            dest=(j if i==h else h) if name in ('swap','split') and i in (h,j) else i
            tag=n if i==h and name=='clone' else dest
            d=V[dest]
            a=plus(v,'e'+str(i));c=plus(d,'f'+str(tag))
            first=[] if name=='skip' and i==h else [a]
            mid=first+[X]
            pair=[d,c] if name!='split' or i not in (h,j) else [c]
            t=X
            for g in mid:t=T(g,t)
            result=t
            for g in pair:result=T(g,result)
            delta=plus(t,result)
            ds.append(delta)
            ys.append(emit(z,diff(delta,Y)))
            # Actual terminal tags stay outside the value reader. Undo is tested separately.
            for g in reversed(mid+pair):result=T(g,result)
            rs.append(plus(result,X))
            marks.append(i==tag and not (name=='skip' and i==h))
            second.append(F[dest])
        S=emit(z,combine(ds));D=emit(z,combine(ys))
        if name=='drop':S='zero';D='zero'
        receipt.append(S);answer.append(D);restore.extend(rs)
        expected.append(x)
        active=[v for i,v in enumerate(F) if marks[i] and dot(v,x)]
        if name=='split':active=list(F)
        if name=='drop':active=[]
        flags.append(int(name not in ('swap','clone','skip','drop','split')))
        meta.append(dict(frame='E' if F==E else 'U',trial=name,source=F,returned=second,
                         contact=list(map(int,marks)),x=x,y=y,expected=add(active),value=product(active,u,y)))
        return D
    for F in (E,U):
        for name in ('bound','clone','swap','skip','drop','split'):
            trial(F,name,u,2)
        x=17;y=2
        a=trial(F,'mask',x,y)
        trial(F,'again',x,product(F,x,y),through(a))
    read(z,'receipts',receipt,J);read(z,'answers',answer,J);read(z,'restored',restore,J)
    for i in range(n+1):
        for s in 'ef':z.append(f'read restoredTag{i}{s} = compare({s}{i},restored)')
    for i in range(n):
        z.append('read expected'+str(i)+' = '+vec((v>>i)&1 for v in expected))
        z.append(f'read match{i} = other(one,other(receiptsb{i},expected{i}))') if i else z.extend(
           ['read one = '+vec([1]*len(meta)), 'read match0 = other(one,other(receiptsb0,expected0))'])
    acc='match0'
    for i in range(1,n):
        acc=f'change({acc},match{i})'
    z+=['read accepted = '+acc,'read genuine = '+vec(flags),
        'refute covers(accepted,genuine)','prove force(accepted,1,genuine,"free")',
        'prove force(accepted,0,genuine,0)']
    t='\n'.join(z)+'\n'
    save('Live'+str(n)+'.obl',t)
    out=native(t)
    assert not any(extract(out,'restored',n))
    assert all(not any(out[f'restoredTag{i}{s}']) for i in range(n+1) for s in 'ef')
    for k,(r,s,y) in enumerate(zip(meta,extract(out,'receipts',n),extract(out,'answers',n),strict=True)):
        assert s==r['expected'] and y==r['value'] and out['accepted'][k]==int(s==r['x'])
        r['accepted']=bool(out['accepted'][k])
        assert r['accepted']==(bool(flags[k]) or r['trial']=='split')
    print(n,'| native checks',len(meta),'| receipt and product pairs',[(i['expected'],i['value']) for i in meta])
    print('Restored',len(restore),'joint inputs including all tags |',t.count('turn('),'turn occurrences including tests and undo')
    return meta
if __name__=='__main__':
    save('live.json',json.dumps([run(6),run(8)],separators=(',',':'))+'\n')
