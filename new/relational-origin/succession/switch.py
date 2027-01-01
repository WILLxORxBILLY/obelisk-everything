"""Actual native truth tables. Samples model enabled transfer legs, not an inferred physical sensor."""
from cut import *
from closure import bank,B
from native_mark import ports,vec,emit,combine
from resident import native
J,E,U=bank(8)
def run(z,name=None):
    t='\n'.join(z)+'\n'
    if name:save(name+'.obl',t)
    return native(t)
def controls():
    z=ports(J,['v'+str(x)for x in E],E)
    # Forced orientation uses a positive plane. Its unguarded inverse is the duplicate control.
    z+=['spent = turn(v1,v2)','repeatX = turn(v1,spent)',
        'case latch = [v2,spent,repeatX]','read latchRead = compare(v2,latch)',
        'read uses = [0,1,1]','refute covers(latchRead,uses)',
        'prove force(latchRead,0,uses,"free")']
    for k in range(3,6):
        N=1<<k
        samples=list(product(range(N),range(2)))
        # Both read orientations represented as profiles at opposite ends of one positive turn.
        def sample(label,values):
            z.append('case '+label+' = '+vec('spent'if b else 'v2' for b in values))
            z.append('read '+label+'R = compare(v2,'+label+')')
            return label+'R'
        def read(e):
            name='u'+str(len(z))
            z.append(f'read {name} = {e}')
            return name
        plus=lambda u,v:read(f'other({u},{v})')
        times=lambda u,v:read(f'change({u},{v})')
        s=sample('s'+str(k),(p for m,p in samples))
        one=sample('o'+str(k),(True for m,p in samples))
        legs=[sample('leg'+str(k)+'n'+str(i),(m>>i&1 for m,p in samples))for i in range(k)]
        meet=plus(s,one)
        for l in legs:meet=times(meet,l)
        safe=plus(s,meet)
        # Directional vetoes at elementary transfer are equivalent to the conjunction
        # when the request is present. Root-free proposals may not commit either.
        direct=times(legs[0],plus(s,one))
        for i,j in cycle(k):
            violation=times(legs[i],plus(legs[j],one))
            direct=times(direct,plus(violation,one))
        z+=['read want'+str(k)+' = '+vec(int(step(k,m,p)[1])for m,p in samples),
            f'prove force({meet},0,want{k},0)',f'prove force({meet},1,want{k},1)',
            f'prove force({direct},0,want{k},0)',f'prove force({direct},1,want{k},1)',
            f'refute covers({s},{meet})']
        z.append(f'read result{k} = other({safe},{s})')
    # Same payload and terminal readings. Population truth appears only on the right of judgments.
    z+=['case endpoint = [v128,v128,v128,v128,v128,v128]',
        'read payload = compare(v32,endpoint)',
        'read ordered = [1,0,0,0,0,0]',
        'read attempted = [1,0,1,1,1,1]',
        'read crossed = [1,0,1,0,0,0]',
        'read terminal = [1,0,1,1,1,1]',
        'refute covers(payload,ordered)','refute covers(terminal,ordered)',
        'refute covers(crossed,ordered)','prove force(terminal,1,ordered,"free")']
    a=run(z,'Transfer')
    assert a['latchRead']==[0,1,0]
    for k in range(3,6):
        assert a['result'+str(k)]==a['want'+str(k)]
    print('Original 8 ports, stationary refusal latch 0 1 0, k=3,4,5 all 112 availability × phase cases')
if __name__=='__main__':controls()
