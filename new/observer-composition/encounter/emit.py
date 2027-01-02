"""Native known paths and a single fused grade term tested on arbitrary proposals."""
from walk import *
from contextlib import chdir
sys.path.insert(0,str(Path('../attachment').resolve()))
with chdir('../attachment'):
    from native import Native

# One shared straight-line circuit. Input positions 0 and 1 are the actual offered pair.
class Term:
    def __init__(self):
        self.ops=[];self.memo={};self.one=0;self.zero=self.raw('other',0,0)
    def raw(self,k,x,y):
        if k=='other' and x>y:x,y=y,x
        row=k,x,y
        if row not in self.memo:
            self.memo[row]=8+len(self.ops)
            self.ops.append(row)
        return self.memo[row]
    def add(self,x,y):
        if x==y:return self.zero
        if x==self.zero:return y
        if y==self.zero:return x
        return self.raw('other',x,y)
    def turn(self,x,y):return self.raw('turn',x,y)
    def delta(self,x,y):return self.add(self.turn(x,y),y)
    def gate(self,x,y):
        # No constant-folding using the launch values.
        if self.zero in (x,y):return self.zero
        if x==0:return y
        if y==0 or x==y:return x
        return self.delta(x,self.delta(1,y))
    def sum(self,xs):return reduce(self.add,xs,self.zero)
    def plus(self,terms,width):
        # Carry-save columns, at most one Boolean product per reduction.
        cols=[[]for _ in range(width+1)]
        for term in terms:
            for k,v in enumerate(term[:width]):cols[k].append(v)
        bits=[]
        for i,q in enumerate(cols[:-1]):
            while len(q)>1:
                x=q.pop();y=q.pop();z=q.pop()if q else self.zero
                a=self.add(x,z);b=self.add(y,z)
                if i+1<width:cols[i+1].append(self.add(self.gate(a,b),z))
                q.append(self.add(a,y))
            bits.append(q[0]if q else self.zero)
        return bits
    def build(self,sel,mask,policy=S):
        M=[[self.zero]*8 for _ in R]
        for i,j in combinations(R,2):
            M[i][j]=M[j][i]=Native.carry(self,i,j,0)
        f=[[self.one]for _ in R]
        for d in range(1,5):
            f=[self.plus([[self.gate(M[i][j],bit) for bit in f[j]]for j in R if i!=j],min(3*d,9 if policy is S else 10))
               for i in (R if d<4 else range(2))]
        if policy is S:
            c=self.sum(self.gate(M[0][j],M[1][j])for j in R)
            fields=[c]+f[1]+[self.zero]+f[0]
        else:
            fields=[self.zero]+f[1]+f[0]
        # Two half-words. Sum mutually exclusive positive comparisons.
        words=sorted({code(x)&mask for x in policy})
        def eq(w,ix):
            return reduce(self.gate,[fields[k] if w>>k&1 else self.add(self.one,fields[k]) for k in ix])
        accept=self.sum(self.gate(eq(w,sel[:7]),eq(w,sel[7:]))for w in words)
        # A silent pair must be stationary even outside the Boolean-rail hypothesis.
        return self.turn(self.delta(accept,1),1)

    def materialize(self,c,s,edge,out):
        args=[*edge,*[k for k in R if k not in edge]]
        wires=[s[k]for k in args]
        c.note('permission')
        for op,x,y in self.ops:
            wires.append(c.turn(wires[x],wires[y]) if op=='turn' else c.add(wires[x],wires[y]))
        return wires[out]
    def check(self,out,paths=W,policy=legal):
        tests=[]
        for n,w in paths.items():
            g=opening(n)
            for a in [None,*w]:
                if a:g=step(g,*a)
                if n=='V' and a is None:continue
                for i,j in OFFERS:
                    v=[g[k]for k in (i,j,*[k for k in R if k not in (i,j)])]
                    tests.append((v,T(g[i],g[j]) if (i,j)in policy(gram(g)) else g[j]))
        def pack(vals):
            return tuple(sum(((x>>k)&1)<<i for i,x in enumerate(vals)) for k in R)
        wires=[pack([v[i]for v,y in tests])for i in R]
        for op,i,j in self.ops:
            a,b=wires[i],wires[j]
            if op=='turn':
                bit=reduce(xor,(x&choose(BASE[k],b)for k,x in enumerate(a)))
                a=tuple(x&bit for x in a)
            wires.append(tuple(x^y for x,y in zip(a,b)))
        assert wires[out]==pack([y for v,y in tests])
        print('bit-sliced grade evaluation',len(tests),'requests,',sum(B(v[0],v[1]) for v,y in tests),'positive candidates')
    def relay(self,d,y,z):return Native.relay(self,d,y,z)

def execute():
    atlas=json.loads(Path('evidence/atlas.json').read_text())
    ledger={}
    def run(n,name,w,pair=None):
        g=opening(n);c=Native(g);c.note('plant')
        v=c.orig
        for i,j in w:v=put(v,j,c.turn(v[i],v[j]))
        d=apply(g,w)
        if pair is not None:
            i,j=pair
            y=term.materialize(c,v,pair,out)
            expected=step(d,i,j)[j] if pair in legal(gram(d))else d[j]
            assert c.v[y]==expected
            v=(y,);d=(expected,)
        c.readout(v,d)
        label=n+name
        m=ledger[label]=c.execute(label,v)
        print(label,m['dataValues'],m['peak'],m['gradeAlphabet'],m['negative'])
    sel,mask=smallest()
    term=Term();out=term.build(sel,mask)
    print('retained bit positions',sel,'operations',sorted(Counter(k for k,i,j in term.ops).items()))
    term.check(out)
    for n,w in W.items():
        for tag,z in [('Return',w[:-1]),('Use',w),('Undo',w+w[::-1]),('Bypass',parse(atlas['bypass'][n]))]:
            run(n,tag,z)
        run(n,'FusedUse',w[:-1],w[-1])
        run(n,'FusedEarly',(),w[-1])
    run('U','RejectClash',parse('01'),(2,0))
    run('U','BadChord',parse(atlas['bad'][0]))
    run('U','LegalDetour',parse(atlas['bad'][1]))
    for n in BANKS:
        run(n,'Bare',parse('01 10')*3)
        run(n,'Tap',parse('01 13 10 01 13 10 01 10 03'))
        run(n,'Blind',parse('01 12 37 10 01 07 10 01 25 10 12'if n=='E'else '01 12 10 01 06 10 01 17 10 12'))
    save('native',ledger)
    print(len(ledger),'positive programs',sum(v['negative']for v in ledger.values()),'reversed judgments')
if __name__=='__main__':execute()
