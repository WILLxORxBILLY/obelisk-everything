"""Sharp minimum central population with all ten one-slot alternatives."""
from pathlib import Path
import itertools,json,math,sys
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from pair import vector,margins,solve

def star(plan):
    samples=plan['omissions']
    D=[]
    for j,z in enumerate(samples):
        v=[a-b for a,b in zip(z['left'],z['right'])]
        assert math.gcd(*v)==1
        y=vector(v,plan['taps'])
        assert [i for i,z in enumerate(y) if z]==[11+j]
        D.append(v)
    def optimize(sign):
        x=[max([0]+[-q*u for q,u in zip(sign,col)]) for col in zip(*D)]
        return sum(x),x,sign
    allvals=[optimize(s) for s in itertools.product([-1,1],repeat=10)]
    n,x,sign=min(allvals)
    assert n<=4095
    a=vector(x,plan['taps'])[11:]
    rows=[]
    for j,(q,d) in enumerate(zip(sign,D)):
        other=[b+q*t for b,t in zip(x,d)]
        taps=vector(other,plan['taps'])[11:]
        assert min(other)>=0 and margins(other)==margins(x)
        assert [i for i in range(10) if a[i]!=taps[i]]==[j]
        assert solve(plan,margins(x),taps)==other
        rows.append(dict(cells=other,replacement=taps[j],sign=q))
    assert solve(plan,margins(x),a)==x
    print(plan['taps'],n,'min of',len(allvals),'attained',sum(t==n for t,_,_ in allvals),'times')
    return dict(taps=plan['taps'],mass=n,center=x,rows=rows,transcript=a,margins=margins(x))

if __name__=='__main__':
    doc=[star(x) for x in json.loads((root/'pair.json').read_text())['chosen']]
    s=json.dumps(doc,separators=(',',':'))+'\n'
    assert [z['mass'] for z in doc]==[564,3609,3609,564]
    path=root/'star.json'
    if '--write' in sys.argv:path.write_text(s)
    assert path.read_text()==s
    print('PASS forty alternatives at four centers')
