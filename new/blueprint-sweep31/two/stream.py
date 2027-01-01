"""Restartable support and parity interface. Unweighted fresh two-site draws only."""
class Stream:
    def __init__(self,n):
        self.n=n
        self.clauses=[{i:1} for i in range(n)]
        self.B=[1<<i for i in range(n)]
    def snapshot(self):
        return self.n,self.encode(),None if self.B is None else tuple(self.B)
    @staticmethod
    def load(state):
        n,record,B=state
        s=Stream(n);s.clauses=s.decode(record);s.B=None if B is None else list(B)
        assert s.snapshot()==state
        return s
    def encode(self):
        if self.clauses is None:return None
        tags=[0]*self.n
        for c in self.clauses:
            a,b=min(c),max(c)
            for i,f in c.items():
                tags[i]=1+2*(2*int(a==i)+int(i==b))+f
        return tuple(tags)
    def decode(self,r):
        if r is None:return None
        stack=[];cs=[]
        for i,tag in enumerate(r):
            if not tag:continue
            token,z=divmod(tag-1,2)
            if token&2:
                cs.append({});stack.append(cs[-1])
            stack[-1][i]=z
            if token&1:stack.pop()
        assert not stack
        return cs
    def supports(self,x):
        return self.clauses is not None and all(any(f!=((x>>i)&1) for i,f in c.items()) for c in self.clauses)
    def odd(self,x):
        from fresh import determinant
        return self.B is not None and determinant([r^(((x>>i)&1)<<i) for i,r in enumerate(self.B)])
    def step(self,e):
        k,i,*rest=e
        assert k in ('D','T','F') and 0<=i<self.n-(k=='D')
        assert (rest in ([0],[1]) if k=='T' else not rest)
        if self.clauses is not None:
            c=next((c for c in self.clauses if i in c),None)
            if k in ('D','F') and c:c[i]^=1
            if k=='D':
                f=next((f for f in self.clauses if i+1 in f),None)
                self.clauses=[z for z in self.clauses if i not in z and i+1 not in z]
                if c and f and c is not f:self.clauses.append(c|f)
            if k=='T':
                b=rest[0]
                if c:
                    self.clauses.remove(c)
                    if c.pop(i)==b:
                        if c:self.clauses.append(c)
                        else:self.clauses=None
                if self.clauses is not None:self.clauses.append({i:1-b})
        if self.B is None:return
        if k in ('D','F'):
            self.B[i]^=1<<i
            if k=='D':
                self.B[i]^=3<<i;self.B[i+1]^=3<<i
        else:
            b=rest[0]
            # Cut old variable to a constant. Insert an independent terminal equality.
            B=[v^(((v>>i)&1)<<i)^(((v>>i)&1)<<len(self.B)) for v in self.B]
            B.append(B[i]^(b<<len(self.B)));B[i]=(1-b)<<i
            while True:
                n=self.n
                j=next((h for h in range(n,len(B)) if B[h]>>n),None)
                if j is None:break
                if (B[j]>>j)&1:
                    S=[v^(((v>>j)&1)*B[j]) for h,v in enumerate(B) if h!=j]
                    B=[(v&((1<<j)-1))|((v>>(j+1))<<j) for v in S]
                else:
                    p=next(h for h in range(n,len(B)) if B[j]>>h&1)
                    # inverse of [[0,1],[1,b]] is [[b,1],[1,0]]
                    R=B[p]^(((B[p]>>p)&1)*B[j])
                    B=[v^(((v>>j)&1)*R)^(((v>>p)&1)*B[j]) for h,v in enumerate(B) if h!=p and h!=j]
                    for q in sorted((p,j),reverse=True):
                        B=[(v&((1<<q)-1))|((v>>(q+1))<<q) for v in B]
            if len(B)>self.n:
                from fresh import determinant
                if not determinant(B[self.n:]):B=None
            self.B=B
