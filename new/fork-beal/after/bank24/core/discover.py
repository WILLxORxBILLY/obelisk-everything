"""Native build after Core selection. Enumerate all attainable signs after turns."""
import sys,json,hashlib,subprocess
from pathlib import Path
sys.path.insert(0,str(Path.cwd().parent.parent/'dynamic23'))
from history import *
from collections import Counter
x=json.loads(Path('cell.json').read_text())
a,b=json.loads(Path('solver.json').read_text())['results']
assert b['memory']['ids']==list(range(16))
F=x['signs'];N=x['actions']
cols=[F];witnesses=[[]];nexts=[]
for q,w in zip(cols,witnesses):
    row=[]
    for k,n in enumerate(N):
        t=[q[j]for j in n]
        if t not in cols:
            cols.append(t);witnesses.append([k]+w)
        row.append(cols.index(t))
    nexts.append(row)
def code(v):return sum(b<<j for j,b in enumerate(v))
def anf(y):return [m for m in range(16) if sum(y[i]for i in range(16)if i&m==i)%2]
assert len(cols)==60 and all(sum(q)==6 and q[0]==0 for q in cols)
forms=[anf(q)for q in cols]
assert all(0<m<15 for L in forms for m in L)
for f,w,L in zip(cols,witnesses,forms):
    s=list(range(16))
    for k in w:s=[N[k][j]for j in s]
    assert f==[F[j]for j in s]==[sum(k&m==m for m in L)%2 for k in range(16)]
B=Span();basis=[]
for i,f in enumerate(cols):
    if B.add(code(f)):basis.append(i)
assert len(B)==14
representations=[B.get(code([int(i&m==m)for i in range(16)]))for m in range(1,15)]
horizon=[]
for d in range(max(map(len,witnesses))+1):
    H=[code(f)for f,w in zip(cols,witnesses)if len(w)<=d]
    raw=[0xaaaa,0xcccc,0xf0f0,0xff00]
    count=len(set(tuple(m>>i&1 for m in H)for i in range(16)))
    horizon.append([d,len(H),count,rank(H),rank(H+raw)-4])
print('horizon, functions, states, rank, nonaffine dimensions',horizon)
print('basis',basis)
save('orbit.json',dict(columns=cols,words=witnesses,nexts=nexts,basis=basis,anf=forms,representations=representations,horizon=horizon))
exe=Path(sys.argv[1]).resolve()
probes=a['repair']['probes']
tapcols=[x['probes'][i]for i in probes]
assert tapcols==x['taps']
qlist=[F[i]for i in x['labels']]
lines=['model Discovered { case 44 }']+['read %s = '%n+array(c)for n,c in zip(['aa','bb','cc','dd','signs'],tapcols+[qlist])]
lines+=['refute build([aa,bb,cc,dd],[signs],1)','prove build([aa,bb,cc,dd],[signs],2)']
v,receipt=run(exe,'Build','\n'.join(lines)+'\n')
z=json.loads(subprocess.check_output([exe,'emit','lattice','Build.obl']))['payload']
assert z['input']['source_sha256']==receipt['sha256']
emit=z['result'];s=emit['summary']
assert (s['total_paid_and_muller_c_gates'],s['roundtrip_simulated_circuits'])==(2,1)
for ext in ['bristol','prs']:
    body=emit[ext].encode();p=Path('sign.'+ext)
    assert hashlib.sha256(body).hexdigest()==emit[ext+'_sha256']
    if "--write" in sys.argv:p.write_bytes(body.rstrip()+b"\n")
    assert p.read_bytes()==body.rstrip()+b"\n"
circuit=emit['bristol'].strip().splitlines()
gateCount,wires=map(int,circuit[0].split())
assert circuit[1:4]==['1 4','1 1',''] and gateCount==len(circuit)-4
tests=[]
for t,out in zip(zip(*tapcols),qlist):
    row=list(t);products=[]
    for line in circuit[4:]:
        obj=line.split();*ab,o=map(int,obj[2:-1])
        assert int(obj[0])==len(ab) and o==len(row) and int(obj[1])==1
        u=row[ab[0]]
        if obj[-1]=='INV':y=u^1
        elif obj[-1]=='XOR':y=u^row[ab[1]]
        else:
            assert obj[-1]=='AND'
            y=u&row[ab[1]];products.append(y)
        row.append(y)
    a,b,c,d=t;g=(1^b)&(a^d);h=(a^d^g)&(1^a^c^d)
    assert products==[g,h] and len(row)==wires and row[-1]==out==a^b^c^d^h
    tests.append(row)
print('native emit paid, reported free XOR, total Bristol operations, complete history replays',2,s['total_free_xor_gates'],gateCount,len(tests))
print('Bristol operations including output copy',sorted(Counter(line.split()[-1]for line in circuit[4:]).items()))
save('build.json',dict(native=receipt,tests=tests,summary=s,bristol=emit['bristol_sha256'],prs=emit['prs_sha256']))
