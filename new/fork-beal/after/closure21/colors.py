"""Checks for the all-size coloring argument. No graph packages or oracle calls."""
import sys
from pathlib import Path
from itertools import combinations,product
sys.path.insert(0,str(Path(__file__).resolve().parent))
from search import color,save
from native import graph,run,plus
def det(x,y):return (x[0]&y[1])^(x[1]&y[0])
def link(x,y,d,e):
    return det(x[2:],y[2:]) ^ (det(x,y)&(d^(e&(x[3]^y[3]))))
def templates():
    vs=list(product(range(2),repeat=4))
    D=[]
    for d,e in product(range(2),repeat=2):
        E=[(i,j)for i,j in combinations(range(16),2)if link(vs[i],vs[j],d,e)]
        C=next(c for n in range(1,8)if(c:=color(16,E,n)))
        m=max(C)+1
        assert all(C[i]!=C[j]for i,j in E)
        print('two gates, d e',d,e,'edges',len(E),'exact colors',m)
        assert m=={(0,0):3,(0,1):3,(1,0):5,(1,1):7}[d,e]
        D.append(dict(d=d,e=e,labels=vs,edges=E,color=C))
    # Every second-gate dependence and both output choices normalize to these templates.
    trials=0
    for a,b,l in product(range(2),repeat=3):
        def convert(x):
            i,j,c,h=x
            if not(a or b):return x
            return (i,j,c if a else h,b*c^a*h)
        assert len(set(map(convert,vs)))==16
        for i,j in product(vs,repeat=2):
            f=det(i,j)
            g=((i[2]^j[2]^a*f)&(i[3]^j[3]^b*f))^(i[2]&i[3])^(j[2]&j[3])^l*f
            assert g==link(convert(i),convert(j),l^(a*b),a|b)
            trials+=1
    print(trials,'gate-dependence checks')
    return D
def clique(k):
    if k==1:return [(1,0),(0,1),(1,1)]
    old=clique(k-1)
    return [v+(1,0) for v in old]+[v+(0,1) for v in old]+[(0,)*(2*k-2)+(1,1)]
def edge(x,y):
    f=det(x,y)
    for t in range(2,len(x),2):
        f=det(x[t:],y[t:])^(f&(1^x[t+1]^y[t+1]))
    return f
def seven():
    # K7 with fourteen native independent axes. Replace the ternary code with its width-one counterpart.
    s,_=graph(7,'swap')
    bank=s.split('read g0 =')[0]
    W=clique(2)
    def read(a):
        return plus(['x'+str(i) for i,w in enumerate(W)if a(w)])
    a,b,c,h=[read(lambda w:w[i]) for i in range(4)]
    ab=read(lambda w:w[0]*w[1])
    ch=read(lambda w:w[2]*w[3])
    assert ab!='blank' and ch!='blank'
    lines=['read g = other(change('+a+','+b+'),'+ab+')',
           'read mark = other(g,other(change(other('+c+',g),'+h+'),'+ch+'))',
           'refute covers(zero,edge)','refute derive([zero],edge)','prove force(zero,0,edge,"free")',
           'prove force(zero,1,edge,"infeasible")','prove force(ones,1,other(mark,edge),0)'.replace('ones','one'),
           'prove covers(mark,edge)','prove derive([mark],edge)','prove force(mark,0,edge,0)','prove force(mark,1,edge,1)']
    acts='['+','.join('turn(p'+str(i)+')' for i in range(7))+']'
    lines+=['prove compile(domain,edge,'+acts+',2)','prove reuse(domain,mark,'+acts+')',
            'prove reversible(domain,mark,edge,'+acts+')']
    return bank+'\n'.join(lines)+'\n'
if __name__=='__main__':
    D=templates()
    for k in range(1,9):
        C=clique(k)
        assert len(C)==2**(k+1)-1 and all(edge(x,y)for x,y in combinations(C,2))
        print('one-bit construction',k,len(C),'clique colors')
    x,j=run(Path(sys.argv[1]).resolve(),'Seven',seven())
    assert x['mark']==[0]*15+[1]*21
    save('colors.json',dict(templates=D,seven=clique(2),native=j))
