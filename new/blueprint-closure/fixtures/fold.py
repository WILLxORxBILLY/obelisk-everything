"""Generate two chart selectors, a six-entry writer, actual folded paths and a local inverse."""
from itertools import product, combinations_with_replacement
from functools import reduce
from pathlib import Path
B = {6:[36,20,11,4,2,1], 8:[22,41,73,134,97,146,148,104]}
CELLS = list(combinations_with_replacement(range(6), 2))
DIRECTIONS = [(1,0),(-1,0),(0,1),(0,-1)]
ROWS = list(product(range(2),range(2),range(6),range(4),range(4),range(4)))


def write(e, f):
    # Ground 10's two trades reflected from the outer wall, in ticket order.
    a = [(3,1),(2,0)] if e else [(2,1),(3,0)]
    b = list(enumerate([0,2,0,1] if f else [1,0,2,0],1))
    return [(5-i,5-j) for i,j in a+b]


def step(cell, direction):
    i,j = cell
    x,y = DIRECTIONS[direction]
    i,j = i+x,j+y
    if not (0 <= i <= 5 and 0 <= j <= 5):
        return cell, 1
    return tuple(sorted((i,j))), int(i > j)


def program():
    # The two ranks form a direct sum. The roster names are distinct installed inputs.
    ports = {}
    def vec(L): return '['+','.join(map(str,L))+']'
    def xor(W):
        W=list(W)
        if not W:return 'nil'
        if len(W)==1:return W[0]
        a = len(W)//2
        return f'other({xor(W[:a])},{xor(W[a:])})'
    body = []
    def rd(key,rhs):
        body.append(f'read {key} = {rhs}')
        return key
    def lit(key,fn):
        return rd(key,vec(int(fn(*r)) for r in ROWS))
    lit('one',lambda *r:1)
    rd('nil','other(one,one)')
    def bind(k,r):
        body.append(f'{k} = {r}')
        return k
    reverses=[]
    for rank,letter in [(6,'s'),(8,'t')]:
        ports[letter+'start']=(rank,7)
        refs=[]
        for j in range(rank):
            name=letter+'p'+str(j)
            ports[name]=(rank,1<<j)
            refs.append(name)
        vals=[]
        for h in range(2):
            tag=letter+str(h)
            labels=([14,13,11,7] if h else [1,2,4,8])+[1<<i for i in range(4,rank)]
            for j,v in enumerate(labels):
                ports[tag+'a'+str(j)]=(rank,v)
            def pulse(i,u,v):
                w=bind(tag+'f'+str(i),f'turn({u},{v})')
                reverses.append((rank,u,w,v))
                return w
            held=letter+'start'
            live=pulse(0,tag+'a5',held)
            d=[]; c=[]
            for i in range(rank):
                d.append(bind(tag+'d'+str(i),xor([held,pulse(2*i+1,tag+'a'+str(i),held)])))
                c.append(bind(tag+'c'+str(i),xor([live,pulse(2*i+2,d[-1],live)])))
            S=bind(tag+'s',xor(d))
            C=bind(tag+'k',xor(c))
            # B(S,C) 7 since B(S,7)=1 on these rosters. Use actual F18 readback.
            vals.append(bind(tag+'r',xor([C,pulse(2*rank+1,S,C)])))
        raw=vec(vals[r[0 if rank==6 else 1]] for r in ROWS)
        body.append('case '+letter+'rows = '+raw)
        rd(letter+'E',f'compare({letter}start,{letter}rows)')
    for rank,letter in [(6,'s'),(8,'t')]:
        test=[]
        for i,(r,u,w,v) in enumerate(reversed(reverses)):
            if r==rank:
                test.append(bind(letter+'restore'+str(i),f'other({v},turn({u},{w}))'))
        body.append('case '+letter+'err = '+vec(test))
        rd(letter+'blank',vec([0]*len(test)))
        for j in range(rank):
            b=rd(letter+'eq'+str(j),f'compare({letter}p{j},{letter}err)')
            body.append(f'prove force({letter}blank,0,{b},0)')
    for j in range(6):
        lit(f'slot{j}', lambda a,b,k,*d:k==j)
    for t in range(3):
        for k in range(4):
            lit(f'd{t}k{k}',lambda a,b,j,*d:d[t]==k)
    init={c:[] for c in CELLS}
    for j in range(6):
        sel='sE' if j<2 else 'tE'
        for h in [0,1]:
            c=write(h,h)[j]
            q=sel if h==0 else f'other(one,{sel})'
            init[c].append(f'change({q},slot{j})')
    state = [rd(f'a0z{i}',xor(init[c])) for i,c in enumerate(CELLS)]
    for t in range(3):
        out={c:[] for c in CELLS}
        logs=[]
        for i,c in enumerate(CELLS):
            for k in range(4):
                target,lost=step(c,k)
                move=rd(f'm{t}z{i}k{k}',f'change({state[i]},d{t}k{k})')
                out[target].append(move)
                if lost:logs.append(move)
        state=[rd(f'a{t+1}z{i}',xor(out[c])) for i,c in enumerate(CELLS)]
        rd('spill'+str(t),xor(logs))
        rd('cut'+str(t+1),xor(v for c,v in zip(CELLS,state) if c[1]<3))
    for t in reversed(range(3)):
        prev=[]
        for i,c in enumerate(CELLS):
            choices=[]
            for k in range(4):
                target,lost=step(c,k)
                hit=state[CELLS.index(target)]
                q=f'spill{t}' if lost else f'other(one,spill{t})'
                choices.append(f'change(change({hit},d{t}k{k}),{q})')
            prev.append(rd(f'b{t}z{i}',xor(choices)))
        state=prev
    diff='nil'
    for i in range(21):
        diff=rd(f'fail{i}',f'branch(other(a0z{i},b0z{i}),one,{diff})')
    body.extend([f'prove force(one,1,{diff},0)',
                 'refute covers([a3z'+',a3z'.join(map(str,range(21)))+'],spill2)',
                 'refute covers([sE,tE],cut2)','refute covers([sE,tE],cut3)'])
    def rel(p,q):
        n,x=ports[p];m,y=ports[q]
        return int(m==n and sum((y&b).bit_count() for i,b in enumerate(B[n]) if x>>i&1)%2)
    head=['model Fold {',' port '+vec(ports),' compare = '+vec(vec(rel(p,q) for q in ports) for p in ports),'}']
    return '\n'.join(head+body)+'\n'


if __name__=='__main__':
    Path(__file__).with_name('Fold.obl').write_text(program())
