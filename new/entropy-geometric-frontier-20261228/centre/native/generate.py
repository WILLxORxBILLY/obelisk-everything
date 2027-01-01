"""Generate actual incidence charts, with no raw transition table."""
from pathlib import Path
from collections import Counter
from functools import reduce
import json,os
os.chdir(Path(__file__).resolve().parent)
X=json.loads(Path('../../marked/data.json').read_text())['X']
N=len(X)
def ls(v):return '['+','.join(map(str,v))+']'
def xor(v):return reduce(lambda a,b:f'other({a},{b})',v)
def linear(m):return xor(f'x{i}'for i in range(6) if (m>>i)&1)
def mask(m):return [(m&i).bit_count()%2 for i in X]
def header(n):
    return ['model Tape {',' port '+ls(['b'+str(i)for i in range(n)]+['p'+str(i)for i in range(n)]),' compare = '+ls(ls(int(abs(i-j)==n)for j in range(2*n)) for i in range(2*n)),'}']
def clock(X):
    n=len(X)
    lines=header(6)
    for i in range(64):lines.append('v%d = '%i+(xor('b'+str(t)for t in range(6)if i>>t&1) if i else 'other(b0,b0)'))
    rows=[ls('v'+str(k) for k in X[i:]+X[:i]) for i in range(n)]
    lines+=['case tape = '+ls(rows)]
    lines+=[f'read x{i} = compare(p{i},tape)' for i in range(6)]
    for m in (3,9,36,45,51):lines+=[f'read h{m} = '+linear(m)]
    lines+=['read blank = other(x0,x0)','read joint = other(h9,h36)','read agree = other(h45,joint)']
    return lines
def shifts():
    lines=clock(X)
    act='[braid('+ls(range(511))+')]'
    lines+=['prove force(blank,0,agree,0)','prove force(blank,0,h51,"free")','refute covers([h3,x5],h51)','refute covers([x0,x1,x5],h51)','prove derive([x0,x1,x4,x5],h51)']
    for r,k in [('blank',1),('[h3,x5]',512),('[x0,x1,x5]',512),('h9',512),('h45',256),('h51',512)]:
        lines+=['%s reuse(tape,%s,%s)'%('prove'if k==1 else 'refute',r,act),f'prove compile(tape,{r},{act},{k})']
    lines+=['read residue = '+ls(i%256 for i in range(512)),f'prove reuse(tape,residue,{act})','refute covers(residue,h51)']
    return lines
def write(name,src):
    Path(name+'.obl').write_text('\n'.join(src)+'\n')
if __name__=='__main__':write('Clock',shifts())
def tests():
    lines=['model Cuts { case 512 }']
    cols={f'x{i}':mask(1<<i) for i in range(6)}
    for j in range(9):cols['j'+str(j)]=[(i>>j)&1 for i in range(N)]
    cols['nexta']=mask(9)[1:]+mask(9)[:1]
    for k,v in cols.items(): lines.append(f'read {k} = '+ls(v))
    for k in (3,9,36,35,45,51,58,23):lines.append(f'read h{k} = '+linear(k));cols['h'+str(k)]=mask(k)
    lines+=['read blank = other(h9,h9)','read relX = other(h9,h51)','read relZ = other(h36,h51)',
            'read near = other(h9,nexta)','read link = other(h9,h36)',
            'prove force(blank,0,other(h45,link),0)','prove force(blank,0,other(h58,relX),0)',
            'prove force(blank,0,other(h23,relZ),0)']
    cols['blank']=[0]*N;cols['relX']=mask(58)
    for r in ['blank','h3 x5','x0 x1 x5','x0 x1 x4 x5','h9','h9 h36','h45','h51','h9 relX','x0 x1 x2 x3 x4 x5','j0 j1 j2 j3 j4 j5 j6 j7','j0 j1 j2 j3 j4 j5 j6 j7 j8']:
        reads=r.split();w=ls(reads);C={}
        for i,v in enumerate(zip(*(cols[a]for a in reads))):C.setdefault(v,set()).add(cols['h51'][i])
        recover=all(len(z)==1 for z in C.values())
        for head,ok in [('covers',recover),('derive',recover),('perp',len(C)==512)]:
            if head=='derive' and len(reads)>6:continue
            lines.append(('prove' if ok else 'refute')+' '+head+'('+w+('' if head=='perp'else ',h51')+')')
        if len(reads)==1:w=reads[0]
        for idx,v in enumerate(C.values()):
            if len(reads)==1:idx=list(C)[idx][0]
            status=str(next(iter(v))) if len(v)==1 else '"free"'
            lines.append(f'prove force({w},{idx},h51,{status})')
        lines.append(f'prove force({w},{len(C)+2},h51,"infeasible")')
    lines+=['refute covers([h9],nexta)','prove covers([h9,near],nexta)','prove derive([h3,x5,x4],h51)','refute covers([h3,x5],x1)','prove covers([h3,x5,x1],x0)','refute covers([x0,x1,x5],x4)']
    return lines
