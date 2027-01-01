"""Rational residuals around proposed bases, with projector error bounds in 04-record.md."""
import os,sys,json
from pathlib import Path
os.chdir('inputs')
sys.path.insert(0,'.')
from coupled import assemble,sign,tensor,Mat,eye,Q,build
H,G,M,K=assemble()
A=tensor(Mat([[1,0,0],[0,-1,0],[0,0,1]]),sign(1,-1))
spec=json.load(open('certificates/coupled.json'))
assert spec['bits']==76
scale=10**40
p=Path('../data/bases.txt')
if '--propose' in sys.argv:
    import mpmath as mp
    mp.mp.dps=65
    e,V=mp.eigsy(mp.matrix([[mp.mpf(int(x.p))/int(x.q) for x in row]for row in M.tolist()]))
    p.write_text('\n'.join(str(int(mp.nint(v*scale)))for v in list(e)+[V[i,j] for i in range(48)for j in range(48)])+'\n')
v=[Q(int(w),scale)for w in p.read_text().split()]
V=Mat(48,48,v[48:])
ev=v[:48]
assert ev[::2]==ev[1::2]
z=ev[::2]
assert min(b-a for a,b in zip(z,z[1:]))>Q(1,100000)
assert max(map(abs,(V.transpose()*V-eye(48)).entries()))<Q(1,10**37)
assert max(map(abs,(M*V-V*build(48,48,lambda i,j:ev[i] if i==j else 0)).entries()))<Q(1,10**37)
B=V.transpose()*A*V
assert sum(ev)==1 or abs(sum(ev)-1)<Q(1,10**36)
res={'spectrum':[[[str(int(Q(int(a)*10**16,2**76).floor())-1),str(int(Q(int(b)*10**16,2**76).ceil())+1)]for a,b in row[::2]]for row in spec['spectra']]}
for a,b in zip(z,z[1:]):
    assert b/a>1+Q(1,10000) and z[-1]/z[0]<200
def enclose(x):
    return [int((x*10**18).floor())-1,int((x*10**18).ceil())+1]
w=[[min(x,y)*sum(B[2*i+l,2*j+k]**2 for l in range(2)for k in range(2))for j,y in enumerate(z)]for i,x in enumerate(z)]
W=sum(v for i,row in enumerate(w) for j,v in enumerate(row)if i!=j)
res.update(total=enclose(W),matrix=[[enclose(v)for v in row] for row in w])
print(json.dumps(res,sort_keys=True))
