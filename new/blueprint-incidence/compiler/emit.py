"""Compile an ordered mask list (or a SIMD batch) into ordinary .obl."""
from path import *
from discover import circuit
def ideals():
    for k in (1,2,3):
        s={m for m,t,_ in pairs if t==k}
        yield sorted(m for m in s if not any(m!=n and m&n==m for n in s))
class Net:
    def __init__(self,n):
        self.src=circuit('E')[0]
        self.zero=self.pin([0]*n);self.one=self.pin([1]*n)
        self.count=Counter()
    def wire(self,rhs):
        w='a'+str(len(self.src));self.src.append(f'read {w} = {rhs}');return w
    def pin(self,col):return self.wire(arr(col))
    @lru_cache(None)
    def gate(self,fun,x,y):
        self.count[fun]+=1
        return self.wire(f'{fun}({x},{y})')
    def ax(self,a,b):
        if a==b:return a
        if self.zero in (a,b):return self.zero
        if self.one in (a,b):return b if a==self.one else a
        return self.gate('change',*sorted((a,b)))
    def xor(self,a,b):
        if a==b:return self.zero
        if self.zero in (a,b):return b if a==self.zero else a
        return self.gate('other',*sorted((a,b)))
    def neg(self,a):return self.xor(self.one,a)
    def union(self,a,b):return self.neg(self.ax(self.neg(a),self.neg(b)))
    def mux(self,test,a,b):
        return self.xor(b,self.ax(test,self.xor(a,b)))
    def pick(self,test,a,b):
        return [self.mux(test,x,y) for x,y in zip(a,b,strict=True)]
    def addsub(self,a,b,sub=False):
        carry=self.one if sub else self.zero
        result=[]
        for x,y in zip(a,b,strict=True):
            if sub:y=self.neg(y)
            t=self.xor(x,y)
            result.append(self.xor(t,carry))
            carry=self.xor(self.ax(x,y),self.ax(t,carry))
        return result,carry
    def sh(self,a,k):return ([self.zero]*k+a)[:len(a)]
    def triple(self,a):return self.addsub(a,self.sh(a,1))[0]
    def costs(self,free,switch):
        m=len(switch)
        X=Y=[self.one]+[self.zero]*(2*m)
        R=F=[self.one]+[self.zero]*(3*m)
        for i,b in enumerate(switch):
            X=self.pick(b,self.sh(X,1),self.sh(X,2))
            Y=self.pick(b,self.triple(Y),self.sh(Y,2))
            R=self.sh(self.triple(R),1)
            F=self.pick(b,self.sh(F,3),self.sh(self.triple(F),1))
            # Unsigned arithmetic, intermediate 2Y-X is evaluated modulo the word.
            n=self.addsub(self.sh(Y,1),X,True)[0]
            half=F[1:]+[self.zero]
            ge=self.addsub(R,half,True)[1]
            c=self.pick(ge,R,half)
            X=self.pick(free[i+1],X,n);Y=self.pick(free[i+1],Y,n)
            R=self.pick(free[i+1],R,c);F=self.pick(free[i+1],F,c)
        return X,R
    def build(self,inputs):
        P=list(ideals())
        trans=[]
        for column in zip(*inputs,strict=True):
            absent=[self.neg(self.pin(bits)) for bits in zip(*(bits(x,17) for x in column))]
            def term(mask):
                return reduce(self.ax,[a for j,a in enumerate(absent) if not mask>>j&1],self.one)
            trans.append([reduce(self.union,map(term,row)) for row in P])
        L=[self.zero]
        for u,v,w in trans:L.append(self.union(u,self.ax(w,L[-1])))
        free=[self.zero]*len(L)
        for i in reversed(range(len(trans))):
            u,v,w=trans[i]
            free[i]=self.ax(L[i],self.union(v,self.ax(w,free[i+1])))
        sw=[self.union(self.ax(u,free[i+1]),self.ax(v,free[i])) for i,(u,v,w) in enumerate(trans)]
        rows=[]
        for i in range(len(trans)):
            current=sw[i]
            for j in range(i+1,len(trans)):
                current=self.ax(current,free[j])
                rows.append(self.ax(current,sw[j]))
        n,c=self.costs(free,sw)
        return [w for t in trans for w in t]+free+sw+rows+n+c
def oracle(ms):
    ds=[relations()[x] for x in ms]
    blocks=partition(ds);n,c=prices(blocks)
    m=len(ms);free,sw=trim(ds)
    return [int(x) for x in [b for d in ds for b in bits(d,4)[1:]]+free+sw+[
        any(i in t and j in t for t in blocks) for i,j in combinations(range(m),2)
    ]+bits(n,2*m+1)+bits(c,3*m+1)]
def emit(inputs,check=False):
    net=Net(len(inputs))
    wires=net.build(inputs)
    for j,w in enumerate(wires):net.src.append(f'read output{j} = {w}')
    if check:
        # Every discrepancy changes the final alarm, including a constant wrong bit.
        alarm=net.zero
        for w,col in zip(wires,zip(*map(oracle,inputs)),strict=True):
            alarm=net.union(alarm,net.xor(w,net.pin(col)))
        net.src.append(f'prove force({net.zero},0,{alarm},0)')
    return '\n'.join(net.src)+'\n',net.count,len(wires)
if __name__=='__main__':
    import sys
    s=sys.argv[1];m=s.find('0')
    if m<0 or len(s)!=1+18*m or set(s)-set('01'):raise ValueError('invalid mask string')
    print(emit([[int(s[i:i+17][::-1],2) for i in range(m+1,len(s),17)]])[0],end='')

