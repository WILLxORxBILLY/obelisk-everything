"""Exact cut recurrence. The concave congestion root is evaluated at the incoming bound."""
import json,math
def improved(M):
    A=0;hits=0
    for h in range(M-3,7,-1):
        m=M-h;n=(m-1)//2*2
        A=max(A,(3*(m-2)**2+1)//2)
        gain=2*m-1
        if h<M//4 and (h-1)**2*A>=2*n*h:
            twice=n+math.isqrt(n*n+8*n*h*A)
            b=2*max(1,math.isqrt((M+n)*n//m)//2)
            q=(n+b-1)//b
            G=2*n*(n-1)-2*n*(h+q)-2*(b+h+1)*m-2*M*(q+1)
            gain=max(gain,-((A+twice-G)//h))
        hits+=gain>2*m-1
        A+=gain
    return max(A,(3*(M-9)**2+1)//2),hits
if __name__=='__main__':
    output=[]
    for M,causal,old,w,_ in json.load(open('../19/scale.json')):
        p,g=improved(M)
        assert p<=w
        output.append([M,causal,old,p,w,g])
    print(json.dumps(output))

