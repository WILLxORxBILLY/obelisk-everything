from fold import *
from history import native,dump,H
import json,itertools,functools
d=json.load(open('encoder/one.json'));A=d['keys'];Z=d['encoding'];G=d['plan']['kernel']
L=d['plan']['rows']
def options():
    # Represent each nonzero linear functional on K once.
    R=[min((a for a in range(1024) if at(G,a)==j),key=int.bit_count) for j in range(1,8)]
    P=[(x^y,z) for x,z in zip(A,Z) for y,w in zip(A,Z) if z^w==128 and z<128]
    assert len(P)==105
    return [(m,a,b) for a in R for b in R for m in range(128)
            if all(parity(t&(b if parity(z&m) else a)) for t,z in P)]
def raw():
    @functools.lru_cache(None)
    def cost(S):
        n=len(S)
        if n<=1:return 0,0
        options=[]
        for j in range(10):
            hi=tuple(x for x in S if x>>j&1)
            if len(hi) in [0,n]:continue
            lo=tuple(x for x in S if not (x>>j&1))
            a,b=cost(hi);c,d=cost(lo)
            options.append((1+max(a,c),n+b+d))
        return min(x for x,y in options),min(y for x,y in options)
    fixed=min(m.bit_count() for m in range(1024) if len({x&m for x in A})==len(A))
    return dict(fixed=fixed,separateOptima=cost(tuple(A)),subsets=cost.cache_info().currsize)
def turn():
    # Emit actual profile expressions on all live cases. The off bit is a generated zero profile.
    s=H+'zero = other(p,p)\n'
    def inputs(x):
        u,v,w=parity(x&516),parity(x&5),parity(x&3)
        return ('p' if u else 'zero','other('+('p' if w else 'zero')+','+('q' if v else 'zero')+')')
    pairs=list(map(inputs,A))
    for name,z in [('last',[f'turn({a},{b})' for a,b in pairs]),('flat',[b for a,b in pairs]),('twice',[f'turn({a},turn({a},{b}))' for a,b in pairs])]:
        s+='case dom'+name+' = ['+','.join(z)+']\nread '+name+' = compare(q,dom'+name+')\n'
    for i in range(7):s+=f'read r{i} = {[(z>>i)&1 for z in Z]}\n'
    s+=f'read target = {A}\nread alt = {[parity(x&6) for x in A]}\n'
    s+='read nil = '+str([0]*len(A))+'\n'
    s+='gap = other(last,other(flat,change(r5,other(flat,alt))))\nprove force(nil,0,gap,0)\n'
    s+='again = other(twice,flat)\nprove force(nil,0,again,0)\n'
    for name in ['last','flat','twice']:
        s+=('prove' if name=='last' else 'refute')+' covers([r0,r1,r2,r3,r4,r5,r6,'+name+'],target)\n'
    native('Turn',s)
if __name__=='__main__':
    O=options();assert O==[(32,3,6)]
    z=[at(L,x)+128*parity(x&(6 if parity(x&516) else 3)) for x in A]
    assert len(set(z))==231
    p=raw();print(O,p)
    dump('access.json',dict(raw=p,selectors=O,z=z))
    turn()
