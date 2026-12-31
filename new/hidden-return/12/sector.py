"""Exact period decision and universal cuts on menu 35678 and its images."""
from fractions import Fraction as F
from pathlib import Path
from math import lcm
import json,sys
sys.path.insert(0,str(Path('../10').resolve()))
from verify import check_face,group,dual,transform,move,mixture,primitive,dot
from decide import unpack,old

def read(k):return json.loads(Path('data',k+'.json').read_text())
def save(k,v):Path('data',k+'.json').write_text(json.dumps(v,sort_keys=True,separators=(',',':'),default=str)+'\n')
T=[0,1,2,3,5,6,7,8]
wall=(9,10,0,4,4,5,-2,4,2)
def lift(v):return [v[0],*v[1:5],0,*v[5:],0]
def index(v):return [v[i] for i in T]
def trans(v,o):return (v[0],*index(transform(lift(v)[1:],o)))
def rates(x):
    k,b,c,d,e,f,g,j=map(F,x)
    R=(1+e)/2;q=(R-abs(k))/2
    alpha=abs(c+g)/2-(1+d)/2+abs(f-j)/4
    return dict(q=q,alpha=alpha,margin=5*q-2*alpha)
def verify():
    data=read('poly')
    V={};cuts=set();arcs=0
    for v,pot in data['cuts']:
        h,num=check_face(lift(v),pot,False)
        arcs+=num
        for o in group(T):cuts.add(trans(v,o))
    walls={trans(row,o) for row in (wall,wall[:6]+(2,4,-2)) for o in group(T)}
    for i,w in enumerate(data['plans']):
        for o in group(T):
            u=[[p,*move(a,o)] for p,*a in w]
            p=len(u[0][1]);assert 24%p==0
            r=mixture(u)
            assert all(y==r[0] for y in r[10:])
            x=index(r);d=lcm(*(y.denominator for y in x))
            v=(d,*(int(d*y) for y in x))
            assert rates(x)['margin']==min(dot(v,f) for f in walls)/F(4*d)
            V[v]=(i,o)
    assert all(dot(v,f)>=0 for v in V for f in cuts|walls)
    assert dual(cuts|walls)==set(V)
    meta=dict(vertices=len(V),cuts=len(cuts),walls=len(walls),arcs=arcs,reps=len(data['plans']),
              labels=['AC','AB','CB','BB1','CC1','AB1','CB1','BA1'])
    save('expanded',dict(meta=meta,facets=sorted(cuts),vertices=[[v,*ref] for v,ref in sorted(V.items())]))
    print('35678 certificate',meta)
def solve(v):
    x=unpack(v)
    for swap in (0,1):
        for rev in (0,1):
            o=(0,0,swap,rev)
            z=transform(x,o)
            if any(z[i]!=None for i in (4,9)):continue
            return decide(index(z),o)
    return dict(status='outside menu')
def decide(x,o=(0,0,0,0)):
    db=read('expanded');W=read('poly')['plans']
    J=[i for i,a in enumerate(x) if a!=None]
    a=rates(x) if len(J)==8 else {}
    for g in db['facets']:
        if any(c and x[i] is None for i,c in enumerate(g[1:])):continue
        h=g[0]+sum(x[i]*g[i+1] for i in J)
        if h<0:return dict(status='no',value=h,cut=g,transform=o,**a)
    X=db['vertices']
    M=[[1]*len(X)]+[[1+F(v[i+1],v[0]) for v,*_ in X] for i in J]
    u,w=old.simplex(M,[1]+[1+x[j] for j in J])
    if w:
        assert not a or a['margin']<0
        return dict(status='outside certified sector',transform=o,**a)
    plans=[];obs=[]
    for i,m in u.items():
        v,j,r=X[i]
        b=[[p,*move(k,r)] for p,*k in W[j]]
        obs.append((m,index(mixture(b))))
        plans.append([m,[[p,*move(k,o)] for p,*k in b]])
    assert all(sum(t*y[j] for t,y in obs)==x[j] for j in J)
    return dict(status='yes',plans=plans,order=lcm(*(len(w[0][1]) for _,w in plans)),**a)

def tests():
    verify()
    data=read('poly')
    examples=[]
    for i in (0,19,22,24):
        v=mixture(data['plans'][i])
        x=index(v)
        examples.append(dict(id=i,x=x,**rates(x)))
        for o in [(0,0,a,b) for a in (0,1) for b in (0,1)]:
            z=transform([v[j] if j in T else None for j in range(10)],o)
            s=solve(z);assert s['status']=='yes' and 24%s['order']==0
            assert all(z[t] is None or sum(p*mixture(w)[t] for p,w in s['plans'])==z[t] for t in range(10))
    fail=[F(-1,2)]*8;fail[0]=F(0);fail[1]=F(1);fail[2]=F(1)
    assert rates(fail)['margin']>=0 and decide(fail)['status']=='no'
    bad=[F(t,13) for t in [1,1,1,-7,-7,-7,5,5]]
    assert decide(bad)['status']=='outside certified sector'
    save('examples',dict(cases=examples,reject=fail,outside=bad))
    print('Four menus, positive mixtures, unconditional separation and inconclusive branch checked')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(solve(json.loads(sys.argv[1])),default=str))
