"""Physical locator arrays, exact two-body tests and symbolic many-body replay."""
from argparse import ArgumentParser
from pathlib import Path
from functools import lru_cache
import json
import re

from bank import B, eta, here, q
from calibration import J, X, Z, theta
from circuit import CUT, grade, pulse, simulate
from locator import names, menus, bases, images, physical, apply

assert __debug__
FIXTURES=here/'locator-fixtures'
HEADER=['OPENQASM 2.0;', 'include "qelib1.inc";']


def shift(ops,site,control=None):
    # Old wire 4 denotes the private control. Each candidate has four data wires.
    return [(g,*(control if x==4 else 4*site+x for x in args))
            for g,*args in ops]


def forward(h,n,move=False):
    cols,k=images(h,n)
    if move:assert n==2
    probes=[physical(c,k,bases[h]) for c in cols]
    wires=[('h',4*n+i) for i in range(k)]
    for i in range(k):
        for j in range(n):
            a=probes[j][i]
            if a:
                wires+=shift(grade(a,True),j^int(move),4*n+i)
    return wires


@lru_cache(None)
def columns(h,n):
    return images(h,n)[0]


def code(h,n,j,x):
    if not x:return 0
    col=columns(h,n)[j]
    return apply(col,sum(B(a,x)<<i for i,a in enumerate(bases[h])))


def owners(h,n):
    table={0:0}
    for j in range(n):
        for x in menus[h]:
            y=code(h,n,j,x)
            assert table.setdefault(y,j+1)==j+1
    return table


def swap():
    ops=[]
    for a in range(4):
        ops += [('cx',a,a+4),('cx',a+4,a),('cx',a,a+4)]
    return ops


def copy_report():
    # In the two-body real code y|0, y|y use the second nibble for body 2.
    # Borrow wires of the other nibble, even when entangled, restoring them.
    def nonzero(a,b,c,d,t,u,v):
        three=[('ccx',u,c,v),('ccx',v,d,t)]*2
        four=([('ccx',a,b,u)]+three)*2
        flip=[('x',i) for i in (a,b,c,d)]
        return [('x',t)]+flip+four+flip[::-1]
    return ([('cx',17,16)]+nonzero(8,9,10,11,16,12,13)+nonzero(12,13,14,15,17,8,9)
            +[('cx',17,16)])


def two(kind,detour=False,move=False,outer=False,clean=False):
    # One source call inside the inner barriers. No command on workspace.
    assert not move or detour
    assert not (move and outer)
    exchange=swap() if detour else []
    F=forward(0,2,move)
    if kind=='idle':op=[]
    elif kind=='mix':
        assert eta(3,1)==0
        op=pulse(1)*2+pulse(3)  # R_3 J_1 = (J_1 + J_2)/sqrt(2)
    else:op=pulse(kind)*2
    body=CUT+shift(op,int(detour))+CUT
    path=exchange+F+body+F[::-1]+exchange[::-1]
    if outer:path=F+exchange+body+exchange[::-1]+F[::-1]
    if clean:
        # One-hot report controls relative minus compensation for U^2=-I.
        path+=CUT+copy_report()+CUT+path+[('z',16),('z',17)]
        return 18,path,[16,17]
    return 16,path,list(range(8,16))


def assembly(n,ops,read):
    lines=HEADER+[f'qreg q[{n}];',f'creg result[{len(read)}];']
    for g,*indices in ops:
        lines.append('barrier q;' if g=='barrier' else
                     g+' '+','.join(f'q[{i}]' for i in indices)+';')
    lines.extend(f'measure q[{x}] -> result[{i}];' for i,x in enumerate(read))
    return '\n'.join(lines)+'\n'


def parse(src):
    lines=src.splitlines()
    assert lines[:2]==HEADER
    n=int(re.fullmatch(r'qreg q\[(\d+)\];',lines[2])[1])
    k=int(re.fullmatch(r'creg result\[(\d+)\];',lines[3])[1])
    ops=[]
    for line in lines[4:-k]:
        if line=='barrier q;':
            ops+=CUT
            continue
        g,t=line[:-1].split()
        wires=[int(re.fullmatch(r'q\[(\d+)\]',s)[1]) for s in t.split(',')]
        assert line[-1]==';' and len(wires)==len(set(wires))=={
            'h':1,'x':1,'z':1,'s':1,'cx':2,'cz':2,'ccx':3}[g]
        assert max(wires)<n
        ops.append((g,*wires))
    read=[int(re.fullmatch(r'measure q\[(\d+)\] -> result\['+str(i)+r'\];',line)[1])
          for i,line in enumerate(lines[-k:])]
    assert len(set(read))==k and max(read)<n
    return n,ops,read


