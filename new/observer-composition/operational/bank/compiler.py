"""Emit executable straight-line .obl bit registers and exhaustive native witnesses."""
from pathlib import Path
from functools import reduce
from audit import contract, hit, basis, coordinates

def vec(parts): return '['+','.join(map(str,parts))+']'
def xor(terms): return reduce(lambda u,v:f'other({u},{v})',terms)
def parity(cols,m): return xor([v for j,v in enumerate(cols) if m>>j&1])
def model():
    V=range(16)
    B=[1,2,4,8]
    lines=['model Register {',' port [p1,p2,p4,p8]',
           ' compare = '+vec(vec(hit(x,y) for y in B) for x in B),'}',
           'p0 = other(p1,p1)']
    for a in V:
        if a and a not in B: lines.append(f'p{a} = {parity(["p1","p2","p4","p8"],a)}')
    return lines

def named(name,U,A,guarded):
    # The only runtime state arguments below are the stored syndrome bits.
    # The label is externally supplied to the fixed dispatch table.
    result=contract(U,A,guarded)
    B=result['basis']; C=coordinates(B)
    lines=model()
    lines+=['# Exhaustive load inputs. The register entries are s0,s1,...',
            'case inputs = '+vec(f'p{x}' for x in range(16))]
    S=[f's{i}' for i in range(len(B))]
    for s,b in zip(S,B): lines.append(f'read {s} = compare(p{b},inputs)')
    lines+=['read nil = other(s0,s0)']
    for i,u in enumerate(U): lines.append(f'read view{i} = {parity(S,C[u])}')
    # Each per-command register implements one update, plus the compiled undo.
    checks=[];guards=[]
    for c in result['commands']:
        a=c['actor']; label=f'k{a}'; guard=f'g{a}'
        lines.append(f'# Command {a} and its inverse. Reads only installed bits.')
        if c['mask'] is not None:
            lines.append(f'read {guard} = {parity(S,c["mask"])}')
        if guarded:
            guards.append(guard)
            checks.append(f'prove force(nil,0,other({guard},compare(p{a},inputs)),0)')
        new=[f'{label}s{i}' for i in range(len(B))]
        for i,(s,v) in enumerate(zip(S,new)):
            f=f'other({s},{guard})' if c['delta']>>i&1 else s
            lines.append(f'read {v} = {f}')
        if c['mask'] is not None:
            lines.append(f'read {label}backguard = {parity(new,c["mask"])}')
        checks.append(f'case {label}expected = '+vec(f'turn(p{a},p{x})' for x in range(16)))
        for i,(s,v,b) in enumerate(zip(S,new,B)):
            f=f'other({v},{label}backguard)' if c['delta']>>i&1 else v
            lines.append(f'read {label}back{i} = {f}')
            checks.append(f'prove force(nil,0,other({label}back{i},{s}),0)')
            checks.append(f'prove force(nil,0,other({v},compare(p{b},{label}expected)),0)')
    views=vec([f'view{i}' for i in range(len(U))]+guards)
    moves=vec(f'turn(p{a})' for a in A)
    lines+=['# Native assertions. Original profiles below serve solely as a reference.']
    lines.extend(checks)
    lines+=[f'prove compile(inputs,{views},{moves},{1<<len(B)})',
            f'prove reuse(inputs,{vec(S)},{moves})',
            f'prove reversible(inputs,{vec(S)},{views},{moves})']
    if U==[1] and A==[8] and guarded:
        lines+=['prove compile(inputs,view0,[turn(p8)],2)',
                'prove reuse(inputs,view0,[turn(p8)])',
                'refute covers(view0,g8)',
                'prove force(view0,0,g8,"free")',
                'refute reversible(inputs,view0,[view0,g8],[turn(p8)])',
                '# produce is a total map to zero on a miss, which is another contract.',
                'refute reuse(inputs,view0,[produce(p8)])',
                'refute reversible(inputs,[s0,s1],view0,[produce(p8)])']
    Path(name).write_text('\n'.join(lines)+'\n')

