"""Error of replacing exact shifted forms by the prepared coefficients.
The entire ambient bulk box is covered, including fictitious corners.
Derivatives here are of the forms, not the price or slice reductions.
"""
from check import digests,Q
import csv,sys,json
from pathlib import Path
assert __debug__
S=1<<128

def term(a,b,i):
    # Triple encodes absolute value, absolute first and second pure derivatives.
    y=[Q(1),Q(0),Q(0)]
    for c,d,e in [(Q(289,128),4,4)]*a+[(Q(5,8),1,0)]*b+[(Q(1,2),1,0)]*i:
        x,h,k=y
        y=[x*c,h*c+x*d,k*c+2*h*d+x*e]
    return y

def compute(root,r,p,out):
    q=json.loads((root/digests[p][0]).read_bytes())
    for _ in range(5):assert next(r)[1]=='header'
    for name in 'ABCDEFGR':
        fs,m=q['K'][name]
        t=list(map(lambda f:term(*f),fs))
        y=[0,0,0]
        for i,a in enumerate(t):
            for j,b in enumerate(t):
                k,v,i1,j1,l,h,_,_,u=next(r)
                assert (k,v,i1,j1)==(p,name,str(i),str(j))
                f=Q(float.fromhex(u))*S
                delta=max(abs(f-int(l)),abs(f-int(h)))/S
                for z in range(3):y[z]+=a[z]*b[0]*delta
        out.writerow([p,name,*[-((-w*10**15)//1) for w in y]])

if __name__=='__main__':
    root=Path(sys.argv[1])
    it=csv.reader(open('intervals.csv'));next(it)
    with open('debit.csv','w') as g:
        out=csv.writer(g,lineterminator='\n')
        out.writerow(['price','form','units_10^-15_value','first_pure','second_pure'])
        for p in ('23/200','3/20'):compute(root,it,p,out)
    assert not next(it,None)
    y={}
    for p,n,*_,v in list(csv.reader(open('shift.csv')))[1:]:
        y[p]=y.get(p,0)+int(v)*(8 if n in 'ABC' else 4 if n in 'DE' else 1)
    for p,v in y.items():
        assert v*10**15 < 4300*S
        print(p,'true pair coefficient substitution alone, absolute error <=',-((-v*10**15)//S),'x 10^-15')
    r=list(csv.reader(open('debit.csv')))[1:]
    print('ambient maxima in units 10^-15',*[max(int(x[j]) for x in r) for j in range(2,5)])
