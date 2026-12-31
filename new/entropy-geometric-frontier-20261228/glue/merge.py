"""Rank, 4380 closing tests and countermodels. All signs and actions use the actual trace."""
import runpy
from pathlib import Path
globals().update({k:v for k,v in runpy.run_path(str(Path(__file__).with_name('panel.py'))).items() if not k.startswith('_')})
def H(x,y):return 4*x*y/(x+y)
def check(p,q,u,v):
    lhs=H(p+u,q+v)-H(p,q)-H(u,v)
    rhs=(p+q)*(u+v)/(p+q+u+v)*((p-q)/(p+q)-(u-v)/(u+v))**2
    assert lhs==rhs and lhs>=0
    return lhs
def flat_rank(E):
    return rank([{i:1,j:-1} for i,j in E])
def cube(d):
    return [(i,i^(1<<j))for i in range(8) for j in range(d)if not(i>>j&1)]
# A double star on all flat names and a rooted tree in the address cube.
flat=[(0,j)for j in range(269,286)]+[(i,269)for i in range(1,269)]
cube_tree=[(i,i&(i-1)) for i in range(1,8)]
assert flat_rank(flat)==285 and flat_rank(cube_tree)==7
assert all(flat_rank(flat[:i]+flat[i+1:])==284 for i in range(285))
for r in range(4):
    assert flat_rank(cube(r))==8-(1<<(3-r))
# Last-merge equations. Rows are flat plus, flat minus, address, delay and toggle mask.
rows0=[(0,269,a,j,0)for a in range(8)for j in range(512-int(a>0))]
rows1=[(0,269,i,0,i^j)for i,j in cube_tree]
rows2=[(i,j,0,0,0)for i,j in flat[1:]]
tests=rows0+rows1+rows2
assert len(set(tests))==4380
# Restore phase after each delayed slide. A constant toggle is in the physical translate bank.
tmp=b[:]
for i in range(258):tmp=[tmp[k]^tmp[(k+1)%512] for k in I]
assert tmp==[1]*512
assert all(b[i]^b[(i+2)%512]^b[(i+256)%512]^b[(i+258)%512]==1 for i in I)
# Check actual pullbacks without replacing the address law by a uniform draw.
def trial(m):
    fl=[Q(x)for x,n in m['flats'] for _ in range(n)]
    a=Q(m['a']); wa=[a*Q(t)for t in m['w']]
    z=list(map(Q,m['z']))
    signs=[[w*(1+z[i]*(1-2*y))/2 for i,w in enumerate(wa)]for y in (0,1)]
    out=[]
    for i,j,k,l,d in tests:
        u=signs[b[l]][k];v=signs[1-b[l]][k^d]
        out.append(check(fl[i],fl[j],u,v))
    return [sum(x==0 for x in out),str(max(out)),next((i for i,x in enumerate(out)if x),None)]
data=json.loads(Path('../mass/mass.json').read_text())
trials=[]
for i,m in enumerate(data['models']):
    result=trial(m)
    assert (result[0]==4380)==(i==0)
    trials.append(result)
    print(m['name'],'passed',result[0],'first failure zero-based',result[2])
# Different address cosets pass even all compositions on two directions.
weights=[Q(3,16)]*4+[Q(1,16)]*4
assert sum(weights)==1
for d in range(8):
    for a in range(8):
        u=sum(weights[a^d*b[i]]for i in I if not b[i])/512
        v=sum(weights[a^d*b[i]]for i in I if b[i])/512
        assert (u==v)==(d<4)
print('Constant direction obtained by XOR of 0,2,256,258 | cosets verified on raw phases')
# A real kernel for the missing-delay obstruction certified over Q by invertibility and row support.
e=inv
assert sum(e)%L==pow(256,-1,L)
# Spike equality among all queried flat pairs can occur under a wrong law.
assert 3*(Q(22,31)**2+Q(12,961))**2==64*Q(12,961)
# Occupational counterexample with all required macro phases present.
assert Q(4096,150528)==Q(4,147) and Q(8192,154624)!=Q(4,147)
save('merge',dict(tests=tests,trials=trials,cube=cube_tree,flat=flat,coeff=[0,2,256,258]))
print('PASS')
