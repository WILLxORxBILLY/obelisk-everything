"""Rational checks of delayed lotteries, rate correction and geometric restoration."""
from fractions import Fraction as F
from math import gcd, lcm
from pathlib import Path
import json, sys

if not __debug__:
    raise RuntimeError("Enable assertions")
ROOT = Path(__file__).resolve().parent
src = json.loads((ROOT / "../signed/atlas/source.json").read_text())["rows"][1]
means = list(map(F, src["m"]))
p = F(3, 620)
u = 1-p
d0 = F(6, 7) + sum(means)/294
U = sum(1-t*t for t in means)/294
assert len(means) == 8 and (d0, U) == (F(src["d"]), F(src["U"]))
assert 64*U == 3*(d0*d0+U)**2 and 269+17+8*512 == 4382

def denominator(seq):
    return lcm(*(t.denominator for t in seq))

def dot(x, y):
    return sum((a*b for a,b in zip(x,y, strict=True)), F(0))

def norm(x):
    return sum(map(abs,x))

def mul(A,x):
    return [dot(row,x) for row in A]

def left(x,A):
    return mul(list(zip(*A)), x)

def diff(x,y):
    return [a-b for a,b in zip(x,y, strict=True)]

def shifted(t,A):
    return [[(t if i == j else 0)-v for j,v in enumerate(row)] for i,row in enumerate(A)]

def solve(A,x):
    n = len(A)
    B = [list(row)+[v] for row,v in zip(A,x, strict=True)]
    for j in range(n):
        k = next(i for i in range(j,n) if B[i][j])
        B[j],B[k] = B[k],B[j]
        B[j] = [v/B[j][j] for v in B[j]]
        for i in range(n):
            if i != j and B[i][j]:
                B[i] = diff(B[i],[B[i][j]*v for v in B[j]])
    y = [row[-1] for row in B]
    assert mul(A,y) == x
    return y

def solve_left(A,x):
    return solve(list(zip(*A)),x)

