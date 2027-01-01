"""All shifts modulo free affine recoding, in charts 0, 1, 2."""
from pathlib import Path
import sys, json, itertools, subprocess, collections, hashlib, tempfile, os
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import synth
from synth import rank, bits, Os, unit, matrices, monos
source=here.parent/'rows.json'
d=json.loads(source.read_text())
assert d==synth.data
S=d['states']
assert [x['id']for x in S]==list(range(85))
O=[x['o']for x in S]
base=next(c for c in itertools.combinations(sorted(set(O)),5)if rank([16+x for x in c])==5)
free=sorted(set(O)-set(base))
def entry(k):
    return [sum(((k>>(5*(3-j)+r))&1)<<j for j in range(4))for r in range(5)]
assert list(base)==[0,1,3,4,9] and free==[6,7,12,13,15]
assert max(collections.Counter(O).values())==15
def calculate(j,k,aff=None):
    shift=dict(zip(free,entry(k)))
    if aff:
        shift={o:shift.get(o,0)^synth.name(16+o,aff) for o in set(O)}
    z=[x['z'][j]^shift.get(x['o'],0)for x in S]
    R=matrices(z)
    X=Os+bits(z,4)
    assert rank([unit]+X)==9
    q=rank(monos(X,2)+sum(R,[]))-9
    m=rank([unit]+[x^y for row in R[:4]for x,y in zip(row,R[4])])-1
    return q,m
def run(tool,j):
    rows=[free]+[[x['o'],x['z'][j],x['done'],x['sign'],*x['next']]for x in S]
    out=subprocess.check_output([tool],input=''.join(' '.join(map(str,row))+'\n' for row in rows).encode())
    assert len(out)==2<<20
    hist=collections.Counter(zip(out[::2],out[1::2]))
    q0=min(x for x,y in hist)
    m0=min(y for x,y in hist)
    t0=min(x+y for x,y in hist)
    sums=collections.Counter()
    for (q,m),count in hist.items():sums[q+m]+=count
    assert sum(hist.values())==sum(sums.values())==1<<20
    assert q0+m0==t0
    bestQ=[]
    bestM=[]
    joint=[]
    first={}
    for k,(q,m)in enumerate(zip(out[::2],out[1::2])):
        first.setdefault((q,m),k)
        if q==q0:bestQ.append(k)
        if m==m0:bestM.append(k)
        if q+m==t0:joint.append(k)
        if j==2:
            assert (m==m0)==(not ((k&590418).bit_count()%2 or (k&131204).bit_count()%2))
    assert joint==sorted(set(bestQ).intersection(bestM))
    if j<2:
        assert (q0,m0,len(bestQ),len(bestM),joint)==(42,14,22,12,[851977,851993])
    else:
        assert (q0,m0,len(bestQ),len(bestM),joint)==(46,24,1,262144,[0])
        assert (entry(590418),entry(131204))==([0,13,0,0,13],[0,0,13,0,0])
    tests={0,315817,1048575,*first.values(),*joint,*bestQ}
    if j<2:tests.update(bestM)
    for k in sorted(tests):
        assert calculate(j,k)==tuple(out[2*k:2*k+2])
    for k in joint:
        assert calculate(j,k,[31,17,12,23])==(q0,m0)
    print('Chart',j,'shifts',sum(hist.values()),'occupied pairs',len(hist),'direct checks',len(tests),
          'plus affine checks',len(joint))
    print('State',q0,len(bestQ),'mixed',m0,len(bestM),'sum',t0,len(joint))
    print('Joint shifts',[entry(k)for k in joint])
    print('Total distribution',sorted(sums.items()))
    print('SHA256 of rank pairs',hashlib.sha256(out).hexdigest())
    return dict(chart=j,minimum=[q0,m0,t0],counts=[len(bestQ),len(bestM),len(joint)],
                joint=[entry(k)for k in joint],stateKeys=bestQ,
                mixedKeys=bestM if j<2 else dict(zeroParityMasks=[590418,131204]),
                pairs=[[q,m,n,first[q,m]] for (q,m),n in sorted(hist.items())],
                sums=sorted(sums.items()),sha256=hashlib.sha256(out).hexdigest())

if __name__=='__main__':
    print('o basis',list(base),'shift positions',free)
    with tempfile.TemporaryDirectory()as tmp:
        tool=Path(tmp)/'rank'
        subprocess.run([os.environ.get('CXX','g++'),'-O3','-std=c++17','-Wall','-Wextra','-Werror',here/'sweep.cpp','-o',tool],check=True)
        ans=[run(tool,j)for j in range(3)]
    assert [p[:3]for p in ans[0]['pairs']]==[p[:3]for p in ans[1]['pairs']]
    result=dict(basis=base,free=free,charts=ans)
    payload=json.dumps(result,indent=1,sort_keys=True)+'\n'
    path=here/'sweep.json'
    if '--write' in sys.argv:path.write_text(payload)
    assert path.read_text()==payload
    print('PASS all 3145728 normalized shifts and 3 x 2^40 full shifts by affine invariance')
