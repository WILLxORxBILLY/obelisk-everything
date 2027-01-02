# check of Late.hardly_ever on one pair (exact sums): from a record with a x, b y, c z things made in a run, chance that ONE given ready thing is made within L acts, against 26 M^2 / s  (M = 4 meanings)
import math
def chance(a,b,L):
    # start: a of x, b of y; the given one is [y,x]
    W={(a,b,0):1.0}
    for n in range(L):
        Z={}
        for (p,q,r),w in W.items():
            rx=2*q*r+a-p; ry=2*p*r+b-q; rz=2*p*q-r; k=rx+ry+rz
            for d,m in(((1,0,0),rx),((0,1,0),ry),((0,0,1),rz-1)):
                if m>0: t=(p+d[0],q+d[1],r+d[2]); Z[t]=Z.get(t,0)+w*m/k
        W=Z
    return 1-sum(W.values())
for a in (2,5,10,20): print(a,'x and',a,'y: made within 20, 40, 80 acts:',*['%.4f'%chance(a,a,L) for L in (20,40,80)],'| about',round(math.pi/4/a,4),'ever')
