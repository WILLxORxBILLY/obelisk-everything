"""Linear lower bound by explicit reachable rectangles, never a profile grid."""


def rectangle(n,p,m):
    # This check generates only four reachable witnesses per requested output.
    assert 1<=p<=n and 4<=n and 0<=m<=2*n and m%2==0
    def state(w,issue=True):
        c=[0]*n
        used=(len(w)>m or (issue and len(w)==m))
        for t,i in enumerate(w):
            assert c[i]<2 and (int(i<p)^(t&1)^(c[i]&1))==1
            c[i]+=1
        mask=int(used)<<(2*n)
        for i,a in enumerate(c):mask|=int(a==1)<<(2*i) | int(a==2)<<(2*i+1)
        def dead(c):
            return all(a==2 for a in c[:p]) and 1 not in c[p:] and 0 in c[p:]
        assert not dead(c)
        # Independently query the guard and full destination trap at this source.
        if len(w)==m and not used:return mask,1<<n
        ans=0
        for i in range(n):
            if c[i]<2 and int(i<p)^(len(w)&1)^(c[i]&1):
                c[i]+=1
                ans|=int(not dead(c))<<i
                c[i]-=1
        return mask,ans
    def four(s,t,u,v,issue=True):
        a,b,c,d=(state(x,issue) for x in (s,t,u,v))
        assert a[0]^b[0]^c[0]^d[0]==0
        return a[1]^b[1]^c[1]^d[1]
    if p>=3:
        for i in range(n):
            other=[z for z in range(p) if z!=i]
            if i<p:
                j=other[0];a=[];b=[i,i]
            else:
                k,j=other[:2];a=[k,k];b=[k,i,i,k]
            assert four(a,a+[j],b,b+[j])==1<<i
    if p==2:
        for i in range(2,n):
            assert four([0,0],[0,0,1],[0,i,i,0],[0,i,i,0,1])==1<<i
        for j in range(2):
            k=1-j;i=2
            left=[k]+[v for v in range(3,n) for _ in range(2)]
            a=left+[k];b=left+[i,i,k]
            assert four(a,a+[j],b,b+[j])==((1<<i)|(1<<j))
    if p==1:
        assert n>=5
        for i in range(1,n):
            j,h,k=[x for x in range(1,n) if x!=i][:3]
            a=[0,h,h,k,k] if m in (2,4) else [0]
            assert four(a,a+[j],a+[i,i],a+[i,i,j])==1<<i
    if m==0 or p<4:return
    if m==2:
        a=state([],False)
        b=state([0,0],False)
        c=state([1,1],True)
        d=state([1,1,0,0],True)
        assert a[0]^b[0]^c[0]^d[0]==0 and (a[1]^b[1]^c[1]^d[1])>>n==1
    else:
        r=(m-4)//2
        terms=([2]+list(range(4,n))+[3])[:r]
        a=[] if not terms else [2]+[j for i in terms if i>=p for j in (i,i)]+[2]+[j for i in terms[1:] if i<p for j in (i,i)]
        assert len(a)==m-4
        assert four(a,a+[0,0],a+[1,1],a+[0,0,1,1],False)>>n==1

def rank(columns):
    basis={}
    for x in columns:
        while x:
            k=x.bit_length()-1
            if k in basis:x^=basis[k]
            else:basis[k]=x;break
    return len(basis)
def lower(answers):
    affine=[(1<<len(answers))-1]
    for a in 'ABCD':
        affine.extend(sum((w.count(a)==q)<<i for i,(w,y) in enumerate(answers)) for q in [1,2])
    affine.append(sum(('E' in w)<<i for i,(w,y) in enumerate(answers)))
    outputs=[sum(y[j]<<i for i,(w,y) in enumerate(answers)) for j in range(5)]
    assert (rank(affine),rank(affine+outputs))==(10,15)
    tested=0
    for n in range(4,13):
        for p in range(1,n+1):
            for m in range(0,2*n+1,2):
                if p==1 and n==4:continue
                rectangle(n,p,m);tested+=1
    print('Affine-rank lower bound 15 - 10 = 5 changes. Tested',tested,'parameter triples for the rectangle proof.')

