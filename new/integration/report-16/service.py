"""Mass-realized independent signals, no internal clock input, exact oracle and fault controls."""
from fold import *
from math import lcm

paid=[0,0,1,2,3,3,4,5,5,6,7,8,8,9,10]
def cube():
    M=sy.Matrix(S['integer_rows'])
    diag=[lcm(*[int(v.q) for v in M.inv()[:,i]]) for i in range(10)]
    assert diag==[1]*7+[3,1,4]
    inv=np.asarray(M.inv()*sy.diag(*diag),int)
    w=np.zeros((10,6,6),int)
    for j,(a,b) in enumerate(J):
        w[:,a,b]+=inv[j];w[:,a+1,b+1]+=inv[j]
        w[:,a+1,b]-=inv[j];w[:,a,b+1]-=inv[j]
    Z=np.maximum(-w,0).sum(axis=0)
    assert Z.sum()==81 and np.all(w.sum(1)==0) and np.all(w.sum(2)==0)
    bits=(np.arange(1024)[:,None]>>np.arange(10))&1
    T=Z+np.einsum('ij,jkl->ikl',bits,w)
    assert T.min()>=0
    traces,vals=run(T)
    assert np.array_equal(vals[:,I]-vals[0,I],bits*np.array(diag)*np.repeat([64,16,4,1],[3,2,3,2]))
    assert len(set(map(tuple,vals[:,I])))==1024
    print('Q81 full cube, 1024 nonnegative tables, scaled increments',diag)
    return dict(base=Z.tolist(),axes=w.tolist(),increments=diag,taps=vals[0,I].tolist())

def gates():
    labels=[1<<k for k in paid]
    offsets=np.cumsum([0]+labels)
    n=int(sum(labels));assert n==2344
    dims=np.repeat(np.arange(15),labels)
    # common action for verified fold, tap-zero and tap-one, plus identity on bad
    move=[]
    for letter in [-1,0,1]:
        edges={}
        for j,(a,b) in enumerate(zip(paid,paid[1:])):
            if (a==b)!=(letter<0):continue
            for i in range(1<<a):
                edges[offsets[j]+i]=offsets[j+1]+i+((1<<a) if letter==1 else 0)
        assert len(set(edges.values()))==len(edges)
        for x in set(edges)-set(edges.values()):
            y=edges[x]
            while y in edges:y=edges[y]
            edges[y]=x
        step=np.array([edges.get(k,k) for k in range(n)])
        assert sorted(step)==list(range(n)) and np.all(dims[step]<=dims+1)
        move.append(step)
    for x in range(1024):
        y=0
        for j,(a,b) in enumerate(zip(paid,paid[1:])):
            c=0 if a==b else 1+(x>>a&1)
            y=move[c][y]
            assert y==offsets[j+1]+(x%(1<<b))
        assert dims[y]==14
    # Fault can be at any depth and followed by arbitrary symbols.
    alive={0};bad=set()
    for t in range(14):
        bad=bad|alive|{l[i] for l in move for i in bad}
        letters=move[:1] if paid[t]==paid[t+1] else move[1:]
        alive={l[i] for i in alive for l in letters}
        assert alive.isdisjoint(bad) and len(alive)==labels[t+1]
    assert len(bad)==1320
    print('One 2344-point causal register, all 1024 words. All 1320 possible rejected endpoints disjoint.')
    return labels
def axes():
    Z=np.diag([1,-1]);X=np.array([[0,1],[1,0]]);Y=np.array([[0,-1j],[1j,0]])
    eye=np.eye(32);G=[]
    for k in range(10):
        a=np.array([[1]])
        for j in range(5):a=np.kron(a,Z if j<k//2 else [X,Y][k%2] if j==k//2 else np.eye(2))
        G.append(a)
    for j,a in enumerate(G):
        # All integer Gaussian entries, bounded by one in the actual products.
        assert np.array_equal(a@a,eye) and np.array_equal(a,a.conj().T) and np.trace(a)==0
        U=eye
        for k,b in enumerate(G):
            if j!=k:U=U@b
        for k,b in enumerate(G):
            assert np.array_equal(U@b@U.conj().T,(-1 if j==k else 1)*b)
    plus=sum(G)
    assert np.array_equal(plus@plus,10*eye)
    print('Ten signed Pauli axes, 100 conjugation controls, sum square 10I')
def bills():
    c=cube();q=gates();axes()
    E=[max(Counter(map(tuple,O[:,[i for i in I if i!=r]])).values())for r in I]
    assert E==[1,2,2,1,2,2,3,3,3,4]
    suffix=[max(Counter(map(tuple,O[:,I[k:]])).values()) for k in paid]
    assert sum(suffix)==27550
    Fp=json.loads(Path('certificates/fold.json').read_text())
    assert sum(Fp['stages'])==64086 and sum((15-i)*x for i,x in enumerate(Fp['stages']))==149731
    assert sum((15-i)*x for i,x in enumerate(q))==5759
    print('Single flagged omission fibres',E,'suffix lower',sum(suffix))
    save('service',dict(cube=c,erased=E,paid=paid,cubeStage=q,suffix=suffix))
if __name__=='__main__':bills()
