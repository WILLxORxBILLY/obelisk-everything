"""Compile the matched counterexample using XOR/AND and fixed F18 shifts."""
from itertools import product
from functools import reduce

def M(c,y,k):
    A = [(0,0),(1,2),(2,3),(3,1)]
    B = [(1,2),(0,1),(2,0),(3,3)]
    i,j = (B if c else A)[y]
    return (i if k&1 else 0) ^ (j if k&2 else 0)

def fold(op,items):
    return reduce(lambda p,q:f"{op}({p},{q})",items)

def emit():
    roles = ['C','Y','V','B','D','T','W']
    rows = list(product(range(2),repeat=7))
    ps = [v for r in roles for v in (r,r+'p')]
    edges=','.join('['+r+','+r+'p]' for r in roles)
    text = ['# c,y1,y0,b1,b0,t1,t0 in binary order. Translations B,D.',
            'model Joint { port ['+','.join(ps)+'] compare(['+edges+']) }',
            'base = '+fold('other',[r+'p' for r in roles])]
    for i,row in enumerate(rows):
        text.append(f'w{i} = '+fold('other',['base']+[r for r,b in zip(roles,row) if b]))
    text+=['case bank = ['+','.join('w'+str(i) for i in range(128))+']']
    for r in roles:
        text.append(f'read {r.lower()} = compare({r}p,bank)')
    def anf(fun):
        values=[fun(x) for x in range(32)]
        for i in [1,2,4,8,16]:
            for x in range(32):
                if x&i: values[x]^=values[x^i]
        assert not values[0]
        return fold('other',[fold('change',[r for i,r in enumerate('dbvyc') if x>>i&1])
                             for x,v in enumerate(values) if v])
    for label,p in [('high',1),('low',0)]:
        for k in range(4):
            expr=anf(lambda x:(M(x>>4,(x>>2)&3,(x&3)^k)>>p)&1)
            text.append(f"read {label}{k} = other({'t' if p else 'w'},{expr})")
    text += ['read zero = other(c,c)']
    def table(name,values):
        text.append('read '+name+' = ['+','.join(map(str,values))+']')
    table('truthH',[(t^(M(c,y*2+v,b*2+d)>>1)) for c,y,v,b,d,t,w in rows])
    table('truthL',[(w^(M(c,y*2+v,b*2+d)&1)) for c,y,v,b,d,t,w in rows])
    text+=['prove force(zero,0,other(high0,truthH),0)','prove force(zero,0,other(low0,truthL),0)']
    for k in (1,2,3):
        text += [f'read m{k} = other(high0,high{k})',f'read n{k} = other(low0,low{k})',
                 f'read moved{k} = other(other(m{k},n{k}),change(m{k},n{k}))',
                 f'refute covers([m{k},n{k}],c)']
    text+=['read defect = other(other(moved1,moved2),change(moved1,moved2))',
           'prove force(defect,0,c,0)','refute force(defect,1,c,1)',
           'refute covers([c,high0,low0],[high1,low1])',
           'prove reuse(bank,[c,y,v,high0,low0],[turn(B),turn(D)])',
           'prove reversible(bank,[c,y,v,high0,low0],[high0,low0],[turn(B),turn(D)])',
           'refute reuse(bank,[c,high0,low0],[turn(B),turn(D)])']
    return '\n'.join(text)+'\n'
if __name__=='__main__':
    print(emit(),end='')
