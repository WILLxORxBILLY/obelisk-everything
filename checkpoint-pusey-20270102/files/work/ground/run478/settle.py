import sys,itertools; sys.dont_write_bytecode=True; sys.path.insert(0,'.')
from links import *
def sectors(adj):
    A,I,P=left(adj); words=sorted(x for x in P if x); basis=[]; red=[]
    for x in words:
        y=x
        for b in red: y=min(y,y^b)
        if y: red.append(y); basis.append(x)
    out={}
    for sg in itertools.product((1,-1),repeat=len(basis)):
        v={0:1}
        for b,s in zip(basis,sg):
            for x,k in list(v.items()): z=O.mul(A,(x,k),(b,s)); v[z[0]]=z[1]
        out[sg]=sum(k*v.get(x,0) for x,k in P.items())
    return basis,out
if __name__=='__main__':
    nets=[('square',grid(2,2)),('ring of 6 links',[(i,(i+1)%6) for i in range(6)]),('ring of 8 links',[(i,(i+1)%8) for i in range(8)]),('ring of 5 links',[(i,(i+1)%5) for i in range(5)]),('two squares',grid(2,3)),('three squares in a row',grid(2,4)),('four squares',grid(3,3)),('six squares',grid(3,4)),('cube',cube),('K4',K(4)),('K5',K(5)),('wheel of 4',[(0,i) for i in range(1,5)]+[(1,2),(2,3),(3,4),(4,1)]),('two squares at a point',[(0,1),(1,2),(2,3),(3,0),(0,4),(4,5),(5,6),(6,0)])]
    for nm,net in nets:
        b,o=sectors(line(net)); v=sorted(o.values(),reverse=True)
        print(nm,': links',len(net),'; ring signs free',len(b),'; numbers',v[:5],'...' if len(v)>5 else '','; greatest in',v.count(v[0]),'of',len(v),'; the next one over it %.3f'%(next((x for x in v if x<v[0]),0)/v[0]))
    # all small nets: is the greatest always one?
    import AskingSides as S
    tot=one=0; many=[]
    for n in range(3,7):
        for a in S.linked(n):
            net=[(i,j) for i in range(n) for j in a[i] if i<j]
            if len(net)>12: continue
            b,o=sectors(line(net))
            if not b: continue
            m=max(o.values()); c=list(o.values()).count(m); tot+=1; one+=c==1
            if c>1: many.append((n,len(net),c,len(o),m))
    print('nets of 3 to 6 points and up to 12 links with a ring sign that matters',tot,'; just one greatest in',one,'; others (points, links, greatest in, of, number)',many[:8])
