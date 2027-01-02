"""Compile and run the original interpreter, including arithmetic as F11 bit operations."""
from bridge import *
from pathlib import Path
import os, subprocess, hashlib, tempfile

BIN = os.environ.get("B","obelisk-lang")
OUTPUT = Path("native")
stats = {}
def run(path,ok=True):
    c = subprocess.run([BIN,"run",str(path)], capture_output=True)
    if ok and c.returncode:
        raise RuntimeError(c.stderr[:450])
    if not ok:
        assert c.returncode and b"judgments did not match" in c.stderr, c.stderr[:450]
    return json.loads(c.stdout)['payload']['result']

class Program:
    def __init__(self,n):
        self.n=n
        self.lines=['model Field { case ['+','.join('s'+str(i) for i in range(n))+'] }']
        self.depth={}
        self.serial=0
        self.z,self.o = [self.read([b]*n) for b in (0,1)]
    def put(self,expr,depth):
        self.serial+=1
        k=f'g{self.serial}'
        self.lines.append(f'read {k} = {expr}')
        self.depth[k]=depth
        return k
    def read(self,v):
        assert len(v)==self.n
        return self.put(str(v),0)
    def gate(self,op,x,y):
        return self.put(f'{op}({x},{y})',max(self.depth[x],self.depth[y])+1)
    def xor(self,x,y):
        if x==y:return self.z
        if self.z in (x,y):return y if x==self.z else x
        return self.gate('other',x,y)
    def mul(self,x,y):
        if self.z in (x,y):return self.z
        if self.o in (x,y) or x==y:return y if x==self.o else x
        return self.gate('change',x,y)
    def either(self,x,y):
        return self.xor(self.xor(x,y),self.mul(x,y))
    def tree(self,op,bits,unit):
        if not bits:return unit
        while len(bits)>1:
            bits=[op(bits[j],bits[j+1]) for j in range(0,len(bits)-1,2)]+([bits[-1]] if len(bits)%2 else [])
        return bits[0]
    def parity(self,x):
        return self.tree(self.xor,x,self.z)
    def const(self,v,w):
        return [self.o if v>>j&1 else self.z for j in range(w)]
    def inputs(self,values,w):
        return [self.read([x>>j&1 for x in values]) for j in range(w)]
    def add(self,x,y):
        assert len(x)==len(y)
        out,c=[],self.z
        for a,b in zip(x,y):
            u=self.xor(a,b)
            out.append(self.xor(u,c))
            c=self.xor(a,self.mul(u,self.xor(a,c)))
        return out,c
    def reduce_once(self,x,m):
        # 0 <= x < 2m, two's complement subtraction, carry iff x >= m
        d,c=self.add(x,self.const((1<<len(x))-m,len(x)))
        return [self.xor(a,self.mul(c,self.xor(a,b))) for a,b in zip(x,d)]
    def mod(self,x,m):
        w=m.bit_length()
        r=[self.z]*w
        for b in reversed(x):
            r=self.reduce_once([b]+r,m)[:w]
        return r
    def product(self,x,y):
        z=[self.z]*(len(x)+len(y))
        for i,b in enumerate(y):
            z,_=self.add(z,[self.z]*i+[self.mul(a,b) for a in x]+[self.z]*(len(y)-i))
        return z
    def eq(self,x,k):
        return self.tree(self.mul,[b if k>>i&1 else self.xor(b,self.o) for i,b in enumerate(x)],self.o)
    def leg(self,x,p):
        r=self.mod(x,p)
        self.assert0(self.eq(r,0))
        squares={i*i%p for i in range(1,p)}
        return self.parity([self.eq(r,j) for j in range(1,p) if j not in squares])
    def assert0(self,x):
        self.lines.append(f'prove force({self.z},0,{x},0)')
    def text(self):return '\n'.join(self.lines)+'\n'
    def save(self,name,mutate=True):
        path=OUTPUT/(name+'.obl')
        path.write_text(self.text())
        result=run(path)
        assert result['all_satisfied']
        controls = 0
        if mutate:
            with tempfile.TemporaryDirectory() as tmp:
                for idx in [next(i for i,line in enumerate(self.lines) if line.startswith(('prove ','refute ')))]:
                    lines=self.lines.copy()
                    a,b=lines[idx].split(' ',1)
                    lines[idx]=('refute' if a=='prove' else 'prove')+' '+b
                    other=Path(tmp)/'flip.obl'
                    other.write_text('\n'.join(lines)+'\n')
                    run(other,False)
                    controls+=1
        st=dict(cases=self.n, judgments=len(result['judgments']), depth=max(self.depth.values()),
                changes=self.text().count('change('), others=self.text().count('other('),
                bytes=path.stat().st_size, flipped_rejected=controls,
                sha256=hashlib.sha256(path.read_bytes()).hexdigest())
        stats[name]=st
        print(name,st,flush=True)
        return result

