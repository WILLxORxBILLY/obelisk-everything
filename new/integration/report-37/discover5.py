from fix import *
B,_=table(0);n=175;key='H0-2dddd'
H=sparse.load_npz(m+key+'.npz')
ii=np.flatnonzero((np.diff(H[:,502:].indptr)==0).reshape(n,n).diagonal())
K=H[np.arange(n*n).reshape(n,n)[np.ix_(ii,ii)].ravel()]
assert not K[:,502:].nnz
d=[]
for tag in ['26-20','28-24']:
    a=fact(B,tag);u=mat(K,len(ii),a).astype(float)
    d.append(u/u[0,0])
G=sum(d)
def val(S):
    u=G[np.ix_(S,S)]
    f=np.sqrt(u.diagonal())
    e,v=np.linalg.eigh(u/f[:,None]/f[None,:])
    z=v[:,0]/f
    return max(z@u[np.ix_(S,S)]@z for u in d),z
S=list(range(len(G)))
while len(S)>1:
    e,j=min((val(S[:j]+S[j+1:])[0],j)for j in range(len(S)))
    if e>=-1e-6:break
    S.pop(j)
e,v=val(S)
for b in range(1,1000):
    y=np.rint(v*b/abs(v).max())
    if max(y@u[np.ix_(S,S)]@y for u in d)<0:break
assert b<999
print(len(S),e,y,[y@u[np.ix_(S,S)]@y for u in d])
print(np.load(m+key+'.npy')[:,ii[S]].T)
import pathlib
pathlib.Path('certificates/fifth.json').write_text(json.dumps(dict(v=y.astype(int).tolist(),rows=np.load(m+key+'.npy')[:,ii[S]].T.tolist()))+'\n')
