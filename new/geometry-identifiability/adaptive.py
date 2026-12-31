"""Exact worst-case adaptive search, with actual relabelings as memo keys."""
from probes import observations,pairs,np
from pathlib import Path
import json

def canonical(path):
    import pynauty as nt
    # Relabel the eight tokens by an actual permutation, retaining colored answers.
    d={};color=[set() for _ in range(7)]
    color[0]=set(range(8))
    for i,(e,v) in enumerate(path,8):
        d[i]=list(pairs[e]);color[v].add(i)
    order=nt.canon_label(nt.Graph(8+len(path),adjacency_dict=d,
                                  vertex_coloring=[c for c in color if c]))
    perm=[v for v in order if v<8]
    assert sorted(perm)==list(range(8))
    def code(e,v):
        a,b=sorted(perm.index(z) for z in pairs[e])
        return 64*v+8*a+b
    return tuple(sorted(code(e,v) for e,v in path)),perm

def bit(row):return int.from_bytes(np.packbits(row,bitorder='little').tobytes(),'little')

def strategy(kind,D,labels,depth):
    contact=kind=='contact'
    bank=(D==1).astype('uint8') if contact else D
    vals=range(2) if contact else range(1,7)
    Q=[[(r,bit(d==r)) for r in vals] for d in bank.T]
    classes=[bit(labels==k) for k in range(3)]
    root=(1<<len(D))-1
    def terminal(s):return any(s&k==s for k in classes)
    memo={}
    def choose(s,n,path):
        # Caller supplies a mixed fibre. Memo answers expressed in canonical labels.
        if n<1:return None
        h,p=canonical(path)
        key=n,h
        if key in memo:
            z=memo[key]
            if z is None:return None
            return pairs.index(tuple(sorted(p[i] for i in z)))
        opts=[]
        for i in range(1 if not path else 28):
            B=[]
            for j,t in Q[i]:
                u=t&s
                if u==s:break
                if u and not terminal(u):
                    if n==1:break
                    B.append((u.bit_count(),j,u))
            else:
                if not B:
                    memo[key]=tuple(p.index(x) for x in pairs[i])
                    return i
                opts.append((max(B)[0],i,B))
        for _,i,B in sorted(opts):
            if all(choose(b,n-1,path+[(i,j)]) is not None for _,j,b in sorted(B,reverse=True)):
                memo[key]=tuple(p.index(x) for x in pairs[i])
                return i
        memo[key]=None
        return None
    def tree(s,n,path):
        if terminal(s):return next(i for i,k in enumerate(classes) if s&k)
        i=choose(s,n,path)
        assert i is not None
        return [i,{str(v):tree(t&s,n-1,path+[(i,v)]) for v,t in Q[i] if s&t}]
    assert choose(root,depth-1,[]) is None
    out=tree(root,depth,[])
    print(kind,'adaptive minimum',depth,'smaller depth excluded',len(memo),'memo entries')
    return out
def validate(tree,D,labels,contact):
    lengths=[]
    for trial,expected in zip(D,labels):
        p=tree;d=0
        while isinstance(p,list):
            v=int(trial[p[0]])
            p=p[1][str(int(v==1) if contact else v)]
            d+=1
        assert p==expected
        lengths.append(d)
    print('verified all',len(lengths),'trials, depths',min(lengths),max(lengths))
    return max(lengths)
if __name__=='__main__':
    assert __debug__
    ds=observations()
    D=np.concatenate(ds);labels=np.repeat(np.arange(3),list(map(len,ds)))
    for kind,price in [('distance',9),('contact',15)]:
        tree=strategy(kind,D,labels,price)
        assert validate(tree,D,labels,kind=='contact')==price
        Path('evidence/'+kind+'.json').write_text(json.dumps(tree,separators=(',',':'))+'\n')
