"""The solver only sees the public masks, the budget and one scalar per issued request."""
from slices import *
from finite import run6,run8
def solve(n,t,method,raw):
    def plan(ask):
        if n==6:return run6(t,ask)
        return run8(Path('data/t%d.bin'%t).read_bytes(),ask)
    if method=='direct':return dict(frame=plan(raw))
    pre=Slice(n,4,1,t,raw,True)
    F=plan(pre.logical)
    return dict(frame=F,prefix=pre.setup,coefficients=pre.v,logical=pre.used)
if __name__=='__main__':
    def issue(x,y,z):
        print(x,y,z,flush=True)
        v=int(input())
        if v not in [0,1]:raise ValueError('no data')
        return v
    os.chdir(LIB)
    print('result',json.dumps(solve(int(sys.argv[1]),int(sys.argv[2]),sys.argv[3],issue)))
