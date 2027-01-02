# all 128 questions about three silent items a, b, c, each as one plain record; the language runs the law and the queries
import itertools
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit8/copy/rec.py').read().split("if __name__==")[0])
Q,st,fin=records(3,[],tuple(range(1,8))); assert len(Q)==128 and fin
P='abc'; probes='pqr'; mons=[m for m in range(1,8)]
def anf(q):
    f=[0]+list(q)
    for i in range(3):
        for x in range(8):
            if x>>i&1: f[x]^=f[x^(1<<i)]
    return f
cols=sorted(Q.items(),key=lambda kv:(len(kv[1]),kv[1])); A=[anf(q) for q,_ in cols]
def fold(op,l):
    x=l[0]
    for z in l[1:]: x=f'{op}({x}, {z})'
    return x
def make(bad=None):
    o=['# Three items a, b, c silent to each other. All 128 questions that `other` and `change` can build from them, one column each.',
       '# Each is ONE record: a plain list of a, b, c, fixed before y arrives. The law is the same for all: y arrives, a copy of y goes through the record in order;',
       '# each recorded item turns the copy, then y turns it. The view: is y other to what the copy became?',
       '# want = the question itself, from the readings of a, b, c on y, with `change` and `other`.',
       'model Record {\n  port [a, b, c, p, q, r]\n  compare = [[0,0,0,1,0,0],[0,0,0,0,1,0],[0,0,0,0,0,1],[1,0,0,0,0,0],[0,1,0,0,0,0],[0,0,1,0,0,0]]\n}','q0 = other(a, a)','case ones = ['+', '.join(['a']*128)+']']
    for m in mons: o.append(f'read k{m} = {[a[m] for a in A]}')
    for y in range(8):
        l=[probes[i] for i in range(3) if y>>i&1]; o.append(f'y{y} = {fold("other",l) if l else "other(b, b)"}'); made={():f'y{y}'}
        def go(h):
            if h in made: return made[h]
            x=go(h[:-1]); n=f'x{y}_'+''.join(P[c] for c in h); o.append(f'{n} = turn(y{y}, turn({P[h[-1]]}, {x}))' if bad!='idle' else f'{n} = turn({P[h[-1]]}, {x})'); made[h]=n; return n
        names=[go(h if not (bad=='short' and k==77) else h[:-1]) for k,(_,h) in enumerate(cols)]
        o.append(f'case after{y} = [{", ".join(names)}]\nread got{y} = compare(y{y}, after{y})')
        for i in range(3): o.append(f'case s{y}_{i} = [{", ".join([P[i]]*128)}]\nread r{y}_{i} = compare(y{y}, s{y}_{i})')
        t=[f'change(k{m}, '+fold('change',[f'r{y}_{i}' for i in range(3) if m>>i&1])+')' for m in mons]
        o.append(f'read want{y} = {fold("other",t)}\nread zero{y} = compare(q0, after{y})\nread gap{y} = other(got{y}, want{y})\nprove force(zero{y}, 0, gap{y}, 0)')
    return '\n'.join(o)+'\n'
D='/tmp/claude-0/s/717049487620/scratchpad/audit8/copy/'
open(D+'record.obl','w').write(make()); open(D+'bad1.obl','w').write(make('idle')); open(D+'bad2.obl','w').write(make('short'))
for q,h in cols:
    n={(0,0,0,0,0,0,1):'a and b and c',(0,0,1,0,0,0,1):'a and b',(1,1,1,1,1,1,1):'a or b or c',(0,0,1,0,1,1,1):'at least two of a, b, c'}.get(q)
    if n: print(n,':',''.join(P[c] for c in h))
