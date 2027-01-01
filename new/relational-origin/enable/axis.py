"""Actual roster closure, complementary orbit, and reversible presentation on a held role."""
from native_cut import *
def verify():
    J,E,U=bank(8)
    def q(x):return (x.bit_count()+sum(B[i][j]for i,j in combinations(E,2) if i&x and j&x))%2
    V=range(256)
    assert all(q(x^y)==q(x)^q(y)^B[x][y]for x,y in times(V,repeat=2))
    S=positive({7,3,32,64});W=span(S);H=W-S-{0}
    A={x for x in V if q(x)}
    assert S==A&W and H=={36,67,96,99,100} and 204 not in A and 172 in A
    for F in E,U:
        assert positive(set(F))==A and len(A)==120
    rest=set(V)-A-{0}
    assert positive(S|{96})==W-{0}
    # Materialize an entire block, then conjugate by q=1 operations. Check all possible escape seeds.
    assert all(positive(A|{x})==set(V)-{0}for x in rest)
    print('Quadratic polar tests 65536 | E = U positive closures',len(A),'| all',len(rest),'extra seeds reach 255')
    print('Complementary axes',sorted(H),'| 96 and 204 outside, 172 inside')
    assert all(B[96][i]and 96^i in H for i in [3,35,4,68])
def word():
    J,E,U=bank(8)
    z=ports(J,['before','aux','copied']+['v'+str(i)for i in E],(7,3,64)+E)
    z+=['zero = other(aux,aux)']
    put=lambda e:emit(z,e)
    def turn(x,y):return put(f'turn({x},{y})')
    def prod(x,y):return put(f'produce({x},{y})')
    def xor(x,y):return put(f'other({x},{y})')
    y=turn('v32','before');T=turn('v32','aux');A=prod('aux',T)
    route=[('before',y)]
    for k in ['v64','v32','v64','v32']:
        l,r=route[-1];route.append((r,turn(k,r)))
    route.append((y,turn('copied',y)))
    D=[];changes=[];checks=[];off=[];out=[];restored=[];latch=[];end=[]
    for l,r in route:
        p=prod(l,r)
        # Original endpoints hit. The only nontrivial formation outside positive closure is this silent XOR.
        c=xor(p,A);D.append(c)
        off.append(prod(p,A))
        probe=turn(c,'aux')
        changes.append(probe)
        def mask(u):return xor(turn(u,l),l)
        # Choose the endpoint missing the first version. Recompute its role after the pulse.
        hit=xor(mask('aux'),mask(T))
        miss=xor(A,hit)
        flip=turn(c,miss)
        end.append(flip)
        latch.append(xor(turn(flip,hit),hit))
        checks.extend([xor(mask(flip),'zero'),xor(turn(c,flip),miss)])
        checks.extend([xor(turn(c,probe),'aux'),xor(xor(xor(l,A),c),r)])
        # Check production of the other four axes from this same exposed value.
        out.extend(prod(c,u) for u in ['aux',T,prod('before','aux'),prod('v64',prod('before','aux'))])
        restored.append(xor(xor(l,A),c))
    for L,n in [(D,'carries'),(changes,'targets'),(checks,'errors'),(off,'forbidden'),(out,'axes'),(restored,'restored'),(latch,'latch'),(end,'endpoints')]:
        read(z,n,L,J)
    z+=['read active = compare(aux,targets)','read issued = [0,1,1,1,1,0]',
        'read routed = [1,1,1,1,1,0]','read live = change(active,routed)',
        'prove force(active,1,issued,"free")','prove force(active,0,issued,"free")',
        'refute covers(active,issued)','prove force(live,1,issued,1)',
        'prove covers(active,carriesb5)','prove force(active,1,carriesb6,1)']
    t=store('Axis',z)
    for name,row in [('carries',[0,96,0,96,0,96]),('targets',[3,99,3,99,3,99]),
        ('errors',[0]*24),('forbidden',[0]*6),('restored',[39,103,71,7,39,103]),
        ('latch',[35,0,3,0,35,0]),('endpoints',[35,99,3,67,35,99]),
        ('axes',([0]*4+[99,67,100,36])*3)]:
        assert extract(t,name,8)==row
    print('Initial, four updates, substitute | available profile',extract(t,'carries',8),'| turn on 3',extract(t,'targets',8))
    print('Anonymous chosen endpoints',extract(t,'endpoints',8),'| latch disagreement',extract(t,'latch',8))
    print('Both reversals pass | response comparison',t['active'],'designated occurrence',t['issued'])
if __name__=='__main__':verify();word()
