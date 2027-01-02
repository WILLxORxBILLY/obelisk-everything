"""A uniform depth-two encoder, charging all binary operations in the emitted DAG."""
from history import H,Core,native,dump
import itertools
def emit(a,b,c):
    q,r=divmod(b-c,3)
    assert a>=b>=c>=1 and c>=2*q+int(r!=0)
    nodes=[]
    def op(tag,i,j):
        nodes.append((tag,i,j));return a+b+len(nodes)
    def xor(x,y):return op('other',x,y)
    def prod(x,y):return op('change',x,y)
    def neg(x):return xor(0,x)
    U=list(range(1,a+1));V=list(range(a+1,a+b+1))
    out=[xor(x,y) for x,y in zip(U,V)]+U[b:]
    j=0
    for i in range(q):
        x,y,_,w,t=U[j:j+5];z,h=V[j+2:j+4]
        g=prod(xor(y,z),neg(xor(x,h)))
        f=xor(g,x)
        out.extend([f,xor(prod(xor(f,w),neg(xor(t,z))),t)])
        j+=5
    if r:
        u=V[j]
        for v in V[j+1:j+r+1]:u=xor(u,prod(neg(u),v))
        out.append(u);j+=r+1
    out.extend(V[j:])
    assert len(out)==a+c
    return nodes,out
def check(a,b,c):
    nodes,out=emit(a,b,c)
    v=[0]*(1+a+b);depth=v.copy()
    N=(1<<a)+(1<<b)-1
    v[0]=(1<<N)-1
    for i in range(a):v[1+i]=sum(((x>>i)&1)<<x for x in range(1<<a))
    for i in range(b):v[1+a+i]=sum(((x>>i)&1)<<(x+(1<<a)-1) for x in range(1,1<<b))
    for op,x,y in nodes:
        v.append(v[x]&v[y] if op=='change' else v[x]^v[y])
        depth.append(max(depth[x],depth[y])+int(op=='change'))
    rows=[sum(((v[k]>>x)&1)<<j for j,k in enumerate(out)) for x in range(N)]
    paid=sum(op=='change' for op,x,y in nodes)
    assert max(depth)<=2 and paid==(2*(b-c)+2)//3 and len(set(rows))==N
    return dict(a=a,b=b,c=c,rows=N,gates=paid,xor=len(nodes)-paid,depth=max(depth))
def fixture():
    nodes,out=emit(5,5,2)
    # Compare both arms on matched words, the only possible ambiguity.
    S=H+'read r0 = '+str([1]*64)+'\n'
    for j in range(10):
        S+=f'read r{j+1} = '+str([int(i//32==j//5)*(i>>(j%5)&1) for i in range(64)])+'\n'
    for i,(op,u,v) in enumerate(nodes,11):S+=f'r{i} = {op}(r{u},r{v})\n'
    T=[int(i>32) for i in range(64)]
    S+='read side = '+str(T)+'\n'
    for drop in [-1,5,6]:
        xs=','.join('r'+str(u) for j,u in enumerate(out) if j!=drop)
        verb='prove' if drop==-1 else 'refute'
        S+=f'{verb} covers([{xs}],side)\n{verb} derive([{xs}],side)\n'
    S+='read left = '+str([int(i<32) for i in range(64)])+'\nprove force(left,1,side,0)\n'
    native('Block',S)
    def flags(i):
        x,y,z,w,t=[i>>j&1 for j in range(5)]
        g=(x|y) if i<32 else z&(1^w)
        return g,(((g^w)|t) if i<32 else (g&(1^z)))
    core=Core()
    repair=core('repair',records=list(range(32))*2,targets=T,probes=[[flags(i)[j] for i in range(64)] for j in [0,1]])['repair']
    core.close();assert repair['minimum']==2
    dump('repair.json',repair)
if __name__=='__main__':
    cases=[check(a,b,c) for b in range(1,13) for a in [b,b+1] for c in range(1,b+1) if c>=2*((b-c)//3)+int((b-c)%3!=0)]
    print(len(cases),sum(t['rows'] for t in cases))
    dump('depth.json',cases)
    fixture()
