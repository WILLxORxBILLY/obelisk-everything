"""Compile one fixed feedback word to produce both possible actual frames, with no runtime frame label."""
from native_mark import *
def compile_bank(n):
    J,E,U=bank(n)
    X=[7,39] if n==6 else [7,39,3]
    mask=(1<<n)-1
    regs=[x|(x<<n) for x in X]
    calls=[]
    while len(regs)<2*n:
        for j,k in combinations(range(len(regs)+1),2):
            k-=1
            p,q=regs[j],regs[k]
            a=product(E,apply(J,p&mask),apply(J,q&mask))
            b=product(U,apply(J,p>>n),apply(J,q>>n))
            s=a|(b<<n)
            if rank(regs+[s])>len(regs):
                calls.append((j,k))
                regs.append(s)
                break
        else:raise AssertionError('stopped short')
    table={0:0}
    for i,v in enumerate(regs):table.update({w^v:k|(1<<i)for w,k in table.items()})
    assert len(table)==1<<(2*n)
    outputs=[table[e|(u<<n)]for e,u in zip(E,U)]
    assert all(apply(regs,k)==e|(u<<n)for e,u,k in zip(E,U,outputs))
    roles=lambda s:[s+str(i)for i in range(n)]
    # Before and changed versions only. The launch of 32 is part of the harness.
    z=ports(J,['origin','operand','start']+roles('e')+roles('u')+['v'+str(i) for i in E],(7,32,3)+E+U+E)
    z+=['zero = other(origin,origin)','nextview = turn(operand,origin)']
    # Use both versions of the second pair. Verify the repeated difference as an equality in this harness.
    if n==8:z+=['endview = turn(operand,start)','recovered = other(endview,other(origin,nextview))']
    put=lambda e:emit(z,e)
    actual=[];states=[]
    for side in 'eu':
        w=['origin','nextview']+(['recovered'] if n==8 else [])
        for j,k in calls:
            w.append(put(combine(diff(put(diff(v,w[j])),w[k])for v in roles(side))))
        states.extend(w)
        for sample in outputs:
            actual.append(put(combine(t for i,t in enumerate(w)if (sample>>i)&1)))
    # Harness only, after the last internal term.
    read(z,'synthesis',actual,J);read(z,'wires',states,J)
    z+=['read originE = '+vec([1]*n+[0]*n),
        'refute covers(synthesisb0,originE)','prove force(synthesisb0,1,originE,"free")']
    d=store('Joint'+str(n),z)
    assert extract(d,'synthesis',n)==list(E+U)
    assert extract(d,'wires',n)==[s&mask for s in regs]+[s>>n for s in regs]
    print(n,len(X),'independent inputs',len(calls),'paid returns',calls,'XOR masks',outputs,'native outputs',list(E+U))
    return dict(X=X,regs=regs,calls=calls,outputs=outputs)
if __name__=='__main__':
    save('joint.json',json.dumps({n:compile_bank(n)for n in (6,8)},indent=1)+'\n')
