"""Exact integer floors. A[h] counts swaps across cut h or farther out."""
import json,math
def improve(M):
    A=[0]*(M+1);wins=0;first=None
    for h in range(M-3,7,-1):
        m=M-h;n=m-1
        S=max(A[h+1],(3*(m-2)**2+1)//2)
        gain=2*m-1
        G=2*n*(n-1)-2*(n+m)*(h+1)-2*M-2*n
        if (h-1)**2*S>=2*n*h:
            twice=n+math.isqrt(n*n+8*n*h*S)
            gain=max(gain,-((S+twice-G)//h))
        base=gain
        if G>S+h*gain:
            l=3
            while l<m:
                # Larger widths cannot help once just the static loss is too large.
                t=G-S-n*(l+1)
                if t<=h*gain:break
                B=A[h+l+1]
                assert B<=S
                gain=max(gain,-((2*h*(S-B)-l*t)//(l*h)))
                l+=max(1,l//6)
        if gain>base:
            wins+=1
            if h==8:first=gain
        A[h]=S+gain
    return max(A[8],(3*(M-9)**2+1)//2),wins,first
if __name__=='__main__':
    out=[]
    for M,_,o,p,w,_ in json.load(open('../20/scale.json')):
        a,t,f=improve(M)
        assert max(p,o)<=a<=w
        out.append([M,max(p,o),a,w,t,f])
    print(json.dumps(out))
