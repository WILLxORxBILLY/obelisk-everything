import sys; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep438'); sys.dont_write_bytecode=True
import AskingScan as A, itertools
h=A.herm; n=3; x=[h(1<<i,0) for i in range(3)]; y=[h(1<<i,1<<i) for i in range(3)]; z=[h(0,1<<i) for i in range(3)]
# the shared start of three: XXX, ZZI, IZZ held as plus
held=[(A.mul(A.mul(x[0],x[1]),x[2]),0),(A.mul(z[0],z[1]),0),(A.mul(z[1],z[2]),0)]
for name,q in (('X X X',(x[0],x[1],x[2])),('X Y Y',(x[0],y[1],y[2])),('Y X Y',(y[0],x[1],y[2])),('Y Y X',(y[0],y[1],x[2]))):
    for order in itertools.permutations(q):
        R=A.register(3,held,order); Q=A.quantum(3,held,order); par={bin(k).count('1')%2 for k in R}; assert set(R)==set(Q) and all(abs(R[k]-Q[k])<1e-9 for k in R) and len(par)==1
    print(name,': three ask one each, in every order: product of the answers', '+' if par=={0} else '-',', each alone even odds',len(R)==4)
print('answers fixed beforehand could give + - - - :',any(all(s for s in ((a[0]^a[1]^a[2])==0,(a[0]^b[1]^b[2])==1,(b[0]^a[1]^b[2])==1,(b[0]^b[1]^a[2])==1)) for a in itertools.product((0,1),repeat=3) for b in itertools.product((0,1),repeat=3)))
# two share a start: same question same answer at both ends, other questions even
held=[(A.mul(x[0],x[1]),0),(A.mul(z[0],z[1]),0)]; L=[h(1,0),h(0,1),h(1,1)]; M=[h(2,0),h(0,2),h(2,2)]
print('two with a shared start, tables',[[sorted(A.register(2,held,(a,b))) for b in M] for a in L])