def reversible(ops,x):
    """Classical, exact on every amplitude including phases from Z."""
    s=1
    for g,*idx in ops:
        t=1<<idx[-1]
        if all(x>>i&1 for i in idx[:-1]):
            if g=='z':s*=1-2*int(bool(x&t))
            else:
                assert g in ('x','cx','ccx')
                x^=t
    return x,s


def coherent(idle=False):
    """Two-call, one-hot return. Qubit 18 is the supplier's selector."""
    exchange=[]
    for i in range(4):
        exchange+=[('cx',i+4,i),('ccx',18,i,i+4),('cx',i+4,i)]
    # Keep the physical locator arrays independent of the selector.
    F=forward(0,2)
    pair=grade(1,True)
    flip=[('x',18)]
    body=[] if idle else flip+shift(pair,0,18)+flip
    body+=shift(pair,1,18)
    path=exchange+F+CUT+body+CUT+F[::-1]+exchange[::-1]
    return 19,[('h',18)]+path+CUT+copy_report()+CUT+path+[('z',16),('z',17)],[16,17]


def sparse(ops,x):
    """Use the existing simulator between small reversible-only sections."""
    v={x:1}
    h=0
    while ops:
        j=next((i for i,gate in enumerate(ops) if gate[0]=='ccx'),len(ops))
        if j:
            out={}
            for b,c in v.items():
                state,extra=simulate(ops[:j],b)
                for i,d in state.items():out[i]=out.get(i,0)+c*d
            v={i:d for i,d in out.items() if d}
            h+=extra
            ops=ops[j:]
        else:
            k=next((i for i,gate in enumerate(ops) if gate[0] in ('h','barrier')),len(ops))
            out={}
            for b,c in v.items():
                y,t=reversible(ops[:k],b)
                out[y]=t*c
            v=out
            ops=ops[k:]
    assert sum(c*c for c in v.values())==1<<h
    return v,h


def expected(x,kind,which,clean):
    if kind=='idle':return {x:1},0
    out={}
    for a in ([1,2] if kind=='mix' else [kind]):
        y,s=J[a][x&15]
        z=code(0,2,which,a)
        out[(x&240)|y|(z<<8)]=s
    if clean:return {x|(1<<(16+which)):1},0
    return out,int(kind=='mix')


def fixtures():
    return {
        'routing':coherent(), 'routing-idle':coherent(True),
        'direct':two(1), 'detour':two(1,True),
        'outer-direct':two(1,outer=True), 'outer-detour':two(1,True,outer=True),
        'rerouted':two(1,True,move=True), 'idle':two('idle'),
        'other':two(2), 'mix':two('mix',True),
        'return':two('mix',True,clean=True), 'idle-return':two('idle',clean=True)}


