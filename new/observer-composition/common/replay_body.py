"""No compiler imports. Parse native SSA and run its bit-sliced semantics for
every active packet placement. Check the register refinement at each command."""
from pathlib import Path
from functools import reduce
from operator import xor
import hashlib, re, csv, json, lzma
def total(bits):return reduce(xor,bits,0)
def columns(z):return [sum((v>>j&1)<<i for i,v in enumerate(z))for j in range(10)]
def verify(file,mode,frame):
    spec=json.loads(Path(mode+'.json').read_text())
    raw=lzma.decompress(Path('words/'+file+'.obl.xz').read_bytes()).decode()
    lines=raw.splitlines()
    lo=lines.index('nilp = other(targetp,targetp)')
    high=next(i for i,line in enumerate(lines)if line.startswith('case trail'))
    body='\n'.join(lines[lo:high])+'\n'
    digest=hashlib.sha256(body.encode()).hexdigest()
    assert all(v['body']==digest for v in json.load(open('native.json')).values()if v['mode']==mode)
    names=lines[1].split('[')[1][:-1].split(',')
    assert spec['names']==names and spec['ops']==spec['ops'][::-1]
    assert spec['record']==list(range(61,69))
    ports=[7,32,0,4,10,18,38,62,64,128,256,512]+[32*(1554>>i&1)for i in range(12)]
    ports.extend((frame[i] if i==j else 0) for j in range(6)for i in range(6))
    metric=[36,20,11,4,2,1,128,64,512,256]
    def scalar(a,b):
        return sum((u&b).bit_count() for j,u in enumerate(metric) if a>>j&1)%2
    assert json.loads(lines[2].split(' = ')[1])==[[scalar(a,b)for b in ports] for a in ports]
    raw_inputs=list(range(4096))
    full=(1<<4096)-1
    def const(z):return [full*(z>>j&1) for j in range(10)]
    def col(i):return sum((u>>i&1)<<u for u in raw_inputs)
    def add(a,b):return [x^y for x,y in zip(a,b)]
    def sel(a,t):return [x&t for x in a]
    def beta(a,b):
        return total(x&b[j]for x,g in zip(a,metric)for j in range(10)if g>>j&1)
    def turn(a,b):return add(b,sel(a,beta(a,b)))
    vals={k:const(a)for k,a in zip(names,ports)}
    for j in range(12):vals['leaf'+str(j)]=sel(const(32),col(j))
    # The public packet CSV is the reference, never an input to the circuit.
    rows=sorted([r for r in csv.DictReader(open('peer/packet.csv'))if r['leaves']],key=lambda r:int(r['leaves']))
    assert [int(r['leaves']) for r in rows]==raw_inputs
    X=[int(r['X6']) for r in rows]
    F=[int(r['Fx'])for r in rows]
    passed=[int(mode=='clean' or f==0)for f in F]
    A=[x*s for x,s in zip(X,passed)]
    def bit(a):return sum(t<<i for i,t in enumerate(a))
    bank=int(frame[0]!=1)
    expected=dict(sealed=[bit(passed),columns(A)[0],columns(A)[3]^columns(A)[5],bit(passed)*bank]+columns(F)[:4],
                  later=columns(A)[:6]+[bit(int(r['four_slide'])<0 for r in rows)&bit(passed),bit(passed)*bank],
                  blank=[0]*8)
    wanted=dict(rawX=columns(X),product=columns(X),second=columns(X),
                nonunit=[const(12*bank)]*3,compiled=[const(x)for x in frame],
                tag=[sel(const(32),v)for v in columns(F)[:4]])
    names0=['nilp']+names+['nilp']*(spec['width']-spec['boot'])
    now=names0.copy()
    stages={k:[a] for k,a in spec['phases'].items()}
    taps={}
    for k,(p,v) in spec['taps'].items():taps.setdefault(p,[]).append((k,v))
    readsets={}
    for line in lines[lo:high]:
        if line.startswith('case '):
            k=line.split()[1]
            readsets[k]=line.split('[')[1][:-1].split(',')
            continue
        if line.startswith('read '):
            k=line.split()[1]
            items=readsets[line.split(',')[-1][:-1]]
            if k=='passbit':assert items==readsets['setsealed'][:1]
            else:assert [beta(vals['targetp'],vals[v])for v in items]==expected[k]
            continue
        name,func,arg=re.fullmatch(r'(\w+) = (\w+)\((.*)\)',line).groups()
        assert name not in vals
        if func=='compare':
            a,b=arg.replace('[','').replace(']','').split(',')
            vals[name]=beta(vals[a],vals[b]);continue
        if func=='read' and arg[0]=='[':
            _,w,c=arg.replace('[','').replace(']','').split(',')
            assert _=='nilp'
            vals[name]=sel(vals[w],vals[c]);continue
        i,j=arg.split(',')
        if func=='braid':
            vals[name]=turn(vals[i],vals[j]);continue
        if func=='read':
            assert j=='0'
            vals[name]=vals[i]
        elif func=='other':vals[name]=add(vals[i],vals[j])
        else:
            assert func=='turn';vals[name]=turn(vals[i],vals[j])
        if name=='nilp':continue
        pc=int(name[1:]);kind,d,u,*rest=spec['ops'][pc-1]
        assert name=='v'+str(pc) and d>=spec['boot'] and d not in [u]+rest
        u0,v0=vals[now[u]],vals[now[d]]
        rhs=turn(u0,v0) if kind=='T' else add(v0,u0 if kind=='X'else sel(vals[now[rest[1]]],beta(u0,vals[now[rest[0]]])))
        assert vals[name]==rhs
        now[d]=name
        if pc==spec['phases']['First rollback']:
            assert all(vals[k]==const(0)for k in now[spec['base']:])
        if spec['phases']['First rollback']<pc<=spec['phases']['Retract read']:
            assert all(s in [1,2] or s>=spec['boot']for s in [u]+rest)
        for k,indices in taps.get(pc,[]):
            if k in wanted:
                have=[vals[now[t]]for t in indices]
                assert (have[0]if len(have)==1 else have)==wanted[k],k
    assert now==spec['trail'][-len(now):]
    assert all(vals[a]==vals[b]for a,b in zip(now,names0))
    print(file,len(rows),'active words, decoded and fully reversed',digest)
    return digest
if __name__=='__main__':
    for label,mode in [('Frame','clean'),('Loss','damage')]:
        assert verify(label+'E',mode,[1,2,4,8,16,32])==verify(label+'U',mode,[14,13,11,7,16,32])
