"""Reachable sets for fresh assignments and independent native controls."""
from three import WORDS,HERE
from native import HEADER
from collections import deque
import sys
def step(z,a):
    return z^a if (z&((a&5)*2+(a&10)//2)).bit_count()%2 else z
def act(z,m):
    return tuple(step(x,1+(j>>int(m=='y')&1) if m in 'xy' else int(m)) for j,x in enumerate(z))
def search(h):
    a=(1,1,1,1)
    d={a:''};q=deque([a])
    while q:
        z=q.popleft()
        for m in 'xy358':
            b=act(z,m)
            if len(set(b))<=h and b not in d:d[b]=d[z]+m;q.append(b)
    return d
def check():
    d=search(3);e=search(2)
    assert (len(d),len(e))==(4810,190)
    spec={**WORDS,'B':'x35x5x3'}
    truth=dict(N=5,X=6,A=8,O=14,B=10,I=15)
    lines=[HEADER]
    out=[];back=[];expected=[]
    for s,m in truth.items():
        z=(1,1,1,1);w=spec[s];goal=tuple(1+(m>>j&1) for j in range(4))
        for a in w:
            z=act(z,a)
            assert len(set(z))<=3
        assert z==goal and len(d[z])==len(w)
        assert (z in e)==(s in 'NBI')
        if z in e:assert len(e[z])==len(w)
        for j,b in enumerate(z):
            r='p1'
            for i,c in enumerate(w+w[::-1]):
                t='v'+str(len(lines))
                c=str(1+(j>>int(c=='y')&1)) if c in 'xy' else c
                lines.append(f'{t} = turn(p{c},{r})')
                r=t
                if i+1==len(w):out.append(t)
            expected.append('p'+str(b))
            back.append(r)
    for k,v in [('input',['p1']*len(out)),('target',out),('expect',expected),('prior',back)]:
        lines.append(f'case {k} = ['+','.join(v)+']')
    lines.append('read silent = other(compare(p1,target),compare(p1,target))')
    for r,s in [('target','expect'),('prior','input')]:
        for a in '1358':
            lines.append(f'prove force(silent,0,other(compare(p{a},{r}),compare(p{a},{s})),0)')
    lines.append('refute force(silent,0,other(compare(p1,target),compare(p1,input)),0)')
    src='\n'.join(lines)+'\n'
    f=HERE/'Three.obl'
    if 'write' in sys.argv:f.write_text(src)
    assert src==f.read_text()
    print('Reachable tuples for two and three values',len(e),len(d),'shortest clean words checked.')
if __name__=='__main__':check()
