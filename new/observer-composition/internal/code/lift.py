"""Optional extra output where the physical reader phase is itself observable."""
from compile import *
from itertools import combinations
import json
def physical_delta(n,z):
    d=width(n)
    h,q=split(n,z[:d]);a=project(h,z[d:d+n])
    return delta(n,z)+[(1^role(q,a))&(1^dot(a[::2],a[1::2]))]
def lift(n):
    k=width(n)
    C=list(range(k))
    A=list(range(k,k+n)); X=list(range(k+n,k+2*n));F=k+2*n+3
    dst=C+X+list(range(F-3,F))
    changeable=(C[-4:] if n==4 else C[k-(n-1)-5:k-(n-1)-2]+C[k-(n-1):])+dst[k:]
    scratch={i:F+r for r,i in enumerate(changeable)}
    l,w=Builder(F+len(scratch)).oracle(n,physical_delta,C+A+X,[scratch.get(i,F) for i in dst])
    mid=[(i,j,'C') for i,j in scratch.items()]
    return l,w+mid+inv(w),F
if __name__=='__main__':
    rec={}
    for n in (4,6):
        S,w,f=lift(n);z=ledger(S,w)
        z.update(exposed=f,scratch=S-f,addressBits=(S+2).bit_length(),positionBits=z['turns'].bit_length(),
                 programBits=2*z['turns']*(S+2).bit_length())
        print('physical-reference',n,z['turns'],S)
        seq=[]
        for op in w:
            t,*a,k=op;seq.append([target(t),*a,*([-1]*(2-len(a))),spell(op)])
        rec[n]=dict(ledger=z,seq=seq)
    Path('lift.json').write_text(json.dumps(rec,separators=(',',':'))+'\n')
