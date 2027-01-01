"""Synthesize productive joint lifts inside the target plus the quadratic state span."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from proof import *
def bank(j):
    S=code(j) if type(j)==int else j;X=Os+bits(S,4);R=matrices(S)
    hold=X+[0]+R[0][9:11]*2
    delta=[[a^b for a,b in zip(r,hold)]for r in R]
    dr=[rank([unit]+row)-1 for row in delta]
    mixed=[x^y for row in R[:4]for x,y in zip(row,R[-1])]
    assert sum(dr)==rank([unit]+mixed)-1
    return X,hold,delta,dr
def lifts(j,J=None,verbose=False):
    X,H,D,dr=bank(j)
    B=Span([unit]+X);gates=[]
    for i,(u,v) in enumerate(combinations(range(1,9),2)):
        if J is not None and i not in J:continue
        if B.add(B.cols[u]&B.cols[v]):gates.append((1<<u,1<<v))
    start=len(B)
    T=Span(B.cols+H+sum(D,[]))
    Q=B.cols[:]
    # Find the complete inverse image of T under multiplication by the left operand in Q.
    def seek(x):
        L={};m=B.get(x)
        for i,y in enumerate(Q):
            z=x&y
            a=T.reduce(z)[0]
            n=1<<i
            while a and a.bit_length()in L:
                r,b=L[a.bit_length()];a^=r;n^=b
            if a:L[a.bit_length()]=(a,n)
            elif B.add(x&mix(Q,n)):gates.append((m,n))
            if len(B)==len(T):return True
    for q in Q[1:]:
        if seek(q):break
    if verbose: print('unit vectors',len(B),len(T))
    for i in range(1,256):
        if len(B)==len(T) or seek(mix(X,i)):break
    if verbose: print('affine',len(B))
    for i in range(1,61):
        if len(B)==len(T) or seek(mix(Q,(i*2654435761+i*i*33317)%(1<<start))):break
    if verbose:print('chart',j,'ranks',dr,'Q',start,'T',len(T),'realized',len(B),'trials',i)
    return B,gates,len(T)
# Controller port numbering: grade 0..7, private 8..11, offer 12..16.
ONE=31<<12
inverse=[next(m for m in range(256)if name(m,axes[:4])==1<<i) for i in range(4)]
affine=[ONE]+[m^(ONE if dot(m,128)else 0)for m in inverse]+[1<<i for i in range(8,12)]
def physical(m):return mix(affine,m&511)^((m>>9)<<17)
def stimulus(i,a,S):
    return grade(O[i])+(S[i]<<8)+(1<<(12+a))
def spec(i,a,S):
    v=out(i,a,S)
    return grade(v&15)+((v>>4)<<8)+((1^(v>>8&1))<<17)
def execute(net,x):
    for i,(u,v) in enumerate(net['gates']):
        x|=(dot(x,u)&dot(x,v))<<(17+i)
    return sum(dot(x,m)<<i for i,m in enumerate(net['outputs']))
def compile_net(j,J=None):
    S=code(j) if type(j)==int else j
    X,H,D,dr=bank(j)
    B,gates,t=lifts(j,J)
    assert len(B)==t
    gg=[(physical(u),physical(v))for u,v in gates]
    rr=[physical(B.get(x))for x in H]
    for a,r in enumerate(D):
        L=Span([unit]+r)
        assert len(L)==1+dr[a]
        pat=1<<(a+12)
        selectors=[pat]
        for x in L.cols[1:]:
            selectors.append(1<<(17+len(gg)))
            gg.append((pat,physical(B.get(x))))
        for i,x in enumerate(r):rr[i]^=mix(selectors,L.get(x))
    oo=[mix(rr,name(1<<k,axes[:4]))^(ONE if k==7 else 0)for k in range(8)]+rr[4:]+[ONE^rr[8]]
    layers=[0]*17
    for u,v in gg:layers.append(1+max(layers[j] for j in indices(u|v)))
    # Minimality within the specified compulsory monomial bank and separated terminal layer.
    lb=t-9+sum(dr)
    assert len(gg)==lb and max(layers)==3
    net=dict(gates=gg,outputs=oo,private=S,layers=layers[17:],Q=list(range(28))if J is None else sorted(J),
             rank=t,mixed=dr,price=lb)
    for i,a in product(range(85),range(5)):
        assert execute(net,stimulus(i,a,S))==spec(i,a,S)
    return net
def shrink(j):
    A=set(range(28))
    for i in reversed(range(28)):
        B,_,d=lifts(j,A-{i})
        if len(B)==d:A.remove(i)
    return A
def show(net):
    print('cost',net['price'],'layers',[net['layers'].count(i)for i in [1,2,3]],'state rank',net['rank'],'mixed',net['mixed'])
if __name__=='__main__':
    nets={}
    for j in range(3):
        for tag,J in [('full',None),('thin',shrink(j))]:
            k=tag+str(j)
            net=nets[k]=compile_net(j,J)
            print(k,end=' ');show(net)
    for j,last in product(range(2),[1,9]):
        S=[z^dict(zip([6,7,12,13,15],[8,1,0,9,last])).get(o,0) for z,o in zip(code(j),O)]
        for tag,J in [("opt",None),("cut",shrink(S))]:
            k=tag+str(j)+str(last)
            net=nets[k]=compile_net(S,J)
            print(k,end=" ");show(net)
    save('nets.json',nets)
