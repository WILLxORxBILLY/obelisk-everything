"""Eliminate the pickBit probe with matched atoms, then use the finite core's decoders in the fold."""
from fold import D,P,Counter,json
import discover
from discover import Core,native
discover.OUT=D/'native'
discover.OUT.mkdir(exist_ok=True)
core=Core()
def repair(name,left,right):
    n=len(left)
    result=[];extra=0
    for i in range(0,n,256):
        a,b=left[i:i+256],right[i:i+256]
        width=len(a)
        dec=core(name+'_'+str(i),records=list(range(width))*2,targets=a+b,probes=[[0]*width+[1]*width])
        labels=dict(zip(dec['target_ids'],a+b))
        r=dec['repair']
        assert r['sufficient']
        extra=max(extra,r['minimum'])
        if not r['minimum']:
            z=core('apply'+name+'_'+str(i),op='apply',program=r['decoder'],ids=r['record_ids'])['outputs']
            assert len(z)==width*2 and z[:width]==z[width:]
            result.extend(labels[k] for k in z[:width])
    return extra,result
terms=[None];totals=Counter();perm=[];cases=[];out={}
for j,line in enumerate((D/'kernel.out').read_text().splitlines(),1):
    op,a,b=line.split();a,b=int(a),int(b)
    if op=='E':z={b:(0,a)}
    elif op=='M':z={i:(t+b,r) for i,(t,r) in terms[a].items()}
    elif op=='S':
        assert terms[a].keys().isdisjoint(terms[b])
        z=terms[a]|terms[b]
    elif op=='C':
        x,y=terms[a],terms[b];assert x.keys()==y.keys()
        natural=sorted(x)
        u,v=[sorted(d,key=lambda i:(d[i],i)) for d in (x,y)]
        raw,_=repair('same'+str(j),[x[i] for i in natural],[y[i] for i in natural])
        need,atoms=repair('rank'+str(j),[x[i] for i in u],[y[i] for i in v])
        assert need==0 and len(atoms)==len(x)
        z=dict(zip(u,atoms));assert z==x
        totals[raw,need]+=1
        if raw:perm.append([j,u,v])
        for rank,(i,k) in enumerate(zip(u,v)):
            for flag in (0,1):
                cases.append((len(cases)//2,flag,x[i],y[i],(x[i],y[i])[flag],(x[i],y[k])[flag]))
    else:
        assert op=='R';z=terms[b];out[a]=[[*k,n] for k,n in sorted(Counter(z.values()).items())]
    terms.append(z)
assert out=={int(k):v for k,v in json.loads((D/'kernel.json').read_text()).items()}
# Change one exit, preserving total mass and all turn counts.
a=[(2,3),(4,5)];b=[(2,3),(4,6)]
assert repair('corrupt',a,b)[0]==1
core.close()
discover.dump('permutations.json',perm)
discover.dump('compiled.json',out)
print('minimum probe counts before and after',sorted(totals.items()),'paired atoms',len(cases)//2)
def ids(col):
    t={};return [t.setdefault(v,len(t)) for v in col]
checks=0
for i in range(0,len(cases),1024):
    rows=cases[i:i+1024];n=len(rows)
    slot,flag,left,right,same,matched=zip(*rows)
    tag='Exchange'+str(i//1024)
    s=f'model {tag} {{ case {n} }}\n'
    # Each terminal mark is an ordered pair of duration and exit type.
    changed=[int(l!=r) for l,r in zip(left,right)]
    mismatch=[int(l!=r) for l,r in zip(left,same)]
    cols=dict(slot=slot,pickBit=flag,raw=ids(same),matchedMark=ids(matched),zero=[0]*n,
              changed=changed,mismatch=mismatch)
    for name,col in cols.items():s+=f'read {name} = {list(col)}\n'
    s+='prove covers([slot],matchedMark)\nprove covers([slot,pickBit],raw)\n'
    s+=('refute' if any(changed) else 'prove')+' covers([slot],raw)\n'
    s+='prove force(zero,0,other(mismatch,change(pickBit,changed)),0)\n'
    s+='prove derive([pickBit,changed],mismatch)\n'
    response=native(tag,s);checks+=len(response['judgments'])
    if any(changed) and not globals().get('tested'):
        tested=True
        bad=s.replace(tag,'Broken').replace('refute covers','prove covers')
        native('Broken',bad,negative=True)
print('native judgments',checks,'negative controls passed')