def small():
    # Every dirty borrowed-bit input and every initial report.
    copier=copy_report()
    for z in range(1024):
        t=z<<8
        lo,hi=bool(z&15),bool(z&240)
        assert reversible(copier,t)==(t^((lo^hi)<<16)^(hi<<17),1)
    # The naked histories coincide as operators on all 256 input columns.
    op=pulse(1)*2
    for x in range(256):
        assert simulate(op,x)==simulate(swap()+shift(op,1)+swap()[::-1],x)
    for name,plan in fixtures().items():
        src=(FIXTURES/(name+'.qasm')).read_text()
        assert src==assembly(*plan) and parse(src)==plan
        which=int(name in ('detour','mix','return'))
        kind=next((a for a in ['idle','mix'] if a in name),2 if name=='other' else 1)
        if name=='return':kind='mix'
        clean='return' in name
        for x in [0,1,15,16,45,99,171,255]:
            out,h=sparse(plan[1],x)
            if name.startswith('routing'):
                target,d={x|((name=='routing')<<16):1,x|(1<<17)|(1<<18):1},1
            else:target,d=expected(x,kind,which,clean)
            assert h>=d and (h-d)%2==0
            assert out=={j:s<<(h-d)//2 for j,s in target.items()},(name,x,out,target)
        print(name,'sample output codes',sorted({(j>>(16 if plan[0]>16 else 8))&((1<<len(plan[2]))-1) for j in target}))


def supplied(h,j,x):
    """Exact phase conventions, including i on the singular H grades."""
    i=[('s',0),('x',0)]*2 if h==1 and not q(x) else []
    minus=[('z',0),('x',0)]*2 if theta(x) else []
    return shift(i+minus+grade(x),j)


def material(ops):
    """Read local operator i^r X^x Z^z directly from the supplied body."""
    x=z=r=0
    if ops and ops[0][0]=='s':
        p=ops[0][1]
        assert ops[:4]==[('s',p),('x',p)]*2
        # i^b i^(1-b)=i on either basis value b.
        r=1
        ops=ops[4:]
    for g,i in ops:
        if g=='x':x^=1<<i
        else:
            assert g=='z'
            r+=2*((x>>i)&1)
            z^=1<<i
    return x,z,r%4


def table(ops):
    """Compile Clifford conjugations for the decoder in chronological order."""
    out=[]
    for g,*w in ops:
        assert g in ('cz','cx','h','z')
        out.append((g,1<<w[0],1<<w[-1]))
    return out


def transport(decoder,op):
    # W P W† on signed Paulis. The convention is X before Z in matrix order.
    x,z,r=op
    for g,a,b in decoder:
        if g=='cx':
            if x&a:x^=b
            if z&b:z^=a
        elif g=='cz':
            if x&a:
                if x&b:r+=2
                z^=b
            if x&b:z^=a
        elif g=='z':
            if x&a:r+=2
        else:
            if x&a:
                if z&a:r+=2
                else:x^=a; z^=a
            elif z&a:x^=a; z^=a
    return x,z,r%4


def many(h,n,j):
    F=forward(h,n)
    k=images(h,n)[1]
    a=[1,6,2][h]
    assert a in menus[h]
    wires=4*n+k
    read=list(range(4*n,wires))
    return assembly(wires,F+CUT+supplied(h,j,a)+CUT+F[::-1],read)


def large(h,n,j):
    src=many(h,n,j)
    wires,ops,read=parse(src)
    cuts=[i for i,g in enumerate(ops) if g==CUT[0]]
    left,right=cuts
    decoder=ops[right+1:]
    assert decoder==ops[:left][::-1]
    assert wires==4*n+images(h,n)[1] and read==list(range(4*n,wires))
    assert ops[left+1:right]==supplied(h,j,[1,6,2][h])
    D=table(decoder)
    assert transport(D,(0,0,0))==(0,0,0)
    lookup=owners(h,n)
    count=0
    for site in range(n):
        for x in menus[h]:
            start=material(supplied(h,site,x))
            phase=2*theta(x)+int(h==1 and not q(x))
            assert start==(X[x]<<(4*site),Z[x]<<(4*site),phase)
            target=code(h,n,site,x)
            tx,tz,tr=transport(D,start)
            assert tx==(start[0]|(target<<(4*n))) and (tz,tr)==start[1:]
            assert lookup[tx>>(4*n)]==site+1
            count+=1
    assert len(lookup)==1+n*((1<<len(bases[h]))-1)
    print(names[h],n,'bodies,',wires,'wires,',len(decoder),
          'gates per array including H,',count,'signed Pauli transports')
    return src,lookup


def main():
    p=ArgumentParser()
    p.add_argument('--new',type=Path,help='fresh output directory for large QASM and owner tables')
    p.add_argument('--sites',type=int,default=17,choices=(1,2,17,63))
    p.add_argument('--site',type=int,help='one-based sample active site, default last')
    a=p.parse_args()
    site=a.sites if a.site is None else a.site
    if not 1<=site<=a.sites:p.error('sample site must be a physical candidate')
    small()
    if a.new:a.new.mkdir()
    for h,name in enumerate(names):
        src,lookup=large(h,a.sites,site-1)
        if a.new:
            (a.new/f'{name}.qasm').write_text(src)
            (a.new/f'{name}.json').write_text(json.dumps(lookup,sort_keys=True)+'\n')


if __name__=='__main__':main()
