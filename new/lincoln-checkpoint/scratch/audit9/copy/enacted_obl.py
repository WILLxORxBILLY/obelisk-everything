# The language performs the acts (turn), reads y against everything present (compare), and counts with `other` and `change`.
import sys
def B(u,v,r): return sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2
P='abcd'
def fold(op,l):
    x=l[0]
    for z in l[1:]: x=f'{op}({x}, {z})'
    return x
def make(r,sets,name,drop=False):
    N=4**r; n=2*r; o=[f'# {name}. Start: one thing of every meaning. Trace: for each yes-answer z, z turns once each start thing that it is other to; every result is kept.',
      '# View: is y other to more than half of what is present? Counted here with `other` and `change`, one column for each y.',
      f'model {name} {{\n  port [{", ".join(P[:n])}]\n  compare = [{", ".join("["+", ".join(str(B(1<<i,1<<j,r)) for j in range(n))+"]" for i in range(n))}]\n}}','q0 = other(a, a)']
    for y in range(N):
        l=[P[i] for i in range(n) if y>>i&1]; o.append(f'y{y} = {fold("other",l) if l else "other(b, b)"}')
    o.append('case ys = ['+', '.join(f'y{y}' for y in range(N))+']\nread none = compare(q0, ys)\nread every = '+str([1]*N))
    for s in range(N): o.append(f'read start{s} = compare(y{s}, ys)')
    for k,Y in enumerate(sets):
        rows=[f'start{s}' for s in range(N)]; acts=[(z,s) for z in sorted(Y) for s in range(N) if B(z,s,r)]
        if drop and len(Y)==1: acts=acts[:-1]
        for i,(z,s) in enumerate(acts): o.append(f't{k}_{i} = turn(y{z}, y{s})\nread r{k}_{i} = compare(t{k}_{i}, ys)'); rows.append(f'r{k}_{i}')
        T=len(rows); bits=T.bit_length(); cur=['none']*bits
        for i,x in enumerate(rows):                                             # add one row to the running count
            carry=x; nx=[]
            for b in range(bits): nm=f'c{k}_{i}_{b}'; o.append(f'read {nm} = other({cur[b]}, {carry})'); nx.append(nm); cn=f'd{k}_{i}_{b}'; o.append(f'read {cn} = change({cur[b]}, {carry})'); carry=cn
            cur=nx
        half=T//2; more='none'                                                   # count > half, bit by bit from the bottom
        for b in range(bits): 
            nm=f'm{k}_{b}'
            o.append(f'read {nm} = '+(f'change({cur[b]}, {more})' if half>>b&1 else f'other({cur[b]}, other({more}, change({cur[b]}, {more})))')); more=nm
        o.append(f'read want{k} = {[int(y in Y) for y in range(N)]}\nread gap{k} = other({more}, want{k})\nprove force(every, 1, gap{k}, 0)')
    return '\n'.join(o)+'\n'
D='/tmp/claude-0/s/717049487620/scratchpad/audit9/copy/'
one=[{y for y in range(1,4) if m>>y&1} for m in range(0,16,2)]; open(D+'enacted1.obl','w').write(make(1,one,'OnePair'))
rd=lambda i,y:B(1<<i,y,2)
two=[{y for y in range(16) if f(*(rd(i,y) for i in range(4)))} for f in (lambda a,b,c,d:a&c,lambda a,b,c,d:a&b&c,lambda a,b,c,d:a&b&c&d,lambda a,b,c,d:a,lambda a,b,c,d:a^(b&(c^(a&d))))]
open(D+'enacted2.obl','w').write(make(2,two,'TwoPairs')); open(D+'bad.obl','w').write(make(1,one,'OnePair',True))
print('yes-sets on two pairs',[len(t) for t in two])
