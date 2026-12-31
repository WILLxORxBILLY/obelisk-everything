"""A single family of delayed C readings. Infer the forced recurrence exactly."""
from predict import *

def first_kernel(lags):
    for n in range(2,len(lags)+2):
        c=[F(1)]+list(map(F,lags))
        M=[[c[abs(i-j)] for j in range(n)] for i in range(n)]
        for i in range(n):
            if M[i][i]<0:return 'inconsistent'
            if not M[i][i]:
                if i<n-1:return 'inconsistent'
                f=tuple([-r[-1] for r in M[:-1]]+[F(1)])
                # On a finite sign orbit the first annihilator is a monic integer polynomial.
                if not abs(f[0])==1 or any(u.denominator!=1 for u in f):return 'inconsistent'
                return tuple(map(int,f))
            M[i]=[u/M[i][i] for u in M[i]]
            for j in range(n):
                if i!=j:M[j]=[u-M[j][i]*v for u,v in zip(M[j],M[i])]
    return None

def calibrated(x,lags):
    f=first_kernel(lags)
    if not f:return dict(status='no singularity supplied')
    if f=='inconsistent':return dict(status='no',reason=f)
    if any(abs(F(z))>1 for z in lags):return dict(status='no',reason='range')
    labels,E=graph(f)
    return dict(solve_graph(x,labels,E,cal=(1,lags)),polynomial=f)

def tests():
    y=[0]*10
    assert calibrated(y,[0,0])['status']=='no singularity supplied'
    z=[0]*10;z[5]=F(-1,3)
    # Balanced period-four calibration, three genuinely noisy added comparisons including gap one.
    a=calibrated(z,[F(-1,3)]*3)
    assert a['status']=='yes' and a['polynomial']==(1,1,1,1)
    z[0]=F(1,10)
    b=calibrated(z,[F(-1,3)]*3)
    assert b['status']=='no'
    assert calibrated(z,[0,0,1,1])['status']=='no'
    save('calibration',[a,b])
    print('Calibrated endpoint: singular noisy triple, tail obstruction and inconsistent continuation verified')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(calibrated(json.loads(sys.argv[1]),json.loads(sys.argv[2])),default=str))