def demand():
    p=Program(64)
    raw=p.inputs(range(64),6)
    targets=raw+[p.parity([x for i,x in enumerate(raw) if a>>i&1]) for a in OLD[6:]]
    # The interpreter produces the least pair. Select the first demanded XOR separating it.
    kept=[p.z]
    trace=[]
    for step in count():
        rec='['+','.join(kept)+']'
        target='['+','.join(targets)+']'
        goal=f'covers({rec},{target})'
        with tempfile.TemporaryDirectory() as tmp:
            src=Path(tmp)/'next.obl'
            src.write_text(p.text()+'prove '+goal+'\n')
            c=subprocess.run([BIN,'run',str(src)],capture_output=True)
            obj=json.loads(c.stdout)['payload']['result']
            ev=obj['judgments'][-1]['evidence']
            if ev['status']=='determined':
                assert c.returncode==0
                p.lines.append('prove '+goal)
                break
            assert ev['status']=='collision' and c.returncode
            p.lines.append('refute '+goal)
            x,y=ev['collision']
            j=next(i for i,z in enumerate(targets) if obj['values'][z][x]!=obj['values'][z][y])
            trace.append(dict(pair=[x,y],K=ev['supplement_labels'],row=OLD[j]))
            kept.append(targets[j])
        assert step<6
    p.lines += [f'prove force({raw[0]},0,{raw[1]},"free")',
                f'prove force({raw[0]},2,{raw[1]},"infeasible")']
    p.save('Repair')
    stats['Repair']['trace']=trace
    return [x['row'] for x in trace]

def partners():
    bank=[[] for _ in range(64)]
    for q in count(9,8):
        if prime(q):
            z=bank[signs(q,P)]
            if len(z)<2:z.append(q)
            if all(len(x)==2 for x in bank):return bank

def unpack(vals, wires):
    return [pack(b) for b in zip(*(vals[x] for x in wires))]

