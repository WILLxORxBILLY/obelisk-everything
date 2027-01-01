"""Independent exact finite CP and triangle controls. Keep arithmetic in Q."""
from fractions import Fraction as Q
from pathlib import Path
from itertools import combinations,product
import csv,re,json
def det(m):
    if not m:return Q(1)
    return sum((-1)**j*z*det([r[:j]+r[j+1:]for r in m[1:]])for j,z in enumerate(m[0]))
def choi(x,y,z,t):
    # X,Z plane columns (x,z) and (y,t). Y multiplier is determinant.
    h=x*t-y*z
    return [[(1+t)/2,y/2,z/2,(x+h)/2],
            [y/2,(1-t)/2,(x-h)/2,-z/2],
            [z/2,(x-h)/2,(1-t)/2,-y/2],
            [(x+h)/2,-z/2,-y/2,(1+t)/2]]
def minors(m):
    return [det([[m[i][j]for j in s]for i in s])for n in range(1,5)for s in combinations(range(4),n)]
def run():
    out=[]
    for tag,s,t,h in [('shared',Q(1,2),Q(1,2),Q(1)),('separating',Q(3,5),Q(1,2),Q(1)),
                     ('scaled',Q(7,10),Q(2,5),Q(7,10)),('bad_basis',Q(7,10),Q(2,5),Q(1)),
                     ('outer',Q(7,10),Q(53,100),Q(7,10))]:
        assert s<1 and t<1
        a=choi(s,s*h,Q(0),s);b=choi(t,Q(0),t/h,t)
        for m in [a,b]:
            assert [m[0][0]+m[1][1],m[2][2]+m[3][3],m[0][2]+m[1][3]]==[1,1,0]
        lo=min(minors(a)+minors(b))
        assert (lo>=0)==(1/t-t>=1/h and 1/s-s>=h)
        assert ((1/s-s)*(1/t-t)>=1)==(tag!='outer')
        assert (lo<0)==(tag in ['outer','bad_basis'])
        out.append(dict(name=tag,s=str(s),t=str(t),h=str(h),smallestMinor=str(lo),
              choiA=[[str(y)for y in x]for x in a],choiB=[[str(y)for y in x]for x in b]))
    Path('data/choi.json').write_text(json.dumps(out,indent=2)+'\n')
    print('150 Choi principal minors evaluated, 3 passes and 2 negative controls')
    # Triangle edges containing the origin strictly on the left.
    # Force a rejecting vertex in every strict test for the critical shear U/2,V/2.
    count=0
    def cross(a,b):return a[0]*b[1]-a[1]*b[0]
    pts=[(i,j)for i in range(-3,4)for j in range(-3,4)if i or j]
    for u,v,w in combinations(pts,3):
        if cross(u,v)<0:u,v=v,u
        edges=[(u,v),(v,w),(w,u)]
        if min(cross(l,r)for l,r in edges)<=0:continue
        count+=1
        assert any(max(Y*(Y-y),x*(x-X))>=x*Y-y*X for (x,y),(X,Y) in edges)
    print(count,'interior triangles hit at least one active or violated edge')
    # Regenerate the native tables using direct matrix products, no imports from the main code.
    def direct(w):
        M=[[1,0],[0,1]]
        for j in w:
            T=[[1,int(j=='a')],[int(j=='b'),1]]
            M=[[sum(T[x][k]*M[k][y] for k in [0,1]) for y in [0,1]]for x in [0,1]]
        return M
    for name in ['Edge','Latch']:
        s=Path('native/'+name+'.obl').read_text()
        ws=re.search(r'case \[([a-z,]+)\]',s)[1].replace('ready','').split(',')
        get=lambda fn:[int(fn(w))for w in ws]
        cols={k:json.loads(v) for k,v in re.findall(r'read (\w+) = (\[[0-9,]+\])',s)}
        raw=lambda w:direct(w)[0][0]
        last=lambda w:w.endswith('b')
        if name=='Latch':
            calc=dict(frame=[0]*7,fresh=get(lambda w:not w),last=get(last),after=[0]*7,
                order=get(last),num=get(raw),count=get(lambda w:w.count('b')),len=get(len))
        else:
            off=lambda w:direct(w)[0][1]+direct(w)[1][0]
            calc=dict(gain=get(raw),off=get(off),passes=get(lambda w:off(w)>=raw(w)),
                balanced=get(lambda w:not ('aa'in w and 'bb'in w)),first=get(lambda w:w.startswith('b')),last=get(last))
        assert cols==calc
    print('All 14 native case columns reconstructed')
    # Exact grid, using denominator 100 throughout.
    with open('data/region.csv','w') as f:
        wr=csv.writer(f,lineterminator='\n');wr.writerow(['s100','t100','triangle','qubit'])
        for i,j in product(range(1,101),repeat=2):
            s,t=Q(i,100),Q(j,100)
            wr.writerow([i,j,int(s+t<=1),int((1/s-s)*(1/t-t)>=1)])
if __name__=='__main__':run()
