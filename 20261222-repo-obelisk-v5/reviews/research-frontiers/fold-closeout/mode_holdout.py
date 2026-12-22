"""Train one signed cosine write/read pair, freeze it, then run a mesh and stencil holdout."""
import argparse, hashlib, json, math
from pathlib import Path
from itertools import combinations_with_replacement
import numpy as np
from scipy import linalg, sparse, special
import folding_forecast as base

WRITE = list(combinations_with_replacement([1,3,5],2))
READ = list(combinations_with_replacement([0,2,4],2))
TIME = 1/32

def columns(host, pairs):
    r = (np.array([host.y[s] for s in host.sites])+0.5)*np.pi/host.n
    z = (np.array([host.x[s] for s in host.sites])+0.5)*np.pi/host.n
    return np.stack([(np.cos(i*r)*np.cos(j*z) + np.cos(j*r)*np.cos(i*z))/(1+(i==j))
                     for i,j in pairs],axis=1)

def heat(G, exit_rate, X):
    z = TIME*exit_rate
    k = 1
    while math.log(2)+math.hypot(z,k)-z-k*math.asinh(k/z)>math.log(1e-13):
        k+=1
    c = 2*special.ive(np.arange(k+1),z)
    c[0] /= 2
    A = sparse.eye(G.shape[0],format="csr")+G/exit_rate
    p, v = X.copy(), A@X
    Y = c[0]*p + c[1]*v
    for coeff in c[2:]:
        p,v = v,2*(A@v)-p
        Y += coeff*v
    return Y

def bases(host):
    G,r,exit_rate = base.symmetric_heat(host)
    U,V = columns(host,WRITE)*r[:,None], columns(host,READ)*r[:,None]
    return G,r,exit_rate,U,V

def balance(host):
    mass = np.array([float(host.vol[s])/host.n**2 for s in host.sites])
    ext = np.array([s[0]=="E" for s in host.sites])
    totals = mass[ext] @ columns(host,WRITE)[ext]
    assert np.max(abs(mass @ columns(host,WRITE)))<1e-14
    return totals

def invroot(M):
    vals,vecs = linalg.eigh(M)
    assert min(vals)>1e-8
    return (vecs/np.sqrt(vals)) @ vecs.T

def block(host):
    G,r,exit_rate,U,V = bases(host)
    return V.T@heat(G,exit_rate,U), U.T@U, V.T@V

def without(v,w):
    if np.linalg.norm(w)>1e-12:
        v = v-w*((v@w)/(w@w))
    if np.linalg.norm(v)<1e-12:
        return None
    return v/np.linalg.norm(v)

def train(hosts):
    h=hosts["Cone3D"](32)
    C,S,D = block(h)
    W,Sw,Dw = block(hosts["WeightedTable"](32))
    assert np.allclose(S,Sw) and np.allclose(D,Dw)
    N = linalg.null_space(balance(h)[None,:])
    U,V = N@invroot(N.T@S@N), invroot(D)
    C,W = V.T@C@U,V.T@W@U
    _,_,starts = linalg.svd(C-W, full_matrices=False)
    best=-1
    for f in np.vstack((starts,np.eye(C.shape[1]))):
        for _ in range(120):
            g=without(C@f,W@f)
            if g is None: break
            y=g@C@f
            if y>best:
                best,F,H=y,f.copy(),g.copy()
            f=without(C.T@g,W.T@g)
            if f is None: break
    assert abs(H@W@F)<1e-11
    return dict(write_pairs=WRITE,read_pairs=READ,write=(U@F).tolist(),read=(V@H).tolist(),
                training_cone=best,training_table=H@W@F,time=TIME,mesh=32,revision=base.REVISION)

def score(hosts,frozen):
    values={}
    for n in (64,128,256):
        values[n]={}
        for label in ("Cone3D","Cone3DExactArea"):
            cone=hosts[label](n)
            f=np.array(frozen["write"])
            g=np.array(frozen["read"])
            t=balance(cone)
            # Same protocol at every mesh: the first cosine coefficient cancels
            # the measured exterior integral. The interior integral then also vanishes.
            correction=(t@f)/t[0]
            f[0]-=correction
            assert abs(t@f)<1e-15
            row=dict(mass_balance_adjustment=correction)
            table=hosts["WeightedTable"](n)
            for name, host in [("cone",cone),("folded",table)]:
                G,r,ex,U,V=bases(host)
                src,det=U@f,V@g
                src /= np.linalg.norm(src)
                det /= np.linalg.norm(det)
                row[name]=det@heat(G,ex,src)
            values[n][label]=row
    return values

if __name__=="__main__":
    import sys
    hosts,_=base.load_host_source(base.DEFAULT_REPO)
    if sys.argv[1]=="train":
        result=train(hosts)
    else:
        path=Path(sys.argv[2])
        data=path.read_bytes()
        assert hashlib.sha256(data).hexdigest()==sys.argv[3]
        result=score(hosts,json.loads(data))
    print(json.dumps(result,indent=2))
