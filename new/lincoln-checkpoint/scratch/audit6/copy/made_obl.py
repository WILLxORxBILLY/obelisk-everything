# Every product of start readings (F9 `change`, nested) against things made by turns alone. The language runs both sides.
import itertools
P='abcd'; prods=[c for k in range(1,5) for c in itertools.combinations(P,k)]
def times(c,u): return [f'turn({c}, {u})', f'turn(turn(Y, {c}), {u})']
def made(cs):
    l=[cs[-1]]
    for c in reversed(cs[:-1]): l=[x for u in l for x in times(c,u)]
    return l
M=[made(c) for c in prods]; R=max(map(len,M))
def fold(op,l):
    x=l[0]
    for z in l[1:]: x=f'{op}({x}, {z})'
    return x
def file(name,table):
    o=[f'# {name}: all 15 products of the readings of a, b, c, d (`change`, nested), one column each, for all 16 things y.',
       '# got = "is y other to this made thing?", over things made by turns alone, joined by `other`. want = the products themselves.',
       '# Made things act: turn(turn(y, c), u) is y turning c, and the result turning u.',
       f'model {name} {{\n  port [a, b, c, d]\n  compare = {table}\n}}','q0 = other(a, a)']
    for y in range(16):
        l=[P[i] for i in range(4) if y>>i&1]; o.append(f'y{y} = {fold("other",l) if l else "other(b, b)"}')
        for j in range(R):
            o.append(f'case m{y}_{j} = ['+', '.join(m[j].replace('Y',f'y{y}') if j<len(m) else 'q0' for m in M)+']'); o.append(f'read g{y}_{j} = compare(y{y}, m{y}_{j})')
        for k in range(4):
            o.append(f'case f{y}_{k} = ['+', '.join(c[min(k,len(c)-1)] for c in prods)+']'); o.append(f'read w{y}_{k} = compare(y{y}, f{y}_{k})')
        o.append(f'read zero{y} = compare(q0, f{y}_0)\nread gap{y} = other('+fold('other',[f'g{y}_{j}' for j in range(R)])+', '+fold('change',[f'w{y}_{k}' for k in range(4)])+f')\nprove force(zero{y}, 0, gap{y}, 0)')
    return '\n'.join(o)+'\n'
D='/tmp/claude-0/s/717049487620/scratchpad/audit6/copy/'
open(D+'made_chain.obl','w').write(file('Chain','[[0, 1, 0, 0], [1, 0, 1, 0], [0, 1, 0, 1], [0, 0, 1, 0]]'))
open(D+'made_silent.obl','w').write(file('TwoSilentPairs','[[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]'))
t=open(D+'made_chain.obl').read(); import re
open(D+'bad1.obl','w').write(t.replace('turn(turn(y15, c), d)','turn(c, d)'))       # y does not act
open(D+'bad2.obl','w').write(re.sub(r'read g15_7 = compare\(y15, m15_7\)','read g15_7 = compare(q0, m15_7)',t))   # one made thing left out
