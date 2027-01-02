"""A reference-free-of-outcome port transport. Every expression uses only other/turn before read."""
import itertools, json, subprocess
from pathlib import Path
from native import bil,E

def cost_check():
    # All one-turn words reduce to (a*P+c)*hit + b*P+d,
    # hit a linear functional of P plus a constant. Check all cases on dimension four.
    def B(x,y):return ((x&5)&(y>>1)).bit_count()%2 ^ ((y&5)&(x>>1)).bit_count()%2
    profiles=range(16)
    rows=set()
    for a,c,b,d in itertools.product(range(2),profiles,range(2),profiles):
        out=[B(a*p^c,b*p^d)*(a*p^c) for p in profiles]
        for j in range(2):rows.add(tuple(z^out[0]^j*i for i,z in enumerate(out)))
    easy=0
    for r,t in itertools.product(range(1,16),repeat=2):
        possible=tuple(B(r,p)*t for p in profiles) in rows
        assert possible==(r==t)
        easy+=possible
    return [easy,225-easy]

def exhaustive():
    import numpy as np
    B=np.array([[bil(i,j) for j in range(256)] for i in range(256)],dtype=np.uint8)
    P=np.arange(256,dtype=np.uint8)[:,None]
    U=P.T
    for r in range(1,256):
        f=P*B[P,r]
        x=np.where(B[r,U],B[U,B[P,r]*r]*U,f^((P^U)*B[P^U,r]))
        assert np.array_equal(x,B[P,r]*U)
    return 255*256*256

def compile_words():
    lines=Path('Lift.obl').read_text().splitlines()[:4]+['read unit = [1]']
    values={f'p{i}':1<<i for i in range(8)}
    claims=0
    def emit(op,a,b):
        i,j=values[a],values[b]
        t='w'+str(len(values))
        values[t]=(i^j) if op=='other' else (j^(i*bil(i,j))) if op=='turn' else bil(i,j)
        if op=='compare':a,b='['+a+']','['+b+']'
        lines.append(f'{t} = {op}({a},{b})')
        return t
    def xor(a,b):return emit('other',a,b)
    def hit(a,b):return emit('turn',a,b)
    def project(p,r,u):
        if r==u:return xor(p,hit(r,p))

        if bil(values[r],values[u]):
            d=xor(p,hit(r,p))
            return xor(d,hit(u,d))
        return xor(hit(p,r),hit(xor(p,u),r))
    def claim(t,n):
        nonlocal claims
        assert values[t]==n
        lines.extend([f'read q{claims} = [{t}]',f'prove force(unit,1,q{claims},{n})'])
        claims+=1
    def swap(s,t,r,b,u,v):
        a=xor(project(s,r,u),project(t,b,u))
        c=xor(project(t,b,v),project(s,r,v))
        return xor(s,a),xor(t,c)
    # Exclusive receivers in orthogonal planes 0/1 and 6/7.
    for x,y,h,k in itertools.product(range(2),repeat=4):
        r,b,u,v='p0','p6','p1','p7'
        s=xor('p2','p4') # p0 touches both, giving zero
        t=xor('p2','p7') # p6 touches both
        if h:s=xor(s,'p5')
        if k:t=xor(t,'p5')
        if x:s=xor(s,u)
        if y:t=xor(t,v)
        l,m=swap(s,t,r,b,u,v)
        claim(emit('compare',l,r),y)
        claim(emit('compare',m,b),x)
        ll,mm=swap(l,m,r,b,u,v)
        assert (values[ll],values[mm])==(values[s],values[t])
    # A nonlinear toggle on three resident relations.
    for x,y,z in itertools.product(range(2),repeat=3):
        s='p1' if x else 'p3'
        t='p7' if y else 'p5'
        w='p3' if z else 'p0'
        # R2=p7 pairs with p3 but not p0. Extract on p0 and p1.
        a=project(s,'p0','p0')
        c=project(t,'p6','p1')
        product=xor(a,hit(c,a)) # xy p1
        # transfer from p1 to p3, a positive pair
        u=xor(product,hit('p3',product))
        out=xor(w,u)
        claim(emit('compare',out,'p7'),z^(x*y))
        assert values[xor(out,u)]==values[w]
    lines.append('refute force(unit,1,q0,1)')
    path=Path('Transfer.obl')
    path.write_text('\n'.join(lines)+'\n')
    ans=subprocess.run(['obelisk-lang','run',str(path)],capture_output=True,text=True,check=True)
    payload=json.loads(ans.stdout)['payload']
    got=payload['result']
    assert got['all_satisfied'] and len(got['judgments'])==claims+1
    for name,want in list(values.items())[8:]:
        v=got['values'][name]
        assert (v['coord'] if isinstance(v,dict) else v)==want
    return dict(operations=len(values)-8,judgments=claims+1,**payload['input'])
if __name__=='__main__':
    print(json.dumps(dict(native=compile_words(),E=exhaustive(),one_turn=cost_check()),indent=2))
