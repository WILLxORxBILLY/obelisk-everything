"""Replay pinned Finite on every distinct reading. Never split a coarse fibre."""
import sys,os,json,subprocess,tempfile,hashlib,runpy
from itertools import product
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from data import D,support,target
L=runpy.run_path('../rigid30/profiles.py')['L']
cell=(0,5,13,12,14,10)
labels=(0,1,2,4,8,15)
def present(d):
    # Basis on the historical six positions. All rows are even functions.
    blocks=[]
    for t in d['singles']:
        rr=([0,0,0]if t==0 else [0,t,t]if t<=3 else [1,2,3])
        blocks.append([(2,s,r)for s,r in zip([1,2,3,0,0,0],[0,0,0]+rr)])
    for t in d['coupled']:
        l=L(t)
        blocks.append([(4,x^y,l[x])for x in labels for y in labels])
    for digits in product(*blocks):
        h=x=0
        for n,s,r in digits:x=x<<n|s;h^=r
        yield x*4+h
def coarse(x):return (x>>3)*4+x%4
def digest(s):return hashlib.sha256(s).hexdigest()
def dump(x):return json.dumps(x,separators=(',',':'),sort_keys=True)
def verify(tool):
    report=[];batches=words=0
    for i,d in enumerate(D):
        if d['test']!='unresolved':continue
        s=support(d);A=list(present(d))
        assert len(A)==6**5 and set(A)=={j for j,v in enumerate(s)if v!='.'}
        # Check local free affine lift and affine correction to actual cell 13.
        v=list(map(int,map(s.__getitem__,A)))
        dims=[6**k for k in range(4,-1,-1)]
        g=[[A[j*a]^A[0]for j in range(6)]for a in dims]
        q=[[v[j*a]^v[0]^(j==2)for j in range(6)]for a in dims]
        from functools import reduce
        from operator import xor
        assert all(reduce(xor,row)==0 for row in g+q)
        for j,x in enumerate(A):
            u=[(j//a)%6 for a in dims]
            assert reduce(xor,(c[k]for c,k in zip(g,u)),A[0])==x
            assert reduce(xor,(c[k]^(k==2)for c,k in zip(q,u)),v[0])==v[j]
        groups={}
        for x in sorted(set(A)):groups.setdefault(coarse(x),[]).append(x)
        n=(len(set(A))+503)//504
        parts=[[] for _ in range(n)]
        groups=sorted(groups.values(),key=lambda z:(len({s[x]for x in z}),len(z)),reverse=True)
        for w in groups:min(parts,key=len).extend(w)
        assert max(map(len,parts))<=512
        cases=[dict(records=list(map(coarse,w)),targets=[int(s[x])for x in w],
                    probes=[[x&1 for x in w],[x>>2&1 for x in w]]) for w in parts]
        def send(rows,*a):
            b=''.join(dump(x)+'\n'for x in rows).encode()
            raw=subprocess.check_output([tool,*a],input=b)
            assert raw==subprocess.check_output([tool,*a],input=b)
            return [json.loads(t)for t in raw.splitlines()],digest(raw)
        out,h=send(cases)
        jobs=[];expect=[];hits=[]
        for w,o in zip(parts,out,strict=True):
            a,b=o['current']['collision'];x,y=w[a],w[b];m=o['repair']
            assert x^y==4 and s[x]!=s[y]
            assert (m['minimum'],m['optimal_count'],m['probes'])==(1,1,[1])
            assert len(set(m['record_ids']))==len(w)
            jobs.append(dict(program=m['decoder'],ids=m['record_ids']))
            expect.append(dict(outputs=o['target_ids']))
            hits.append([x,y,len(w)])
        res,hh=send(jobs,'apply')
        assert res==expect
        words+=len(set(A));batches+=n
        report.append(dict(id=i,words=len(set(A)),conflicts=sum(len({s[x]for x in w})>1 for w in groups),
           offsets=g,origin=A[0],sign=v[0],correction=q,hits=hits,solver=h,apply=hh))
    assert len(report)==110
    path=Path('core.json');blob=dump(report)+'\n'
    if '--write'in sys.argv:path.write_text(blob)
    assert path.read_text()==blob
    print('PASS 110 profiles,',len(report)*7776,'presentations,',words,'distinct profile words,',batches,'solver graphs twice')
if __name__=='__main__':
    here=Path.cwd();src=here.parent/'dynamic23'/'finite'
    os.chdir(src);sys.path.insert(0,str(src))
    from original import build
    os.chdir(here)
    with tempfile.TemporaryDirectory()as tmp:verify(build(Path(tmp)))
