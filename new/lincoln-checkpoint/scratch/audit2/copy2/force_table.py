# Measured runs for Force: what fixes the evolution of a part?
import random, itertools
src=open('/tmp/claude-0/s/717049487620/scratchpad/audit2/copy2/quantum.py').read().split("def op(d,r)")[0]; exec(src)
rnd=random.Random(3); rows=[]
def meas(start,r,n=3):
    R=run(start,n); T=[tot(x,'A',r) for x in R]; D=[]
    for i in range(n): d=Counter(T[i+1]); d.subtract(Counter(T[i])); D.append(tuple(sorted((w,v) for w,v in d.items() if v)))
    fr=lambda d:tuple(sorted(d.items())); un=lambda part:tuple(sorted(Counter(p[0] for (p,a) in start if part is None or a==part).items()))
    return (r,fr(tot(R[0],None,r))),(r,fr(T[0])),(r,tuple(D)),(r,un(None),un('A')),len(start)
for _ in range(45):
    r=rnd.choice((1,2)); W=[''.join(w) for w in itertools.product('IXYZ',repeat=r) if set(w)!={'I'}]
    base=[((rnd.choice(W),rnd.randrange(2)),'A')]+[((rnd.choice(W),rnd.randrange(2)),'H') for _ in range(rnd.randint(1,3))]
    x=rnd.choice(W); more=base+[((x,0),'H'),((x,1),'H')]                  # same totals, different insides
    more2=base+[((x,0),'A'),((x,1),'A')]
    flip=[((p[0],1-p[1]) if a=='H' else p,a) for p,a in base]              # same without signs
    move=[(p,'H') if a=='A' else (p,'A') for p,a in base]                  # same whole, other part
    for s in (base,more,more2,flip,move): rows.append(meas(s,r))
ids=[{} for _ in range(5)]; col=lambda k:[ids[k].setdefault(r[k],len(ids[k])) for r in rows]
o=['# Runs on one and two pairs, measured item by item (force_table.py). What fixes the evolution of a part over three rounds? Force decides.','model Runs {\n  case ['+', '.join(f'r{i}' for i in range(len(rows)))+']\n}']
for k,n in enumerate(('whole_total','part_total','evolution','without_signs','item_count')): o.append(f'read {n} = {col(k)}')
o.append('''prove covers([whole_total, part_total], evolution)
refute covers(whole_total, evolution)
refute covers(part_total, evolution)
refute covers(without_signs, evolution)
refute covers([whole_total, part_total], item_count)''')
open('system_force.obl','w').write('\n'.join(o)+'\n'); print('runs',len(rows),'different evolutions',len(ids[2]))
