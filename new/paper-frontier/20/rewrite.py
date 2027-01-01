from complete import *
def search(seed,A):
    rng=random.Random(seed);A=A[:];cols=orbit(A);v=rank(cols);history=[]
    for step in range(18000):
        i=rng.randrange(len(A)-2);x,y,z=A[i:i+3];b=G[x]>>y&1
        if x==y:continue
        if b and x!=z:continue
        after=[y,x,y] if b else [y,x]
        B=A[:i]+after+A[i+len(after):]
        tmp=cols[:]
        for t in range(i+1,i+len(after)):tmp[t]=signature(B[t:]+B[:t])
        w=rank(tmp)
        if w>=v:
            A=B;cols=tmp;v=w;history.append(i)
            if v==55:break
    assert cols==orbit(A)
    assert signature(A)==signature(c["W"] if len(A)==157 else W)
    return dict(rank=v,length=len(A),word=A,edits=history)
if __name__=='__main__':
    for A in (W,c['W']):
        q=search(20,A)
        print(q['rank'],len(q['edits']),q['word'],flush=True)

