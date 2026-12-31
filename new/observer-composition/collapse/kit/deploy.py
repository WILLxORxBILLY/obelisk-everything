"""Print a legal native turn program. Only the supplied rail bindings vary between calls."""
import json,sys
from register import head,cases
from pathlib import Path
from pulse import pins
def apply(P,q,action,reverse,prefix,lines):
    C=P['commands'][action]
    r=C['route']
    if reverse:r=r[::-1]
    s=list(q)
    for j,(t,c) in enumerate(r):
        w=C['letters'][str(len(c))]
        if reverse:w=w[::-1]
        for i,name in enumerate(w):
            a='p'+name if name.isdecimal() else s[c[pins.index(name)]]
            key=f'{prefix}c{j}b{i}'
            lines.append(f'{key} = turn({a},{s[t]})')
            s[t]=key
    return s
def rails(x,d):return ['p'+str(1+(x>>i&1)) for i in range(d)]
def sample(P):
    lines=[head]
    rows=[];truth=[];undo=[];init=[]
    d=P['width']
    for x,y in enumerate(P['commands'][0]['state']):
        inp=rails(x,d)
        got=apply(P,inp,0,False,f'f{x}',lines)
        back=apply(P,got,0,True,f'r{x}',lines)
        rows.extend(got);truth.extend(rails(y,d));init.extend(inp);undo.extend(back)
    for j,X in enumerate([rows,truth,init,undo]):lines.append(cases(f'b{j}',X))
    lines.append('read nil = other(compare(p1,b0),compare(p1,b0))')
    for a in [1,2,4,8]:
        for u,v in [('b0','b1'),('b2','b3')]:
            lines.append(f'prove force(nil,0,other(compare(p{a},{u}),compare(p{a},{v})),0)')
    lines.append('refute force(nil,0,other(compare(p1,b0),compare(p1,b2)),0)')
    Path('Cycle.obl').write_text('\n'.join(lines)+'\n')
if __name__=='__main__':
    X=sys.argv[1:]
    P=json.loads(Path(X[0] if X else 'design.json').read_text())
    if not X:sample(P)
    else:
        _,q,a,*more=X
        assert 0<=int(q)<(1<<P['width']) and 0<=int(a)<len(P['commands']) and more in ([],['undo'])
        lines=[head]
        output=apply(P,rails(int(q),P['width']),int(a),bool(more),'step',lines)
        if output:lines+=[cases('terminal',output),'read code = compare(p1,terminal)']
        print('\n'.join(lines))
