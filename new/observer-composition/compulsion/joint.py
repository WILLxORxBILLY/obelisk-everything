"""Optimal joint coset controller. Signs here are mathematical register operations."""
from roots import *
V=range(256)
# Rows give image label, product sign and reflection sign.
I=np.array([np.arange(120),np.zeros(120),np.zeros(120)],dtype=np.int16)
chars=np.array([[B(r,y) for y in labels]for r in V],dtype=np.int16)
def mul(a,b):
    c=a[:,b[0]];c[1:]^=b[1:]
    return c
def command(x,inv=False):
    row=REF[index[x]]
    return np.array([abs(row)-1,[B(x,y)*(eta(y,x)^inv)for y in labels],row<0],dtype=np.int16)
def eq(a,b):return np.array_equal(a,b)
def section():
    # Set J_ai = c_i c_(i+1) in the even part of the nine-generator word group.
    path=basis([-1,0,1,2,3,4,5,6])
    print('A8 path',path)
    slots=[index[x] for x in path]
    pair={(i,j):index[choose((1<<j)-(1<<i),path)] for i,j in combinations(range(9),2)}
    stars=[[val for p,val in pair.items() if i in p] for i in range(9)]
    h=[]
    for i,a in enumerate(path):
        M=command(a)
        expected=[1 if i==j else eta(path[min(i,j)],path[max(i,j)]) if abs(i-j)==1 else 0 for j in range(8)]
        correction=M[1,slots]^expected
        c,=[r for r in V if eq(chars[r,slots],correction)]
        M[1]^=chars[c]
        perm=list(range(9));perm[i],perm[i+1]=i+1,i
        for j,W in enumerate(stars):assert set(M[0,W])==set(stars[perm[j]])
        h.append(M)
    for i,a in enumerate(h):
        assert eq(mul(a,a),I)
        for j,b in enumerate(h[:i]):
            assert eq(mul(a,mul(b,a)),mul(b,mul(a,b))) if i-j==1 else eq(mul(a,b),mul(b,a))
    return h,np.array(stars)
def signatures(A,stars):
    return [tuple(x) for x in np.sort(A[0,stars],axis=1).tolist()]
def make():
    H,stars=section()
    actors=sorted(set(sum(BANKS.values(),())))
    reps=[I];shapes=[signatures(I,stars)]
    seen={tuple(sorted(shapes[0])):0}
    LUT={bytes(row):r for r,row in enumerate(chars)}
    table={a:[] for a in actors}
    cmd={a:command(a,True) for a in actors}
    for i,m in enumerate(reps):
        for a in actors:
            A=mul(cmd[a],m);s=signatures(A,stars);key=tuple(sorted(s))
            if key not in seen:
                seen[key]=len(reps);reps.append(A);shapes.append(s)
            j=seen[key]
            C=reps[j];order=shapes[j][:]
            for k,u in enumerate(s):
                b=order.index(u)
                while b>k:
                    C=mul(C,H[b-1])
                    order[b],order[b-1]=order[b-1],order[b]
                    b-=1
            assert eq(A[0],C[0])
            diff=A[1]^C[1];z=A[2]^C[2]
            assert np.all(z==z[0])
            d=LUT[bytes(diff[np.argsort(A[0])])]
            assert eq(diff,chars[d,A[0]])
            table[a].append([j,d,int(z[0])])
    assert len(reps)==960
    print(len(reps),'charts,',len(actors)*len(reps),'verified transitions')
    return table
def run():
    table=make()
    N=960*512
    steps={}
    for a,cols in table.items():
        r=np.array([T(a,v) for v in V],dtype=np.int32)
        s=np.array(cols,dtype=np.int32)
        targets=512*s[:,0,None]+2*(s[:,1,None]^r)+s[:,2,None]
        t=steps[a]=np.stack((targets,targets^1),axis=-1).reshape(-1)
        assert eq(t[t],np.arange(N)^(2*a))
    for n,g in BANKS.items():
        reachable=np.zeros(N,dtype=bool)
        q=np.array([0]);reachable[q]=True;depth=0
        while len(q):
            frontier=np.zeros(N,dtype=bool)
            for a in g:frontier[steps[a][q]]=True
            q=np.flatnonzero(frontier & ~reachable);reachable[q]=True
            if len(q):depth+=1
        assert reachable.all()
        for k,w in enumerate([CTRL,LOOP]):
            v=np.arange(N)
            for i in w:v=steps[g[i]][v]
            assert eq(v,np.arange(N)^k)
            for i in reversed(w):
                t=steps[g[i]];v=t[t[t[v]]]
            assert eq(v,np.arange(N))
        print(n,'reached',int(reachable.sum()),'from 0, forward eccentricity',depth,'loop flips just the central bit on every state, inverse restores')
    save('controller.json',table)
if __name__=='__main__':run()
