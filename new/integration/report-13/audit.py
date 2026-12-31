"""Independent integer arithmetic, candidate enumeration and price checks. No SDP optimizer."""
from stairs import *
import json
def candidates(v):
    a=F(2)-2*v
    # Number of two-link arms allowed at a double saver, above 4/5.
    assert v>F(4,5)
    # At v above .88 no continuing arm. At v above .9 at most two neighbors.
    out=[]
    for s in [1,2]:
        for m in range(1,4):
            for b in range(m+1):
                if s==2 and (b>1 or v>F(22,25) and b or v>F(9,10) and m>=3):continue
                out.append(dict(s=s,m=m,b=b,k=s+m+b))
    return out

def check():
    for k,t,want in [(5,9015,[(1,2,2),(1,3,1)]),(6,8801,[(1,3,2)]),(7,8310,[(1,3,3)])]:
        rows=candidates(F(t,10000))
        assert [(a['s'],a['m'],a['b']) for a in rows if a['k']==k]==want
    assert max(a['k'] for a in candidates(F(8001,10000)))==7
    count=tests=0
    for n in [14,16]:
        f={14:'fourteen',16:'sixteen'}[n]
        k=n//2-1
        cert=json.loads(Path('certificates/'+f+'-bounds.json').read_text())
        assert cert['p']==[str(CONTACTS[n]),str(CONTACTS[n]+1),32]
        for i in range(5000,6667):
            p=F(i,10000)
            d=n if 2*p==1 else 2*n-k+int(p*10**32>CONTACTS[n])
            assert price13(n,p,True)==d
            count+=1
        for a in (0,1):
            assert price13(n,F(CONTACTS[n]+a,10**32))==2*n-k+a
            count+=1
        assert price13(n,F(2,3))==2*n-k+1
        count+=1
    for r in [*range(3,125),10**6,10**15]:
        for k in (5,6,7):
            assert decision13((r-1)*k+2,k,1-F(1,r),True) is False
            count+=1
        for k,v in [(5,F(9015,10000)),(6,F(22,25)),(7,F(831,1000))]:
            p=1-1/(r-1+v)
            n=(r-1)*k+2
            assert decision13(n,k,p,True)
            D=fan_data(k,r,p)
            C=D['left']+D['right']
            assert len(C)==3*k-2 and len(D['edges'])==2*k-1
            for i,(x,y,h) in enumerate(D['edges']):
                assert 0<F(h)<1
                u={D['left'][j] for j,t in x}
                w={D['right'][j] for j,t in y}
                assert len(u)==len(w)==1
                if i>=k-1:
                    a=i-k+1
                    assert (u|w)=={a,a+k}
                    assert F(h)==(v-1-int(a==0)+C.count(a))*(1-p)
            tests+=1
        for k in [8,9,100,10**15]:
            assert not decision13((r-1)*k+2,k,1-1/(r-1+F(80001,100000)),True)
            count+=1
    print(count,'rational prices or saving tests,',tests,'compressed fan diagrams and three candidate lists')
if __name__=='__main__':check()
