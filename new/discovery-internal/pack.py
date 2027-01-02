"""Obtain the sign lift from the ordered product and compile template transfers."""
from check import *
from itertools import permutations
from struct import unpack_from as get
from discover import native
data,trees,labels=parse('small')
fs=list(data);reps=list(trees)
P=[p for p in permutations(range(8)) if all(B(E[p[i]],E[p[j]])==B(a,b) for i,a in enumerate(E) for j,b in enumerate(E))]
assert len(P)==48 and len(reps)==16
X=[[sum(E[p[i]] for i in range(8) if x>>i&1) for x in V] for p in P]
C=[[coc(x,y) for y in V] for x in V]
Z=[]
for Xp in X:
    z=[0]*256
    for x in range(1,256):
        a=x&-x;b=x^a
        z[x]=z[b]^C[a][b]^C[Xp[a]][Xp[b]]
    Z.append(z)
compose=bytes(P.index(tuple(p[i] for i in q)) for p in P for q in P)
assert all(Z[compose[g*48+h]][x]==Z[h][x]^Z[g][X[h][x]] for g in range(48) for h in range(48) for x in V)
# Feed one case per symmetry, actor and possible live reader to the original engine.
rows=[]
for g,(p,w,z) in enumerate(zip(P,X,Z)):
    for i,a in enumerate(E):
        for x in axes:
            y,s=motion[i][x];v,t=motion[p[i]][w[x]]
            assert v==w[y]
            rows.append((v,t,s,z[x],z[y]))
cols=list(zip(*rows))
txt='model Transport { case '+str(len(rows))+' }\nread zero = '+str([0]*len(rows))+'\n'
for key,col in zip(['v','real','base','entry','exitbit'],cols):txt+=f'read {key} = {list(col)}\n'
txt+='prove force(zero,0,other(real,other(base,other(entry,exitbit))),0)\nrefute force(zero,0,other(real,base),0)\n'
txt+='prove covers([base,entry,exitbit],real)\nrefute covers([base],real)\nprove derive([base,entry,exitbit],real)\n'
response=native('Transport',txt)
print('transport',len(rows),'uncorrected failures',sum(s!=t for _,s,t,_,_ in rows),'formula',response['judgments'][-1]['evidence']['formula'])
# Lift the support and the signs using every supported coordinate.
atlas={g:{tuple(A[x][i] for x in sorted(g)):i for i in ids} for g,ids in G.items()}
dec=bytearray()
for w,z in zip(X,Z):
    lookup=[None]*4320
    for g,ids in G.items():
        image=frozenset(w[x] for x in g);order=sorted(g,key=w.__getitem__)
        for i in ids:
            lookup[i]=atlas[image][tuple(A[x][i]^(2*z[x]) for x in order)]
    assert sorted(lookup)==list(range(4320))
    dec.extend(pack('<4320H',*lookup))
raw=(D/'run.bin').read_bytes()
a,b,c=get('<III',raw)
starts=get('<'+str(len(fs))+'I',raw,12)+(b//4,)
entries=bytearray();nodes=bytearray();ends=bytearray()
for r in reps:
    entries.extend(pack('<I',len(nodes)//4))
    j=fs.index(r)
    for k in range(starts[j],starts[j+1]):
        u,=get('<I',raw,12+a+4*k)
        if u&255:nodes.extend(pack('<I',u));continue
        dest,*val=get('<H10B16H',raw,12+a+b+44*(u>>8))
        t,p,grades=data[fs[dest]]
        m=P.index(tuple(p))
        slots=[val[grades.index(X[m][x])]^(Z[m][x]<<4) for x in data[t][2]]
        nodes.extend(pack('<I',len(ends)//44<<8))
        ends.extend(pack('<12B16H',reps.index(t),m,*slots,*val[10:]))
out=pack('<III',len(entries),len(nodes),len(ends))+entries+nodes+ends+b''.join(map(bytes,P))+compose+dec
(D/'packed.bin').write_bytes(out)
print('packed',len(out),'entries',len(entries),'nodes',len(nodes),'ends',len(ends),'decoder',len(dec),'expanded',len(raw))
# Additional tables below belong only to the test instrument.
with (D/'fixture.bin').open('wb') as f:
    for row in motion:
        for x,z in row:f.write(bytes([x,z]))
    for r in reps:
        for w,z in zip(X,Z):
            for x in data[r][2]:f.write(bytes([w[x],z[x]]))
