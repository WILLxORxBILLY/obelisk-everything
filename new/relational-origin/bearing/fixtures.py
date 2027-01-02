"""The original E/U .obl model. Keep profile evaluation and signed expectation separate."""
from charge import *
from gate import ports,names,J,run,emit,vec,spell,coords
class Program:
    def put(self,s):
        if s not in self.memo:self.memo[s]=emit(self.z,s)
        return self.memo[s]
    def op(self,f,a,b):return self.put(f'{f}({a},{b})')
    def cat(self,a,b):return self.op('enact',a,b)
    def cmp(self,a,b):return self.op('compare',a,b)
    def xor(self,a,b):return self.op('other',a,b)
    def bit(self,a):return self.cat(a,'"sign"')
    def call(self,u,v,reverse=False,prod=False):
        a,b,x=u;c,g,y=v
        assert dot(x,y)
        self.hits.append(self.cmp(a,c))
        if prod:q=self.op('produce',a,c),self.cat(b,g),mul(x,y)
        else:q=self.op('turn',a,c),self.cat(g,self.cat(self.cat(b,b),b)if reverse else b),mul(y,x,reverse)
        self.checked.append(q)
        return q
    def __init__(self,t):
        d=D[t];r=names(8);self.t=t;self.z=ports(J,r,ROSTER[t]);self.memo={}
        self.err=[];self.hits=[];self.checked=[]
        v=[(p,self.put(f'word("{spell(g)}")'),(g,s))for p,g,s in zip(r,ROSTER[t],SIG)]
        for s in d['seq']:
            i,j=map(int,s);v[j]=self.call(v[i],v[j])
        A=[v[i]for i in d['order']]
        A.append(reduce(lambda a,b:self.call(a,b,prod=True),A))
        self.x,self.y=v[d['x']],v[d['y']]
        _,actual,R,*_=prepare(t)
        self.A=[A[i]for i in R]
        assert [u[2]for u in self.A]==actual
        self.one=self.cmp(self.A[0][0],self.A[1][0])
    def same(self,u,v,negative=False):
        assert u[2]==(inv(v[2]) if negative else v[2])
        for a in names(8):self.err.append(self.xor(self.cmp(u[0],a),self.cmp(v[0],a)))
        q=self.xor(self.bit(u[1]),self.bit(v[1]))
        self.err.append(self.xor(self.one,q)if negative else q)
    def path(self,u,w,reverse=False):
        for i in w:u=self.call(self.A[i],u,reverse)
        return u
    def finish(self,name):
        z=self.z;z+=['read hot = '+vec(self.hits),'read err = '+vec(self.err),
             'prove force(other(hot,hot),0,hot,1)','prove force(other(err,err),0,err,0)']
        out=run(z,name+self.t)
        assert all(out['hot'])and not any(out['err'])
        for a,w,(g,s)in self.checked:
            assert out[a]['answers']==[B[g][p]for p in ROSTER[self.t]]
            assert (out[w]['x'],out[w]['z'])==coords(g)and out[w]['sign']==s&1
        print(name+self.t,len(self.hits),'hot occurrences audited,',len(self.err),'zero defects,',len(z),'source lines')
        return out
def make(t):
    p=Program(t);A=p.A;x=p.x;y=p.y;z=p.z
    pos=lambda s:row([a[2] for a in A],s[2])
    def tree(u):
        states={pos(u):u};todo=[u]
        for v in todo:
            for i in bits(pos(v)):
                h=pos(v)^pos(A[i])
                if h not in states:
                    w=p.call(A[i],v);assert pos(w)==h
                    states[h]=w;todo.append(w)
        return todo
    if t=='E':y=p.call(A[0],y)
    tagged=p.call(x,y)
    p.same(y,p.call(x,tagged,True));p.same(y,p.call(x,tagged),True)
    U,V=tree(x),tree(tagged)
    assert (len(U),len(V))==(21,35)
    z+=['case orbit = '+vec(u[0]for u in U+V),'read original = '+vec([1]*21+[0]*35)]
    for i,a in enumerate(A):z.append(f'read h{i} = compare({a[0]},orbit)')
    z+=['read right = other(h3,h5)','read left = other(h1,right)',
        'read quadratic = other(change(h0,left),other(change(h2,right),change(h4,h5)))',
        'read answer = other(quadratic,other(other(h0,h1),other(h4,h5)))',
        'prove force(answer,0,original,0)','prove force(answer,1,original,1)',
        'refute covers([h0,h1,h2,h3,h4],original)',
        'prove covers([h0,h1,h2,h3,h4,h5],original)',
        'prove reuse(orbit,answer,'+vec('turn('+a[0]+')' for a in A)+')']
    # Unmarked diagonal pairs, all 14 in the actual source coordinates.
    Z=tree(p.y);xs=[v for v in U if pos(v) in Drows(A)]
    ys=[next(w for w in Z if pos(v)==pos(w))for v in xs];assert len(ys)==7
    z+=['case bare = '+vec(u[0]for u in xs+ys),'read label = '+vec([0]*7+[1]*7)]
    for i,a in enumerate(A):z.append(f'read b{i} = compare({a[0]},bare)')
    z+=['refute covers([b0,b1,b2,b3,b4,b5,b6],label)']
    # Charged reference. The closed signed product selects chirality,
    # and identifies the second recipient even at indistinguishable twins.
    m=p.call(x,A[0]);w=p.call(A[2],m)
    for menu,expected in [(A[1:],A[0]),(A[1:]+[x],m),([A[1],m]+A[3:]+[x],A[2])]:
        word=reduce(p.cat,[a[1]for a in menu])
        diff=p.xor(p.bit(word),p.bit(expected[1]))
        p.err.append(p.xor(p.one,diff) if expected==A[2] else diff)
    z+=['read first = other(other(b1,b2),compare('+m[0]+',bare))',
        'read second = other(b1,compare('+w[0]+',bare))']
    for k in ['first','second']:
        for j in [0,1]:z.append(f'prove force({k},{j},label,{j})')
    p.same(p.call(A[2],w,True),m)
    p.same(p.call(x,m,True),A[0])
    out=p.finish('Charge');assert out['answer']==out['original']
def Drows(A):
    return {reduce(xor,(row([u[2]for u in A],a[2])for a in rot(A,i)[:3]))for i in P}
if __name__=='__main__':
    for k in D:make(k)
