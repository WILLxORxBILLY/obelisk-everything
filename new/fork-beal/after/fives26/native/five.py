"""Native construction on calibrated two-call folds. Adapted from Report 25 pair.py."""
from collections import Counter
from itertools import product
from functools import reduce
from operator import xor
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2]/'bank24'))
from four import (B, F, array, c, columns, control, effective, indices, ingest, net, pack,
                  plus, rank, route, run, save, scan, tape)
from bank import Span

path26=route([(0,1)]*5+[(1,2)]*5)
C,R=scan(path26)
assert C==[11]*5+[14]*5 and R==[31,1023]
assert control(path26)==[reduce(xor,(C[i]for i in indices(t)),0)for t in range(1024)]
assert len(F)==60 and rank([u^F[0]for u in F])==13 and c==4975 and len(net)==9
assert all(B.reduce(u^F[0])[0]==0 for u in F)
# Label bits give A in position 0 and B in position 1.
labels=[1,1,1,2,2,3,3,3]
slots=[[0,7],[1,8],[2,9],[3,5],[4,6],[3,7],[4,8],[9]]
assert all(len({C[i]for i in J})==len(J) for J in slots)
assert [reduce(xor,(h for h,J in zip(labels,slots)if i in J))for i in range(10)]==[1]*5+[2]*5

def compile_bank():
    gates=[]
    def gate(left,right):
        wire=40+len(gates)
        assert left and right and 0<=min(left+right)<=max(left+right)<wire
        gates.append((left,right))
        return wire
    # First four labels at each site are the raw wires.
    local=[]
    for i in range(10):
        w=list(range(4*i,4*i+4))
        for a,b in net:
            w.append(gate([w[t]for t in indices(a)],[w[t]for t in indices(b)]))
        local.append(w)
    assert len(gates)==90
    cross={}
    for i,j,s,t in product(range(5),range(5,10),range(13),range(13)):
        cross[i,j,s,t]=gate([local[i][s]],[local[j][t]])
    assert len(gates)==4315
    diag=[]
    for J in slots:
        d=[gate([local[i][0]for i in J],[local[i][3]for i in J])]
        if len(J)==2:
            i,j=J
            d.extend([cross[i,j,0,3],cross[i,j,3,0]])
        diag.append(d)
    def side(start,bit):
        I=range(start,start+5)
        q=sum([d for h,d in zip(labels,diag)if h&bit],[])
        q.extend(local[i][j]for i in I for j in indices(c))
        return [[]]+[[w]for i in I for w in local[i]]+[q]
    A,D=side(0,1),side(5,2)
    assert len(gates)==4323 and len(A)==len(D)==67
    out=[]
    for a,b in product(range(67),repeat=2):
        if a==b==0:continue
        if a*b==0:w=A[a]or D[b]
        elif max(a,b)==66:w=[gate(A[a],D[b])]
        else:
            i,s=divmod(a-1,13)
            j,t=divmod(b-1,13)
            w=[cross[i,5+j,s,t]]
        out.append(w)
    assert len(gates)==4454 and len(out)==4488
    return gates,out

gates,out=compile_bank()
def cells(u,v):
    return [(a+2*i*b)%16 for a,b in ((u,v),(v,u))for i in range(5)]
rows=[cells(u,v)for u,v in product(range(16),repeat=2)]
def reference(z):
    return [1]+[(t>>x)&1 for x in z for t in B.cols]+[sum(map(effective,z))%2]
def expected(z):
    return [x&y for x in reference(z[:5]) for y in reference(z[5:])][1:]
def linear(L):return plus('w%d'%j for j in L)

def source(table=rows):
    lines=['model TwoFives { case %d }'%len(table)]
    for i in range(40):
        lines.append('read w%d = '%i+array(z[i//4]>>(i%4)&1 for z in table))
    for i,(a,b) in enumerate(gates,40):
        lines.append('read w%d = change('%i+linear(a)+','+linear(b)+')')
    for i,y in enumerate(out):
        lines.append('read y%d = '%i+linear(y))
    lines+=['read zero = other(w0,w0)',
            'read target = '+array(reference(z[:5])[-1]&reference(z[5:])[-1]for z in table),
            'prove force(zero,0,other(target,y4487),0)',
            'prove force(zero,0,y4487,"free")',
            'prove force(zero,1,y4487,"infeasible")',
            'refute derive([y65],y4487)',
            'refute covers(y4421,y4487)',
            'prove derive([y65,y4421],y4487)']
    return '\n'.join(lines)+'\n'

def evaluate(omit=-1):
    W=[pack(z[i//4]>>(i%4)&1 for z in rows)for i in range(40)]
    def read(L):return reduce(xor,(W[i]for i in L))
    for k,(a,b) in enumerate(gates):
        W.append(0 if k==omit else read(a)&read(b))
    return W,[read(L)for L in out]

def native(exe):
    for i,j in product(range(5),range(5,10)):
        assert len({(z[i],z[j])for z in rows})==256
    assert all(ingest(path26,tape(z))==z for z in rows)
    print('switch program',path26,'columns',C,'row basis',R)
    print('all 1024 sign corners, all 256 native spelling rows, all 25 cross-site projections')
    values,receipt=run(exe,'TwoFives',source())
    assert receipt['cost']['checker']==receipt['cost']['change']==4454
    # Check every intermediate against bit-parallel generation on the same rows.
    W,Y=evaluate()
    for i,w in enumerate(W):assert pack(values['w%d'%i])==w
    for i,w in enumerate(Y):assert pack(values['y%d'%i])==w
    assert [pack(col)for col in zip(*(expected(z)for z in rows))]==Y
    assert all(0<w.bit_count()<256 for w in W+Y)
    dim=rank(Y+[(1<<256)-1])
    assert dim==251
    print('native raw plus products',len(W),'outputs',len(Y),'output bits',len(Y)*256,'row rank including unit',dim)
    counts=Counter((reference(z[:5])[-1],reference(z[5:])[-1])for z in rows)
    print('class sign counts',sorted(counts.items()))
    omissions=[]
    for s in range(8):
        gi=4315+s
        _,D=evaluate(gi)
        bad=[y^d for y,d in zip(Y,D)]
        k=next(i for i,v in enumerate(bad)if v)
        row=(bad[k]&-bad[k]).bit_length()-1
        assert W[40+gi].bit_count()==64
        rec=dict(slot=s,wire=40+gi,first_output=k,first_row=row,cells=rows[row],
                 row_count=reduce(int.__or__,bad).bit_count(),
                 changed_bits=sum(w.bit_count()for w in bad))
        assert rec['row_count']==64
        omissions.append(rec)
        print('delete w%d'%rec['wire'],'changes',rec['changed_bits'],'bits on 64 rows, witness y%d'%k,'case',row)
    save('certificate.json',dict(path=path26,C=C,R=R,slots=slots,labels=labels,
         stages=[90,4225,8,131],native=receipt,nativeRank=dim,omissions=omissions,
         rows=rows,basis=B.cols,local=net,correction=c))
if __name__=='__main__':native(Path(sys.argv[1]).resolve())
