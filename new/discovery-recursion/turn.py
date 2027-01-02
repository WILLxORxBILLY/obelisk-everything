"""Lower the eight-position separator to port terms from raw cases alone."""
from chain import *
g,o=emit(8,8,3)
def term(j,i,skip=-1):
    if j==0:return 'p'
    if j<=16:return 'p' if i//256==(j-1)//8 and i>>((j-1)%8)&1 else 'zero'
    tag,a,b=g[j-17];u=term(a,i,skip);v=term(b,i,skip)
    if tag=='other':return f'other({u},{v})'
    y=f'turn(p,turn(q,{v}))'
    return f'other(turn({u},{y}),{y})' if j!=skip else f'other({y},{y})'
def make():
    S=H+'zero = other(p,p)\n'
    S+=f'read goal = {[int(i>256) for i in range(512)]}\n'
    for j in range(12):
        terms=[term(o[j],i) for i in range(512)] if j<11 else [term(o[10],i,max(17+t for t,(op,l,r) in enumerate(g) if op=="change")) for i in range(512)]
        S+=f'case h{j} = ['+','.join(terms)+']\n'+f'read r{j} = compare(q,h{j})\n'
        print(j,terms[0].count('turn('),terms[0].count('other('))
    for i in (10,11):
        cols=','.join(f'r{j}' for j in [*range(10),i])
        verb='prove' if i==10 else 'refute'
        S+=f'{verb} covers([{cols}],goal)\n{verb} derive([{cols}],goal)\n'
    native('Turns',S)
make()
