from sector import F,save,read,dot,lift
from itertools import product
# Cost vector in the ten original coordinates, then AC lag 1 through 11.
coeff=[127,-23,2,-78,76,0,35,31,-76,-27,0,-21,-8,-12,-1,-6,-1,0,1,-6,1,-2]
def lower(a):
    states=list(product([-1,1],repeat=2))
    d=[[0 if j==i else None for j in range(4)] for i in range(4)]
    for i in range(12):
        u=a[i];v=a[(i+1)%12]
        weight=-23*u+sum(z*a[(i-j)%12] for j,z in enumerate(coeff[11:],1))
        M=[[127+2*u*b+76*b*h+31*u*h-27*b*v+c*(weight-78*b-76*h+35*k)
            for h,k in states] for b,c in states]
        d=[[min(row[j]+M[j][k] for j in range(4) if row[j] is not None) for k in range(4)] for row in d]
    return min(d[i][i] for i in range(4))
v=[lower(a) for a in product([-1,1],repeat=12)]
x=list(map(F,read('examples')['cases'][2]['x']))
cost=dot(coeff,lift([1]+x)+[x[0]]*11)
assert min(v)==0 and cost==F(-12,19)
save('twelve',dict(coeff=coeff,minimum=min(v),cost=cost,zeros=v.count(0),paths=len(v)))
print('Order 12: all 4096 A words, 4-state closed B,C minima. Target cost',cost)
from sector import check_face,decide
G=[47,-49,2,-23,19,0,21,15,-22,-10,0]
weights=[1,0,-1,-1,-5,-4,-9,-1,-1,-3,-4,-6]
assert check_face(G,weights,False)==(5,16384)
outside=list(map(F,read('examples')['outside']))
assert dot(G,lift([1]+outside))==F(-4,13)
print('The 82 cuts alone pass a global negative at margin',decide(outside)['margin'],'lag-five separation -4/13')
