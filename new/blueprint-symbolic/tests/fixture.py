"""Test-only, after synthesis. Exhaustive labelled observations, never compilation input."""
import subprocess as sp,sys,os,json,tempfile,hashlib,itertools
from pathlib import Path
s=Path(__file__).resolve().parents[1]
out=Path(os.getenv('DEST',s));old=s.parent/'blueprint-derive'
sys.path.insert(0,str(s/'compiler'))
from domain import *
A=json.loads((Path(os.getenv('GUARD',s/'guard/run'))/'export.json').read_text())
H=A['AXES'];p=A['P'];g=A['GRAM']
assert g==[[int(i!=j) for j in range(5)] for i in range(5)] and not p[-1]
L=Language(p[:4],[2]*4,[4])
def letters(w):return tuple('ABCDE'.index(i) if i!='E' else -1 for i in w)
def raw(w):return L.scan(letters(w))
def legal(w):return L.apply(raw(w),(0,0,0,0),0)
def grade(w):
    x=128
    for j in letters(w):
        if j>=0:x^=H[j]
    return x
def panel(w):
    z=raw(w);a,b,c,d=map(lambda i:int(i==2),z.f)
    return [int(bool(z.marks)),b^d,c^z.sign,a^b^c]
bad,good='AACBEBC','CDDCE'
assert grade(bad)==grade(good) and panel(bad)==panel(good)==[1]*4 and legal(bad) is None and legal(good)
print('Pre-projection test',bad,'denied,',good,'accepted. Both (128,1111).')
V=json.loads((old/'evidence/atlas.json').read_text())['rows']
ids={r['h']:i for i,r in enumerate(V)}
words=[r['h'] for r in V if r['p']!=None]
F=sorted({w[i:j] for w in words for i in range(len(w)+1) for j in range(i,len(w)+1)})
factors=F+['EE','AAAA','AE','AAAAEEEE']
signed=set();unsigned=set();domains=set();checks=0;decs=0;pair=0;by={}
sig={}
for w in factors:
    x=raw(w);z=L.normalized(x)
    fold=L.empty
    for a in letters(w):fold=L.joined(fold,L.letter(a))
    assert fold==z
    assert bool(z)==bool(w in F)
    sig[w]=z
    sk=None if z is None else (z.f,z.w,z.marks)
    unsigned.add(sk);signed.add(z)
    dom=[]
    for h in ids:
        c,e,p=legal(h)
        actual=L.apply(x,c,e);decs+=1
        assert bool(actual)==(h+w in ids)
        if actual:
            checks+=1
            d,u,t=actual
            assert (d,u,t^p)==legal(h+w)
            dom.append(h)
    domains.add(tuple(dom))
    if z:
        key=z.f,len(z.marks)
        descriptor=key,tuple(dom),z.sign
        assert by.setdefault(descriptor,z)==z
assert (len(F),decs,checks,len(unsigned),len(signed),len(domains))==(820,190344,1745,328,453,114)
print('Factors',len(F),'context tests',decs,'live',checks,'legal',len(unsigned),'signed',len(signed),'domains',len(domains))
for d in {0,1}:
    reps={}
    def key(z):
        if z is None:return None
        return (z.f,z.w,z.marks,z.sign*d)
    for w in F:reps.setdefault(key(sig[w]),w)
    reps[None]='EE'
    # Independent direct-scan reference, never a lookup in the production code.
    n=live=0
    for a,b in product(reps.values(),repeat=2):
        x,y=sig[a],sig[b]
        z=merge(x,y,L.blocks)
        if z:
            assert max(z.f)>2 or z==raw(a+b)
            t=L.normalized(z)
            assert bool(t)==(a+b in sig and sig[a+b] is not None)
            live+=bool(t)
        else:assert sig.get(a+b) is None
        n+=1
    assert live==[2741,3707][d]
    print(['Unsigned','Signed'][d],'all pairs',n,'productive',live)
for a,b in itertools.combinations(F,2):
    x,y=sig[a],sig[b]
    if (x.f,len(x.marks))!=(y.f,len(y.marks)):continue
    for sign in (False,True):
        test=L.distinguish(x,y,sign)
        same=(x.w,x.marks,x.sign*sign)==(y.w,y.marks,y.sign*sign)
        assert (test is None)==same
    pair+=1
print('All equal-histogram pairs',pair,'checked in both modes')
def go():
    with tempfile.TemporaryDirectory() as d:
        binary=Path(d)/'service'
        sp.run(['rustc','--edition=2021','-O','-Dwarnings','-C','overflow-checks=yes',out/'generated/service.rs','-o',binary],check=True)
        def run(lines):
            c=sp.run([binary],input=('\n'.join(lines)+'\n').encode(),capture_output=True)
            if c.returncode:raise ValueError(c.stderr)
            print(c.stderr.decode().strip())
            return list(map(json.loads,c.stdout.splitlines()))
        offers={};population=set()
        for tag in 'EU':
            rows=run([f'{tag} ? {h}' for h in ids])
            assert len(rows)==len(ids)
            for h,(x,r,m,b,e) in zip(ids,rows):
                assert (x,m,b,e)==(grade(h),sum(int(h+j in ids)<<i for i,j in enumerate('ABCDE')),raw(h).sign,int('E'in h))
                assert offers.setdefault(h,[x,r])==[x,r]
                population.add((x,r))
        assert len(population)==231 and max(r for g,r in population)==58
        expected=json.loads((s/'pins/algorithm-derived-controller-replay.json').read_text())['rankExamples']
        for k,h in expected:assert k==':'.join(map(str,offers[h]))
        print('Both rosters × 1155 actual offers, 230 admitted, 925 denied, 231 inverse keys. Rank examples',expected)
        tests=[json.loads(l) for l in (old/'evidence/tableFree.jsonl').read_text().splitlines()]
        traces=run([' '.join(map(str,v)) for v,_ in tests])
        assert len(traces)==len(tests)==704
        late=defaultdict(set);count=0
        for (job,oldRow),t in zip(tests,traces):
            tag,mask,a,b,h=job
            assert t[:4]==oldRow[:4] and t[6]==oldRow[6]
            for i in [4,5]:
                assert len(t[i])==9
                for j,(x,y) in enumerate(zip(t[i],oldRow[i])):
                    l=j if i==4 else 9-j
                    r=j+1 if i==4 else 8-j
                    y[7]=offers[h[:l]][1];y[10]=offers[h[:r]][1]
                    assert x==y
                    count+=1
            for j in range(10):
                v=[x.copy() for x in t[3]]
                if j:v[7]=t[4][j-1][8:10]
                if j==9:v[7][1]^=a;v[9][1]^=b
                late[tag,tuple(map(tuple,v))].add((h[:j],mask))
        assert max(map(len,late.values()))==103
        data=json.dumps([offers,traces],separators=(',',':')).encode()
        (out/'evidence/addresses.json').write_text(json.dumps(offers,separators=(',',':'))+'\n')
        print('Old events under rank relabelling',count,'joint price',max(map(len,late.values())),'digest',hashlib.sha256(data).hexdigest())
go()
