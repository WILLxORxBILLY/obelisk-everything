"""Eight inverse images of one observation after an unidentified final turn."""
from make_lifts import domain, profile, shared, turn

def render():
    def B(x,y):
        return (((x&5)<<1 | (x&10)>>1)&y).bit_count()%2
    def T(a,x):
        return x ^ a*B(a,x)
    def U(x):
        return T(5,T(2,T(1,x)))
    actors=list(range(8,16))
    lifts=[]
    for a in actors:
        # Check all lifts. At the previous endpoint each displacement
        # is attained exactly once, even the query d.
        assert len({x^T(a,U(x)) for x in range(16)}) == 16
        lifts.append(next(x for x in range(16) if x^T(a,U(x))==8))
    lines=['# Same observation after one turn, eight distinct former records.',
           '# U = apply a,b,a+c in that order. Each old map is T_m after U.']
    lines.extend(shared('Collision'))
    lines += [domain('actors',map(profile,actors)),domain('sources',map(profile,lifts))]
    for x in 'abcd':
        lines.append(f'g{x} = '+turn(x,['a','b','ac']))
        lines.append(domain('prior'+x,[f'turn({profile(m)},g{x})' for m in actors]))
        lines.append(domain('seen'+x,[f'turn({profile(m)},turn({profile(m)},g{x}))' for m in actors]))
        lines.append(domain('fixed'+x,['g'+x]*8))
    lines.append(domain('delta',[f"other({profile(x)},turn({profile(m)},{turn(profile(x),['a','b','ac'])}))"
                                for m,x in zip(actors,lifts)]))
    lines += ['read z = other(compare(a,sources),compare(a,sources))',
              'prove force(z,0,compare(c,actors),1)']
    for x in 'abcd':
        lines.append(f'prove force(z,0,compare({x},delta),{int(x=="c")})')
        for y in 'abcd':
            lines.append(f'prove force(z,0,other(compare({y},seen{x}),compare({y},fixed{x})),0)')
    for x in ['c','ac','bc']:
        lines += [f'prove force(z,0,compare({x},delta),1)' if x!='c' else '# Three positive queries against d.',
                  f'read s{x} = compare({x},sources)']
    lines.append('read answers = [sc,sac,sbc]')
    for name in ['seen','prior']:
        lines.append('read '+name+'All = ['+','.join(f'compare({y},{name}{x})' for x in 'abcd' for y in 'abcd')+']')
    lines += ['prove perp([sc,sac,sbc])','prove covers(answers,priorAll)','prove covers(priorAll,answers)',
              'refute covers(seenAll,answers)','refute covers([seenAll,sc,sac],answers)',
              'refute covers([seenAll,sc,sbc],answers)','refute covers([seenAll,sac,sbc],answers)',
              'prove covers([compare(a,actors),compare(b,actors),compare(d,actors)],answers)']
    return '\n'.join(lines)+'\n'

if __name__ == '__main__':
    print(render(),end='')