if __name__=='__main__':write('Cuts',tests())
def two():
    p=[0,21,256,277];lines=['model Trade { case 4 }']
    for i in range(6):lines.append(f'read x{i} = '+ls(mask(1<<i)[j]for j in p))
    for m in (9,36,51):lines.append(f'read h{m} = '+linear(m))
    lines+=['read bond = other(h9,h51)','read none = other(h9,h9)',
            'prove force(none,0,bond,"free")','prove force(none,0,other(h9,h36),0)',
            'refute covers([h9,h36],h51)','refute derive([h9,h36],h51)',
            'refute perp([h9,h36])','prove perp([h9,bond])','prove derive([h9,bond],h51)',
            'prove force(h9,0,h51,"free")','prove force(h9,1,h51,"free")',
            'prove force(h9,2,h51,"infeasible")','prove cancel([h9,h36,h51],[0,1,2,3])']
    return lines
def packet():
    import csv
    rows=list(csv.DictReader(open('../../marked/packet.csv')))
    assert len(rows)==4382 and len(set(r['leaves'] for r in rows[286:]))==4096
    lines=['model Names { case 4382 }']
    def add(name,col):lines.append('read '+name+' = '+ls(col))
    r=[int(x['raw_rank']) for x in rows]
    raw=[int(x['original']=='-1') for x in rows]
    assert all(i%2==v for i,v in zip(r[286:],raw[286:]))
    add('address',[x['name'] for x in rows]);add('initial',raw)
    add('active',[0]*286+[1]*4096);add('archived',[int(x['four_slide']=='-1')for x in rows])
    for n in range(8):
        z=rows[286+n*512:798+n*512]
        assert [int(x['phase'])for x in z]==list(range(N)) and all(int(x['name'])==286+n for x in z)
        assert sorted(int(x['raw_rank'])for x in z)==list(range(N))
        assert [int(x['X6'])for x in z]==X
    for j,lag in enumerate((0,4,2,8,6,10)):
        v=[r[286+n*512+(i+lag)%512]%2 for n in range(8)for i in range(512)]
        assert v==mask(1<<j)*8
        add('x'+str(j),[0]*286+v)
    lines+=['read parity = '+linear(51),'read answer = other(initial,change(active,other(initial,parity)))',
            'read zero = other(initial,initial)','prove force(zero,0,other(archived,answer),0)',
            'refute covers(address,answer)','refute covers([address,initial],answer)',
            'refute covers([address,parity],initial)','prove covers([address,x0,x1,x4,x5],answer)']
    for j in range(294):
        v=str(raw[j]) if j<286 else '"free"'
        lines.append(f'prove force(address,{j},answer,{v})')
    lines.append('prove force(address,294,answer,"infeasible")')
    return lines
if __name__=='__main__':
    for name,build in [('Names',packet),('Trade',two)]:write(name,build())

