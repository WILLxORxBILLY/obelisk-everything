# shortest single journeys for all 15 products on the chain a-b-c-d; then the language and Lean check them
import itertools
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit7/copy/one.py').read().split("if __name__")[0])
n=4; B=frame(4,[(0,1),(1,2),(2,3)]); T=np.array([[x^(a if B[a][x] else 0) for x in range(16)] for a in range(16)],dtype=np.uint64); BB=np.array(B,dtype=np.uint64); ys=range(1,16)
nib=lambda s,y:((s>>np.uint64(4*(y-1)))&np.uint64(15)).astype(np.int64)
def let(s,L):
    t=np.zeros_like(s)
    for y in ys: t|=T[y if L==4 else 1<<L][nib(s,y)]<<np.uint64(4*(y-1))
    return t
def ask(s):
    q=np.zeros(len(s),dtype=np.uint64)
    for y in ys: q|=BB[y][nib(s,y)]<<np.uint64(y-1)
    return q
prods=[c for k in range(1,5) for c in itertools.combinations(range(4),k)]
goal={sum(int(all(B[1<<i][y] for i in c))<<(y-1) for y in ys):c for c in prods}
layers=[np.array([sum(y<<(4*(y-1)) for y in ys)],dtype=np.uint64)]; found={}; seen=layers[0]
while len(found)<15 and len(layers)<15:
    q=ask(layers[-1])
    for g,c in goal.items():
        if c not in found:
            w=np.flatnonzero(q==np.uint64(g))
            if len(w):
                s=layers[-1][w[:1]]; word=[]
                for d in range(len(layers)-2,-1,-1):
                    for L in range(5):
                        p=let(s,L)
                        if np.isin(p,layers[d],assume_unique=False)[0]: word.append(L); s=p; break
                found[c]=word[::-1]
    if len(found)==15: break
    st=np.setdiff1d(np.unique(np.concatenate([let(layers[-1],L) for L in range(5)])),seen,assume_unique=True); seen=np.union1d(seen,st); layers.append(st)
    if len(seen)>9_000_000: break
P='abcdy'; print(len(found),'of 15 found; acts so far',len(layers)-1)
for c,w in found.items(): print('*'.join(P[i] for i in c),':',','.join(P[i] for i in w),'| acts',len(w),'| by y',w.count(4))
import json; json.dump([[list(c),w] for c,w in found.items()],open('/tmp/claude-0/s/717049487620/scratchpad/audit7/copy/words.json','w'))