def dynamic():
    # Every command and every state. The application includes an explicit no-op
    # zero name whose guard is false. Reading columns is paid for at acquisition.
    L=model()
    assignments=[(a,x) for a in range(16) for x in range(16)]
    for name,fields in [('targets',[x for a,x in assignments]),('names',[a for a,x in assignments])]:
        L.append(f'case {name} = '+vec(f'p{i}' for i in fields))
    for z,m in [('s','targets'),('a','names')]:
        for i in range(4): L.append(f'read {z}{i} = compare(p{1<<(i^1)},{m})')
    L.append('# One compiled common update for every actor and target.')
    for i in range(4): L.append(f'read t{i} = change(a{i},s{i^1})')
    L.append('read g = other(other(t0,t1),other(t2,t3))')
    for i in range(4):
        L.append(f'read d{i} = change(a{i},g)')
        L.append(f'read r{i} = other(s{i},d{i})')
    assert sum(x.count('change(') for x in L)==8
    L+=['# Endogenous reference table for all 256 tests. Never used by the update.',
        'read nil = other(g,g)',
        'case moved = '+vec(f'turn(p{a},p{x})' for a,x in assignments),
        'read positive = '+vec(hit(a,x) for a,x in assignments),
        'prove force(nil,0,other(g,positive),0)',
        'refute covers([s0,s1,s2,s3],g)']
    for i in range(4):
        L.append(f'prove force(nil,0,other(r{i},compare(p{1<<(i^1)},moved)),0)')
    # Invoke identical compiled routine on the actual result with the same name.
    L.append('# Second execution for the inverse check.')
    for i in range(4): L.append(f'read z{i} = change(a{i},r{i^1})')
    L+=['read u = other(other(z0,z1),other(z2,z3))','prove force(nil,0,other(u,g),0)']
    for i in range(4):
        L.append(f'prove force(nil,0,other(other(r{i},change(a{i},u)),s{i}),0)')
    Path('Dynamic.obl').write_text('\n'.join(L)+'\n')

def plane():
    L=model()
    L+=['# Two externally distinct commands on the embedded plane.',
        'case plane = [p0,p1,p2,p3]',
        'read first = compare(p1,plane)',
        'read second = compare(p2,plane)',
        'read sum = other(first,second)',
        'prove compile(plane,first,[turn(p1),turn(p2)],4)',
        'prove reversible(plane,[first,second],first,[turn(p1),turn(p2)])',
        'refute covers(first,sum)',
        'refute covers(second,sum)',
        'prove covers([first,second],sum)',
        'prove build([first,second],[sum],0)',
        'prove reuse(plane,sum,[turn(p3)])',
        '# Selector 0 means p1, 1 means p2.',
        'case inputs = [p0,p1,p2,p3,p0,p1,p2,p3]',
        'read p = compare(p1,inputs)',
        'read q = compare(p2,inputs)',
        'read c = [0,0,0,0,1,1,1,1]',
        'read sp = change(c,p)',
        'read sq = change(c,q)',
        'read live = other(p,other(sp,sq))',
        'read outp = other(p,sq)',
        'read outq = other(q,other(p,sp))',
        'read z = other(p,p)',
        'read must = [0,0,1,1,0,1,0,1]',
        'case end = '+vec(f'turn(p{a},p{x})' for a in [1,2] for x in range(4)),
        'prove force(z,0,other(live,must),0)',
        'prove force(z,0,other(outp,compare(p1,end)),0)',
        'prove force(z,0,other(outq,compare(p2,end)),0)',
        'refute covers([p,q],live)',
        'prove build([p,q,c],[live],1)',
        'refute build([p,q,c],[live,outp,outq],1)',
        'prove build([p,q,c],[live,outp,outq],2)']
    Path('Selector.obl').write_text('\n'.join(L)+'\n')

def transport():
    # All fixed comparison wires on the six-point actor alphabet.
    A=[1,2,3,4,8,12]
    L=model()
    L+=['# A consists of two punctured planes. Every difference is present.',
        'case offered = '+vec(f'p{a}' for a in A),
        'read x = compare(p2,offered)',
        'read y = compare(p1,offered)',
        'read z = compare(p8,offered)',
        'read t = compare(p4,offered)',
        'read u = other(x,z)',
        'read v = other(y,t)',
        'read w = other(other(x,y),change(x,y))',
        'read backx = change(w,u)',
        'read backy = change(w,v)',
        'read backz = other(backx,u)',
        'read backt = other(backy,v)',
        'read nil = other(u,u)',
        'read idx = [0,1,2,3,4,5]',
        'prove covers([u,v,w],idx)',
        'refute covers([u,v],idx)',
        'refute build([x,y,z,t],[u,v,w],0)',
        'prove build([x,y,z,t],[u,v,w],1)',
        'refute build([u,v,w],[x,y,z,t],1)',
        'prove build([u,v,w],[x,y,z,t],2)']
    for c in 'xyzt': L.append(f'prove force(nil,0,other({c},back{c}),0)')
    # One representative comparison basis per hyperplane kernel.
    for d in range(1,16):
        P=basis([p for p in range(1,16) if not hit(d,p)])
        assert len(P)==3
        L.append(f'# Kernel 0,{d}.')
        L.append('refute covers('+vec(f'compare(p{p},offered)' for p in P)+',idx)')
    Path('Transport.obl').write_text('\n'.join(L)+'\n')

if __name__=='__main__':
    named('Guard.obl',[1],[8],True)
    named('Chain.obl',[1],[2,5,8],False)
    dynamic()
    plane()
    transport()
    print('Generated five native registers and controls.')