def floor(v,g):
    return F(v*g//1,g)

def logfloor(x):
    k = x.numerator.bit_length()-x.denominator.bit_length()
    return k-int(F(2)**k>x)

def lottery(prob,D,J):
    """Construct and replay as an integer kernel on D^J outcomes."""
    m = len(prob)
    assert D > m and min(prob) >= 0 and sum(prob)==1
    rem = [v*D**J for v in prob]
    assert all(x.denominator==1 for x in rem)
    initial = rem = [int(v) for v in rem]
    parts = []
    sizes = [D-m]+[m*(D-1)]*(J-2)+[m*D]
    for k,count in enumerate(sizes,1):
        base = D**(J-k)
        a = [v//base for v in rem]
        left_over = sum(a)-count
        assert left_over >= 0
        for i in range(m):
            take = min(a[i],left_over)
            a[i] -= take
            left_over -= take
        assert left_over == 0 and sum(a) == count
        rem = diff(rem,[v*base for v in a])
        assert min(rem) >= 0 and sum(rem) == (m*base if k<J else 0)
        parts.append(a)
    # Actual time-j survival and conditional digit draws.
    survive = D**J
    delivered = [0]*m
    for k,(count,row) in enumerate(zip(sizes,parts, strict=True),1):
        stay = m if k==1 else int(k<J)
        keep = survive*stay//D
        assert keep*D == survive*stay and (survive-keep)%count==0
        num = (survive-keep)//count
        delivered = [v+num*w for v,w in zip(delivered,row,strict=True)]
        survive = keep
    assert survive == 0 and delivered==initial
    return lcm(D,*sizes),parts

def modes(K,N,b):
    Q = 2**b
    r,eta,d = F(2,3),F(1,16),F(1,256)
    s1 = F(4,5)
    lam = [u*r**j for j in range(1,K+1)]
    W = [(-1)**(j-1)*d**j for j in range(1,K+1)]
    A = [[F(0)]*K for _ in range(K)]
    for j in range(K):
        A[j][j] = floor(lam[j]-F(1,Q**2),Q**4)
        if j%2==0:
            A[j][j+1] = floor(eta*(lam[j]-lam[j+1]),Q**4)
    beta = floor(u*s1/(4*K),Q**4)
    rho = F(1,Q)
    delta = [v-A[j][j] for j,v in enumerate(lam)]
    Y = [solve_left(shifted(t,A),[dd]*K) for t,dd in zip(lam,delta)]
    D = [t*dd/beta for t,dd in zip(lam,delta)]
    residual = D[:]
    C = []
    for k in range(N):
        rect = diff(residual,[rho*dd/t for t,dd in zip(lam,D)])
        c = [floor(v,Q**5) for v in solve(Y,rect)]
        assert min(c)>0
        residual = [t*y/rho for t,y in zip(lam,diff(residual,mul(Y,c)))]
        C.append(c)
    S = [row+[c[i] for c in C] for i,row in enumerate(A)]
    S.append([beta]*K+[F(0)]*N)
    for j in range(1,N):
        S.append([F(0)]*(K+N))
        S[-1][K+j-1] = rho
    assert min(map(min,S))>=0 and max(map(sum,S))<=u*s1
    assert Q**5%denominator([x for row in S for x in row])==0
    Z = []
    errs = []
    for j,t in enumerate(lam):
        z = Y[j]+[sum((rho/t)**(k-l)*dot(Y[j],C[k])/t for k in range(l,N))
                  for l in range(N)]
        Z.append(z)
        e = diff(left(z,S),[v*t for v in z])
        want = -beta/t*(rho/t)**N*residual[j]
        assert e == [want]*K+[0]*N
        errs.append(norm(e))
    assert max(errs) < F(1,Q**N)
    perturbed = [row[:] for row in S]
    perturbed[0][K] += F(1,Q**3)
    assert norm(diff(left(Z[0],perturbed),[v*lam[0] for v in Z[0]]))>F(1,Q**N)
    f = [1-sum(row) for row in S]
    assert min(mul(Z,f))>0
    weights = [p*w/g for w,g in zip(W,mul(Z,f))]
    xs = left(weights,Z)
    assert min(xs)>F(1,Q**3)
    M = shifted(F(1),S)
    alpha = [F(round(v*Q**N),Q**N) for v in solve_left(M,xs)]
    x = left(alpha,M)
    assert min(x)>0
    extra = sum(left(alpha,S))
    assert Q**(N+5)%denominator(x+[extra])==0
    assert dot(x,solve(M,[F(1)]*(K+N)))-sum(x)==extra
    # Mesh at a deliberately conservative finite scale.
    size = 4096
    ideal = solve_left(shifted(u,S),[(v+F(1,size**2))*u for v in x])
    y = [-floor(-v,size**4) for v in ideal]
    z = 1-sum(y)
    new = [t/z for t in diff([u*v for v in y],left(y,S))]
    assert min(diff(y,x))>=0 and min(new)>=0 and sum(new)<p
    T = [row+[F(0)] for row in S]+[new+[u]]
    total = y+[z]
    assert left(total,T)==[v*u for v in total]
    damaged = [row[:] for row in T]
    damaged[-1][0] += F(1,Q**3)
    assert left(total,damaged)!=[v*u for v in total]
    cur = x[:]
    whole = total[:]
    worst = F(0)
    for n in range(16):
        assert dot(whole,[1-sum(row) for row in T])==p*u**n
        err = abs(dot(cur,f)-p*sum(w*t**n for w,t in zip(W,lam)))
        bound = norm(diff(x,xs))*(u*s1)**n
        if n:
            bound += norm(weights)*max(errs)*n*(u*s1)**(n-1)
        assert err<=bound
        worst = max(worst,err)
        cur = left(cur,S)
        whole = left(whole,T)
    row = dict(K=K,N=N,b=b,grid_bits=5*b,initial_grid_bits=(N+5)*b,
               target=lam,initial=W,max_residual_log2_floor=logfloor(max(errs)),
               max_exit_error_log2_floor=logfloor(worst),negative=sum(x),miss_moment=extra)
    return row,x+[F(0)],total


def packet(row,x,total):
    # A finite control at the eight exact Report 19 biases. The two earlier
    # plateaux are convenient test data, not logistic optimizers.
    L, split = 900,145
    J = row["N"]+5
    Q = 2**row["b"]
    def interval(a,b):
        def trest(t):
            return (t+u/p)*u**(t-1)
        return u**(a-1)-u**(b-1), trest(a)-trest(b)
    e1,t1 = interval(1,split)
    e2,t2 = interval(split,L-2)
    early = [[e1,e2],[t1,t2]]
    w1,w2,w = p*u**(L-3),p*u**(L-2),u**(L-1)
    assert e1+e2+w1+w2+w==1 and L-2>J
    tail = [w*sum(x),w*(L*sum(x)+row['miss_moment'])]
    control = []
    for m in means:
        target = [F(1,2),(1-abs(m))/(2*p)]
        dates = [[F(1),F(1)],[F(L-2),F(L-1)]]
        ideal = solve(early,diff(diff(target,tail),mul(dates,[w1/2,w2/2])))
        s = [floor(v,2**48) for v in ideal]
        assert 0<min(s)<=max(s)<1
        a,b = solve(dates,diff(diff(target,tail),mul(early,s)))
        assert 0<a<w1 and 0<b<w2
        assert diff(diff(diff(target,tail),mul(early,s)),mul(dates,[a,b]))==[0,0]
        assert a!=w1/2 or b!=w2/2
        late = [[a,b]+[w*t for t in x],[w1-a,w2-b]+[w*t for t in diff(total,x)]]
        assert sum(late[0])==F(1,2)-dot(s,[e1,e2])
        assert sum(late[1])==F(1,2)-dot([1-t for t in s],[e1,e2])
        assert abs(m)==1-2*p*target[1]
        bits = []
        for masses in late:
            P = [v/sum(masses) for v in masses]
            common = denominator(P)
            base = Q*(common//gcd(common,Q**J))
            slot,parts = lottery(P,base,J)
            assert min(map(min,parts))>=0
            bits.append(dict(direct_bits=(common-1).bit_length(),
                             base_bits=(base-1).bit_length(),slot_bits=(slot-1).bit_length()))
        control.append(dict(m=m,early=s,lottery=bits))
    return control

rows = []
for K in (2,4):
    for N in (3,4,5,6,8):
        row,x,total = modes(K,N,32)
        rows.append(row)
        print("K",K,"N",N,"floor log2 pole defect",row['max_residual_log2_floor'],
              "floor log2 maximum error among 16 exits",row['max_exit_error_log2_floor'])
control = packet(row,x,total)
print("All eight original signed means and geometric exits restored, 16 delayed sign lotteries")
sample = []
for J in (3,5,9,17,33,65):
    D = 257
    nums = [D**J//7+5,D**J//3-1,D**J//6+1]
    nums.append(D**J-sum(nums))
    vals = [F(x,D**J) for x in nums]
    slot,parts = lottery(vals,D,J)
    assert denominator(vals)==D**J
    sample.append(dict(steps=J,outcomes=len(vals),base=D,common_slot=slot,
                       direct_bits=(D**J-1).bit_length(),slot_bits=(slot-1).bit_length()))
    assert sum(parts[0])==D-len(vals)
    assert parts[0][0]<=D
print("Base",D,"delayed slots",(slot-1).bit_length(),"bits versus",sample[-1]['direct_bits'],"direct bits")
out = dict(description="Exact finite controls, rational rate proxies and two fitted early plateaux",
           packet=dict(p=p,d=d0,U=U,means=means,L=900,split=145,late=control),
           modes=rows,lottery=sample)
data = json.dumps(out,indent=2,default=str)+'\n'
dest = ROOT/'arithmetic.json'
if '--build' in sys.argv:
    dest.write_text(data)
assert dest.read_text()==data
print("PASS")