def pulse():
    z=['model Two { case 512 }']
    for i in range(6):
        v=mask(1<<i)
        z+=['read x%d = '%i+ls(v),'read y%d = '%i+ls(v[1:]+v[:1])]
    for i in range(7):z+=['read j%d = '%i+ls((j>>i)&1 for j in range(N))]
    z+=['read h51 = '+linear(51),'read zero = other(x3,x3)',
        'read a = other(x1,x5)','read b = other(x1,y2)','read c = other(x1,y3)',
        'read d = other(other(x0,x1),y5)','read pulse = change(change(change(change(x3,a),other(x3,b)),other(x3,c)),d)',
        'read truth = '+ls(int(i%128==125)for i in range(N)),
        'prove force(zero,0,other(pulse,truth),0)',
        'refute covers([x0,x1,x2,x3,x4,x5],pulse)',
        'prove covers([x0,x1,x3,x5,y2,y3,y5],pulse)',
        'prove covers([j0,j1,j2,j3,j4,j5,j6],pulse)',
        'refute covers([j0,j1,j2,j3,j4,j5],pulse)',
        'refute covers(pulse,h51)','refute perp([pulse])','refute covers([j0,j1,j2,j3,j4,j5,j6],h51)']
    wires='x0 x1 x3 x5 y2 y3 y5'.split()
    for w in wires:z+=['refute covers('+ls(i for i in wires if i!=w)+',pulse)']
    for k in range(128):
        v={mask(51)[i]for i in range(k,N,128)}
        z+=['prove force([j0,j1,j2,j3,j4,j5,j6],%d,h51,%s)'%(k,next(iter(v))if len(v)==1 else '"free"')]
    return z
def factor():
    t=header(1)+['z = other(b0,b0)']
    r=['b0'if i==125 else 'z'for i in range(128)]
    act='[braid('+ls(range(127))+')]'
    t+=['case orbit = '+ls(ls(r[i:]+r[:i])for i in range(128)),
        'read pulse = compare(p0,orbit)','read phase = '+ls(range(128)),
        'read zero = other(pulse,pulse)','read audit = '+ls(int(i==125)for i in range(128)),
        'prove force(zero,0,other(audit,pulse),0)','refute reuse(orbit,pulse,'+act+')',
        'prove compile(orbit,pulse,'+act+',128)','prove reuse(orbit,phase,'+act+')',
        'prove covers(phase,pulse)','refute perp([pulse])']
    return t
if __name__=='__main__':
    write('Pulse',pulse());write('Factor',factor())

def exits():
    w=json.loads(Path('../waits.json').read_text())['cases']['32']
    h=w['w'];idx=[i for i,d in enumerate(h)for _ in range(d)]
    lines=['model Tick { case 552 }']
    for j in range(5):
        lines+=['read r%d = '%j+ls(i>>j&1 for i in idx)]
    for j in range(9):lines+=['read v%d = '%j+ls(i>>j&1 for i in idx)]
    for j in range(6):lines+=['read x%d = '%j+ls(X[i]>>j&1 for i in idx)]
    for j in range(3):lines+=['read y%d = '%j+ls(X[(i+1)%512]>>j&1 for i in idx)]
    z=[]
    for k,node in enumerate(w['rule']):
        key=int(node);names=['x'+str(i)for i in range(6)]+['y'+str(i)for i in range(3)]
        one=next(v for j,v in enumerate(names)if key>>j&1)
        others=[v if key>>j&1 else 'other('+one+','+v+')'for j,v in enumerate(names)if v!=one]
        lines+=['read mark%d = '%k+reduce(lambda a,b:f'change({a},{b})',[one]+others)]
        z+=['mark'+str(k)]
    lines+=['read wait = '+xor(z),'read actual = '+ls(int(h[i]>1)for i in idx),
        'read s = '+linear(51),'read nextbit = '+ls(i%2 for i in idx[1:]+idx[:1]),
        'read leave = other(r0,nextbit)','read endrun = '+ls(int(i==n-1)for n in h for i in range(n)),
        'read zero = other(r0,r0)','prove force(zero,0,other(leave,endrun),0)',
        'prove force(zero,0,other(wait,actual),0)','prove derive([r0,nextbit],leave)',
        'refute covers([r0,r1,r2,r3,r4],leave)','refute covers([v0,v1,v2,v3,v4,v5,v6,v7,v8],leave)',
        'refute covers([r0,r1,r2,r3,r4],s)','refute covers([x0,x1,x2,x3,x4,x5],actual)']
    for j in range(32):lines+=['prove force([r0,r1,r2,r3,r4],%d,s,"free")'%j]
    return lines
if __name__=='__main__':write('Exits',exits())