def arithmetic():
    # Independent inputs are mask addresses and two searched primes. 64 parallel lanes.
    pairs=partners()
    masks=range(64)
    p=Program(64)
    a=p.inputs(masks,6)
    q,r=[p.inputs(v,15) for v in zip(*pairs)]
    M=8*prod(P)
    crt=p.const(1,M.bit_length()+1)
    for i,m in enumerate(P):
        non=next(x for x in range(2,m) if pow(x,m//2,m)==m-1)
        scale=M//m
        k=(non-1)*scale*pow(scale,-1,m)%M
        addend=[p.mul(x,a[i]) for x in p.const(k,len(crt))]
        crt=p.reduce_once(p.add(crt,addend)[0],M)
    Q=p.product(q,r)
    den=p.add(Q,p.const(1,len(Q)))[0] # h=2/(Q+1)
    for v in [q,r,crt]:
        p.assert0(p.xor(p.eq(v[:3],1),p.o))
    cq,cr,b=[],[],[]
    for i,m in enumerate(P):
        for v,block in [(q,cq),(r,cr),(Q,b),(crt,None)]:
            bit=p.leg(v,m)
            if block is not None:block.append(bit)
            p.assert0(p.xor(bit,p.z if v is Q else a[i]))
    outputs=[]
    for s in masks:
        sel=lambda v:[x for i,x in enumerate(v) if s>>i&1]
        # By reciprocity q,r = 1 mod 8, the q/r rows use these same characters.
        fail=p.tree(p.either,sel(b)+[p.parity(sel(cq)),p.parity(sel(cr))],p.z)
        p.assert0(p.xor(fail,p.parity(sel(a))))
        outputs.append(fail)
    vals=p.save('Fold')['values']
    assert unpack(vals,den)==[x*y+1 for x,y in pairs]
    crtvals=unpack(vals,crt)
    assert all(0<x<M and x%8==1 and all(x%m==(next(t for t in range(2,m) if pow(t,m//2,m)==m-1) if i>>j&1 else 1)
               for j,m in enumerate(P)) for i,x in enumerate(crtvals))
    stats['Fold'].update(modulus=M,largest_prime=max(max(t) for t in pairs),
                         input_pairs=pairs,CRT=crtvals,ratios=unpack(vals,Q))
    return [vals[z] for z in outputs],unpack(vals,cq)

def correction(rows,cols,table,cq):
    cases=list(product(range(64),range(-1,10)))
    p=Program(len(cases))
    actual=p.inputs([s for s,_ in cases],6)
    errors=[p.read([int(i==j) for _,j in cases]) for i in range(10)]
    observed=[]
    for i,a in enumerate(rows):
        if i<6:
            # single-prime obstruction is the OR over the support of the computed row
            clean=p.tree(p.either,[x for j,x in enumerate(actual) if cq[a]>>j&1],p.z)
        else:
            clean=p.read([table[s][a] for s,_ in cases])
        observed.append(p.xor(clean,errors[i]))
    syn=[p.parity([x for x,c in zip(observed,cols) if c>>i&1]) for i in range(4)]
    decoded=[p.xor(x,p.eq(syn,c)) for x,c in zip(observed,cols[:6])]
    for x,y in zip(actual,decoded):p.assert0(p.xor(x,y))
    rec=lambda a:'['+','.join(a)+']'
    p.lines.extend([f'prove covers({rec(observed)},{rec(actual)})',
                    f'refute covers({rec(observed[:9])},{rec(actual)})'])
    obj=p.save('Correct')
    stats['Correct']['nine']=obj['judgments'][-1]['evidence']

def controls():
    p=Program(4)
    x,y=p.inputs(range(4),2)
    both=p.parity([x,y])
    single=p.either(x,y)
    p.lines += [f'refute covers({single},{both})',f'refute covers({both},{single})',
                f'prove force({both},0,{single},"free")']
    p.save('Counter')
    # Mask 21 uses a single odd prime, tested without assuming the 1 mod 8 rule.
    p=Program(64)
    data=p.inputs([value(s) for s in range(64)],21)
    state=p.inputs(range(64),6)
    loc=p.leg(data,199)
    dy=p.xor(data[1],p.z)
    want=p.parity([state[i] for i in (0,2,4)])
    fixed=p.const(199,8)
    for m in P:p.assert0(p.leg(fixed,m))
    p.assert0(p.xor(dy,loc))
    p.assert0(p.xor(p.either(loc,dy),want))
    p.save('Dyadic')

if __name__=="__main__":
    OUTPUT.mkdir(exist_ok=True)
    installed=demand()
    rows,cols=hamming(installed)
    assert tuple(rows)==OLD
    table,cq=arithmetic()
    correction(rows,cols,table,cq)
    controls()
    (OUTPUT/'receipts.json').write_text(json.dumps(stats,indent=2)+'\n')
