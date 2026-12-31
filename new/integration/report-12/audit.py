"""Checks using rational queries, independent integer counts and a numerical Fourier reconstruction."""
from steps import *
import numpy as np
from math import sqrt
def price_check():
    cnt=0
    for n in [11,12]:
        name='eleven' if n==11 else 'twelve'
        a,b,s=json.loads(Path('certificates/'+name+'-bounds.json').read_text())['p']
        assert GRID[n]==int(a)==int(b)-1 and s==32
        for i in range(1,10001):
            p=F(i,10000)
            ans=12 if 2*p<=1 else 2*n-sum(p<=a for a in [F(GRID[n],10**32),F(2,3),F(3,4),F(5,6),F(n-1,n)])
            assert price12(n,p,True)==ans
            cnt+=1
        for t,x in [(F(int(a),10**32),5),(F(int(b),10**32),4),(F(2,3),4),(F(3,4),3),(F(5,6),2),(F(n-1,n),1)]:
            assert price12(n,t)==2*n-x
            cnt+=1
    for r in range(3,41):
        for n in list(range(1,101))+[10**15+1]:
            assert price12(n,1-F(1,r))==2*n-2*n//(2*r-1)
            assert price12(n,1-1/(r-1+F(63,100)))==2*n-(n-1)//(r-1)
            cnt+=2
    for k in range(2,41):
        for r in range(3,14):
            v=F(3,4);p=1-1/(r-1+v)
            data=path_data(k,r,p);a=len(data['left'])
            assert len(data['edges'])==2*k-1
            for x,y,h in data['edges']:
                assert 0<F(h)<=1
                assert len(set(data['left'][i] for i,c in x))==1
                assert len(set(data['right'][i] for i,c in y))==1
    print(cnt,'rational dimension comparisons and 429 compressed path diagrams')
def fft():
    # Check adjacent Fourier coefficient norms by direct multiplication, without using the Rayleigh formula.
    answer=[]
    th=np.pi*(np.arange(8192)+.5)/8192-np.pi/2
    c=np.cos(th)
    for r in [3,4,5,6,8,10,16,32,100,1000]:
        v=.6562 if r==3 else .636
        for _ in range(20):
            p=1-1/(r-1+v)
            z=(1-sqrt(p))/(1+sqrt(p))
            if r>=4:v=.636+.11*z
        if r==3:
            d=-.77967-.25191*c;G=1+z*(6.31266+1.91142*c-1.25074*c*c)
        else:
            d=-.61-z*(.3+8*z+2.2*c)
            G=1.563217+z*(.47034+z*(5.86031+2*z+110*z*z)+c*(1.4+6*z-10*z*c))
        h=np.stack([np.cos(th/2)*(1-(1-c)*z*d),1j*np.sin(th/2)*(1+(1+c)*z*d),sqrt(z)*np.cos(th/2)*G],axis=1)
        K=2*h[:,:,None]*h[:,None,:].conj()/np.sum(abs(h)**2,axis=1)[:,None,None]-np.eye(3)
        assert np.max(abs(K@K-np.eye(3)))<1e-13
        H=K.mean(axis=0)
        Y=np.mean(K*np.exp(1j*th)[:,None,None],axis=0)
        internal=float(np.linalg.norm(Y[:2,:2],2)**2)
        bank=float(np.linalg.norm(H[:2,2])**2)
        assert bank>(1-p)*(1+v) and internal>p
        answer.append(dict(r=r,v=round(v,10),p=round(p,10),actual=round(internal,10),
                           bank=round(bank,10),demand=round((1-p)*(1+v),10)))
    f=Path('certificates/wave.json')
    txt=json.dumps(answer,indent=1)+'\n'
    if '--write' in sys.argv:f.write_text(txt)
    assert f.read_text()==txt
    print('Numerical Fourier cross-check at ten degrees with 8192 angles each')
if __name__=='__main__':price_check();fft()
