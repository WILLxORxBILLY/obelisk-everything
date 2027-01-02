"""Emit executable controls, including adversarial populations. Integers appear only in the harness."""
from twins import *
from resident import native,vec,combine,profile,head,read,emit,extract,diff

def store(name,z):
    t='\n'.join(z)+'\n'
    save(name+'.obl',t)
    return native(t)
def ports(J,names,values):
    assert len(names)==len(values)==len(set(names))
    return ['model Local {',' port '+vec(names),' compare = '+vec(
        vec(dot(apply(J,x),y)for x in values) for y in values),'}']
def contact(n):
    J,E,U=bank(n)
    # Duplicate port families are separate physical roles in the declared control.
    R=['r'+str(i) for i in range(n)]
    def role(l):return [l+str(i) for i in range(n)]
    z=ports(J,['before','source','copy']+sum(map(role,'abcd'),[]),
            (7,32,32)+E+U+E+U)
    z+=['zero = other(before,before)','after = turn(source,before)',
        'duplicate = turn(copy,before)','quiet = turn(before,before)',
        'back = turn(source,after)']
    names=[];truth=[];law=[];effect=[];observed=[];receipt=[];undo=[];selected=[]
    def put(e):return emit(z,e)
    for i,(letter,F) in enumerate(zip('ab',(E,U))):
        for mode in ['live','relocate','copy','quiet','omit','inverse','switch','oneMissing']:
            L='cd'[i] if mode=='relocate' else 'ab'[1-i] if mode=='switch' else letter
            G=E if L in 'ac' else U
            y=dict(quiet='quiet',omit='before',inverse='back',copy='duplicate').get(mode,'after')
            # A single intermediate signal drives both sums, with no second lookup.
            rows=role(L)
            if mode=='oneMissing':rows=rows[:5]+rows[6:]
            d=[put(diff(v,'before'))for v in rows]
            c=[put(diff(v,y))for v in d]
            s=put(combine(d));p=put(combine(c))
            receipt.append(put(diff(s,p)))
            undo.append(put('other(turn('+s+',turn('+s+','+p+')),'+p+')'))
            observed.append(y)
            names.append(letter+'-'+mode);truth.append(1-i);law.append(int(mode=='live'))
            effect.append(int(y in ('after','duplicate')))
            h=apply(J,7);k=apply(J,39 if effect[-1] else 7)
            if mode=='oneMissing':G=G[:5]+G[6:]
            S=product(G,h,h);P=product(G,h,k)
            selected.append(dot(h,S)*dot(apply(J,S),P))
    z+=['case endpoints = '+vec(observed),'case signal = '+vec(receipt),'case restored = '+vec(undo),
        'read hit = compare(before,endpoints)','read pick = compare(before,signal)',
        'read reversal = compare(before,restored)','read installedE = '+vec(truth),'read lawful = '+vec(law),
        'prove force(lawful,1,other(pick,installedE),0)','prove force(lawful,1,hit,1)',
        'refute covers(pick,installedE)','prove force(hit,1,lawful,"free")',
        'prove force(pick,1,lawful,"free")','refute covers(hit,pick)',
        'prove force(hit,0,pick,0)','prove force(pick,0,reversal,0)']
    d=store('Select'+str(n),z)
    assert d['hit']==effect and d['pick']==selected and d['reversal']==[0]*len(truth)
    print(n,'native hit',effect,'internal decision',selected)
    return list(zip(names,truth,law,effect,selected))

def marked(n):
    a=(1<<n)-1;J=[a^(1<<i)for i in range(n)]
    t=json.loads(Path('frames.json').read_text())[str(n)]
    X=t['panels'][-1]['X'];calls=t['calls']
    frames=[F for F in t['frames'] if len(blocks(F,X))==n and parity([sig(v,X)for v in F])==parity([sig(1<<i,X) for i in range(n)])]
    F,G=frames[0],frames[-1]
    labels=[sig(v,X) for v in F]
    assert F!=G
    roles=lambda l:[l+str(i) for i in range(n)]
    probes=['x'+str(i)for i in range(len(X))]
    # Named data axes below are used only after the selector in the independent test harness.
    E=[1<<i for i in range(n)]
    z=ports(J,['root']+probes+roles('e')+roles('u')+['v'+str(i) for i in E],[a]+X+F+G+E)
    z+=['zero = other(root,root)','m = other(x0,turn(root,x0))']
    put=lambda e:emit(z,e)
    results=[];hidden=[]
    for l,H in zip('eu',(F,G)):
        regs=['m',*probes];words=[a,*X]
        for j,k in calls:
            p,q=(put('turn(m,'+regs[i]+')')for i in (j,k))
            regs.append(put(combine(diff(put(diff(v,p)),q) for v in roles(l))))
            words.append(words[j]&words[k])
        actors=[]
        for i,s in enumerate(labels):
            bits=next(h for h in range(1<<n) if apply(words,h)==1<<i)
            actors.append(put(combine(v for k,v in enumerate(regs) if bits>>k&1)))
            hidden.append(next(v for v in H if sig(v,X)==s))
        results+=actors
    z+=['case made = '+vec(results),'read positive = compare(m,made)',
        'read supplied = '+vec([1]*n+[0]*n),
        'refute covers(positive,supplied)','prove force(positive,1,supplied,"free")']
    # The chart is deliberately introduced after the internal terms.
    read(z,'external',results,J)
    d=store('Build'+str(n),z)
    assert extract(d,'external',n)==hidden and d['positive']==[1]*len(results)
    print(n,len(calls),'vector returns per world | produced actual atoms',hidden[:n],hidden[n:])
def main():
    controls={}
    for n in (6,8):
        controls[n]=contact(n)
        marked(n)
    save('controls.json',json.dumps(controls,indent=1)+'\n')
if __name__=='__main__':main()
