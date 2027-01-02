"""Chart-dependent comparison repair with direct labels and common translation labels."""
from acquisition import rank, parity, charges, linear
from joint import forms, require, WORK, reduce
from dialects import test
from tempfile import TemporaryDirectory
from pathlib import Path

def decoder(g):
    # The rows of g are the responses to individual translation coefficients.
    basis={}
    size=len(g)
    for j in range(size):
        mask=sum((row>>j&1)<<i for i,row in enumerate(g))
        rem,code=reduce(basis,mask,1<<j)
        require(rem,'missing response coordinate')
        basis[rem.bit_length()]=rem,code
    lines=[f'model Calibration {{ case {size+1} }}',f'read zero = {[0]*(size+1)}']
    for j in range(size):
        lines.append(f'read r{j} = {[0]+[row>>j&1 for row in g]}')
    for i in range(size):
        rem,code=reduce(basis,1<<i)
        require(not rem,'inverse')
        answer='zero'
        for j in range(size):
            if code>>j&1:
                answer=f'other({answer},r{j})'
        lines.append(f'read a{i} = {answer}')
        lines.append(f'read t{i} = {[0]+[int(i==k) for k in range(size)]}')
        lines.append(f'prove force(zero,0,other(a{i},t{i}),0)')
        lines.append(f'refute covers(zero,t{i})')
    with TemporaryDirectory(dir=WORK) as d:
        require(test(Path(d)/'inverse.obl','\n'.join(lines)+'\n')==2*size,'decoder')
    print(2*size,'Rust judgments and joint inversions')


def ell(r,x):
    return linear(forms[r],x>>8)|(linear(forms[r],x&255)<<8)

def direct(z,v,catalogue):
    require(ell('E',v)==ell('U',v)==z,'quotient direction')
    domain=[x for x in range(65536) if not parity(x&z)]
    def rep(x):
        return min(x,x^v)
    labels=[x for x in domain if x==rep(x)]
    eligible={x for x in domain if x in catalogue}
    require({x^v for x in eligible}==eligible,'unpaired')
    def dual(r,x):
        return min(ell(r,x),ell(r,x)^z)
    index={dual('U',x):x for x in labels}
    require(len(index)==len(labels)==16384,'degenerate')
    perm={x:index[dual('E',x)] for x in labels}
    delta=[x^perm[x] for x in labels]
    require(all(perm[y]==x for x,y in perm.items()),'not involutive')
    r=rank(delta)
    fixed=[x for x in labels if perm[x]==x and x in eligible]
    moved=[x for x in labels if perm[x]!=x and x in eligible and perm[x] in eligible]
    print(z,r,len(fixed),len(moved),rank(fixed),rank(fixed+moved),flush=True)
    require(r==(2 if z==15 else 4) and rank(fixed)==14-r,'fixed rank')
    bank=[]
    for x in fixed+moved:
        if rank(bank+[x])>len(bank):
            bank.append(x)
        if len(bank)==14:
            break
    require(len(bank)==14,'no full direct basis')
    other=[perm[x] for x in bank]
    require(sum(x!=y for x,y in zip(bank,other))==r,'repair price')
    cross=lambda chart,t:[linear([ell(chart,y) for y in t],s) for s in bank]
    g=cross('E',bank)
    require(g==cross('U',other) and rank(g)==14,'cross matrix')
    print('common translation and E comparison',bank)
    print('U comparison',other)
    print('cross rows',g)
    require(not set(delta)&eligible,'charged image of difference')
    decoder(g)

if __name__=='__main__':
    e,u=(charges(forms[r],forms[r]) for r in 'EU')
    catalogue={x for x,_ in e.keys()&u.keys()}
    require(len(catalogue)==18304,'catalogue')
    direct(15,61440,catalogue)
    direct(63,768,catalogue)
