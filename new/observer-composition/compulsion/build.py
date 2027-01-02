from roots import *
def evidence(k):return json.loads(Path('evidence/'+k+'.json').read_text())
R=evidence('roots')
# Orthogonal Coxeter eigenspaces for graphics only.
def project():
    ids=[index[x] for x in R['tree']]
    C=np.linalg.cholesky(G[ids][:,ids])
    X=np.linalg.solve(C,G[ids]).T
    O=np.eye(8)
    for a in C:O=O@(np.eye(8)-np.outer(a,a))
    vals,V=np.linalg.eig(O)
    out=[]
    for k in [1,7]:
        v=V[:,np.argmin(abs(vals-np.exp(2j*np.pi*k/30)))]
        z=X@v
        z=z/z[0]*abs(z[0])*np.sqrt(2)
        assert np.max(abs(z[ids]-(C@v)/(X[0]@v)*abs(X[0]@v)*np.sqrt(2)))<1e-8
        out.extend([z.real,z.imag])
    return np.round(np.array(out).T*10**6).astype(int).tolist()
db=dict(banks=BANKS,rows=ROWS,R=R,L=evidence('local'),C=evidence('certificate'),
        T=evidence('trits'),F=evidence('controller'),P=project(),norm=[normal(g,0) for g in BANKS.values()])
html=Path('lab.html').read_text().replace('__DATA__',json.dumps(db,separators=(',',':'))).replace('__CODE__',Path('lab.js').read_text())
out=Path('index.html')
if '--record'in sys.argv:out.write_text(html)
assert out.read_text()==html
