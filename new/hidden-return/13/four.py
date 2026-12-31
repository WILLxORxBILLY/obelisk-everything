"""Complete graph on the two remaining signs relative to a constant or alternating one."""
from mixed import *
from itertools import permutations
alphabet=list(product((-1,1),repeat=2))

def lift(ring,side,s):
    rows=[]
    for i,(other,b) in enumerate(ring*(2 if s<0 and len(ring)%2 else 1)):
        g=s**i
        rows.append((other*g,g,b*g) if side else (g,other*g,b*g))
    return list(map(signs,zip(*rows)))

def recipes():
    for side in (0,1):
        for s in (1,-1):
            for n in range(1,5):
                for ring in permutations(alphabet,n):
                    if ring[0]!=min(ring):continue
                    w=lift(ring,side,s)
                    x=list(mixture([[1,*w]])[:10])
                    assert 12%len(w[0])==0
                    yield x+[s*x[0]],w

def decide(raw):
    x=unpack(raw);x=x+[x[0]]
    idx=[j for j,v in enumerate(x) if v is not None]
    vectors,words=zip(*recipes())
    rows=[[1]*len(vectors)]+[[1+z[j] for z in vectors] for j in idx]
    q,y=old.simplex(rows,[1]+[1+x[j] for j in idx])
    if y:return dict(status='no under orbit rank one',dual=y)
    plans=[[v,*[a*(12//len(a)) for a in words[j]]] for j,v in q.items()]
    moments=mixture(plans)
    assert all(a==b for a,b in zip(x[:10],moments) if a is not None)
    assert all(a==x[0] for a in moments[10:])
    return dict(status='yes',plans=plans)

def tests():
    allrows=list(recipes())
    assert len(allrows)==96
    total=0
    for n in range(1,6):
        for ring in product(alphabet,repeat=n):
            for s in (1,-1):
                for side in (0,1):
                    w=lift(ring,side,s)
                    z=mixture([[1,*w]])
                    ev=F(sum(a for a,b in ring),n)
                    assert z[0]==ev and z[4+side]==s
                    assert all(v==s**j*ev for j,v in enumerate(z[10:],1))
                    if not side:assert z[6]==z[8]
                    else:assert z[7]==z[9]
                    if not side and s==1 and (-1,-1) not in ring:
                        area=z[7]-z[9]
                        assert area<=F(4,3)
                        if area==F(4,3):assert n%3==0
                    total+=1
    def target(w):
        return list(mixture([[1,*w]])[:10])
    z=[0,0,0,0,'1/2','1/2','1/2','1/2','-1/2','-1/2']
    x=target(['+++','++-','+-+'])
    if x[7]<x[9]:x=target(['+++','+-+','++-'])
    assert x[7]-x[9]==F(4,3)
    y=[0,0,0,0,0,0,1,0,-1,0]
    bad=[0,0,0,0,0,0,1,1,-1,-1]
    controls=[]
    for j,t in enumerate((x,y,z,bad)):
        a=decide(t);b=mixed(t,1)
        assert (a['status']=='yes')==(b['status']=='yes')==(j<3)
        controls.append(dict(target=t,reduced=a,full=b))
    save('four',controls)
    print('Rank one: 96 simple rows and',total,'lifted words. Both order factors and mixed-only witness checked')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(decide(json.loads(sys.argv[1])),default=str))
