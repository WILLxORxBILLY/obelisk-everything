"""A single tagged ingress and a single tagged return on orthogonal data banks.
A second return with a prescribed bare actor is unnecessary."""
from resident import native,save,vec,inv,diff,emit,combine
from route import bank
from slack import apply,dot,product,add
import json

def run(n):
    J,E,U=bank(n);invJ=inv(J);ones=(1<<n)-1
    V=sorted(set(E+U))
    names=[s+str(i) for s in 'ab' for i in V]+[s+str(i) for i in range(n+1) for s in 'ef']
    def pairing(a,b):
        if a[0]==b[0] and a[0] in 'ab':return dot(apply(J,int(a[1:])),int(b[1:]))
        return int(a[0]+b[0] in ['ef','fe'] and a[1:]==b[1:])
    z=['model Clean {',' port '+vec(names),' compare = '+vec(vec(pairing(a,b) for b in names) for a in names),
       '}','zero = other(a1,a1)']
    def val(s,x):return combine(s+str(i) for i in E if i&x)
    def T(a,x):return emit(z,f'turn({a},{x})')
    def plus(x,y):return emit(z,f'other({x},{y})')
    def snap(l,items):
        z.append('case '+l+' = '+vec(items))
        for k,v in enumerate(invJ):z.append(f'read {l}{k} = compare('+val('b',v)+','+l+')')
    bdual=[emit(z,val('b',v)) for v in invJ]
    def feed(x):return emit(z,combine(diff(v,x) for v in bdual))
    trials=[];receipts=[];answers=[];cleared=[]
    def trial(F,name,x,y,target=None):
        t=emit(z,val('a',apply(invJ,x)))
        h=target or emit(z,val('b',apply(invJ,y)))
        ds=[];ys=[];true=[];contacts=[]
        k=next(i for i,v in enumerate(F) if dot(v,x))
        j=(k+1)%n
        for i,v in enumerate(F):
            u=j if name=='swap' and i==k else k if name=='swap' and i==j else i
            port=n if name=='clone' and i==k else u
            o=plus('a'+str(v),'e'+str(i))
            c=plus('b'+str(F[u]),'f'+str(port))
            A=o if name!='omitFirst' or i!=k else 'zero'
            R=c if name!='omitLast' or i!=k else 'zero'
            start=t
            if name=='stale' and i==k:
                start=plus(t,'e'+str(n));R=plus('b'+str(v),'f'+str(n))
            after=T(A,start)
            result=T(R,after)
            ds.append(result)
            ys.append(emit(z,diff(result,h)))
            back=T(A,T(R,result))
            cleared.append(plus(back,start))
            valid=i==port and A!='zero' and R!='zero' and not (name=='stale' and i==k)
            contacts.append(int(valid))
            if valid and dot(v,x):true.append(v)
        s=emit(z,combine(ds));yout=emit(z,combine(ys))
        receipts.append(s);answers.append(yout)
        expected=add(true);out=product(true,ones,y)
        if name=='stale':expected=x;out=product(F,x,y)
        trials.append(dict(frame='E' if F==E else 'U',trial=name,x=x,y=y,contact=contacts,
                           result=out,receipt=expected,genuine=add(true)==x))
        return yout
    for F in E,U:
        for name in ('bound','clone','swap','omitFirst','omitLast','stale'):trial(F,name,ones,2)
        a=trial(F,'select',17,2)
        trial(F,'again',17,product(F,17,2),feed(a))
    snap('sent',receipts);snap('response',answers)
    z.append('case restored = '+vec(cleared))
    for v in names:z.append(f'read clear{v} = compare({v},restored)')
    z.append('read one = '+vec([1]*len(trials)))
    accept=''
    for k in range(n):
        z.append(f'read want{k} = '+vec((r['x']>>k)&1 for r in trials))
        z.append(f'read pass{k} = other(one,other(want{k},sent{k}))')
        accept=f'change({accept},pass{k})' if accept else f'pass{k}'
    z+=['read passAll = '+accept,'read real = '+vec(int(r['genuine']) for r in trials),
        'read inScope = '+vec(int(r['trial']!='stale') for r in trials),
        'prove force(inScope,1,other(real,passAll),0)','refute covers(passAll,real)',
        'prove force(passAll,1,real,"free")']
    t='\n'.join(z)+'\n'
    save('Clean'+str(n)+'.obl',t)
    o=native(t)
    assert all(not any(o['clear'+v]) for v in names)
    for i,row in enumerate(trials):
        for channel,key in [('sent','receipt'),('response','result')]:
            assert add(o[channel+str(k)][i]<<k for k in range(n))==row[key]
        assert bool(o['passAll'][i])==(row['receipt']==row['x'])
    print(n,'| actual clean-bus transfers',[(r['receipt'],r['result']) for r in trials])
    print('All',len(cleared),'reversals checked against',len(names),'probes | clean and stale controls |',t.count('turn('),'turns')
    return trials
if __name__=='__main__':save('clean.json',json.dumps([run(6),run(8)],separators=(',',':'))+'\n')
