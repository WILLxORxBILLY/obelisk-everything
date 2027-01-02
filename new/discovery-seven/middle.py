"""Construct the intermediate controller and solve its exact balances."""
from prices import *
target=D/'middle';target.mkdir(exist_ok=True)
def text(p):
    return {int(l.split()[0]):l for l in (p/'plan.txt').read_text().splitlines(keepends=True)}
u=text(Path('../discovery-exact/evidence'));v=text(D)
assert list(u)==list(v) and [k for k in u if u[k]!=v[k]]==[759,2936]
g,p=evaluate(M)
(target/'plan.txt').write_text(''.join(v[i] if i==2936 else u[i] for i in u))
cold=row(base,'0')
z=cold[-2]+sum(x*y for x,y in zip(cold,g[1:]))
d=lcm(*(x.denominator for x in g),z.denominator)
(target/'final.cost').write_text(f'{g[0]} {d} {int(z*d)}\n'+''.join(f'{f} {int(b*d)}\n' for f,b in zip(R,g[1:])))
assert [str(g[0]),str(p[0])]==json.loads((D/'frontier.json').read_text())['points'][1]
