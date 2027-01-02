"""Assign proofs without double counting. Recompute every full support and correction."""
import csv,json,ast
from pathlib import Path
from collections import Counter
import sys
sys.path.insert(0,str(Path.cwd()))
from core import D,target,present,support,cell,dump
def read(f):return json.loads(Path(f).read_text())
def rows(f):return [{k:int(v)for k,v in r.items()} for r in csv.DictReader(open(f))]
C={r['id']:r for r in read('core.json')}
R={r['id']:r for r in rows('rect.csv')}
one=rows('one/check.csv')
two=rows('two/peel.csv')
assert set(C)==set(R)=={i for i,d in enumerate(D)if d['test']=='unresolved'}
assert [r['solutions']for r in one]==[0]*7+[8,0]
assert [r['third']for r in two]==[0]*6
def proof(i,d):
    a=d['singles'];b=d['coupled']
    if i not in C:return 'Prior','../rigid30/Profiles.md',d['test']
    if R[i]['first']:return 'Rectangle','First.md','s = '+str(R[i]['first'])
    if len(b)==2:return 'Two pairs','two/README.md','delete the singleton'
    if len(b)==1:
        if not any(a):
            assert i in (35,36)
            return 'Crossing','Crossing.md','§1, '+('convert to 3'if i==35 else 'off-diagonal anchor')
        end=(40 if not b[0] else (41 if b[0]<4 else 38+b[0]) if 4 in a else (37 if b[0]<4 else 34+b[0]))
        assert 37<=end<=43
        return 'One pair','Family.md','endpoint '+str(end)
    if i in [0,2,5,7]:return 'Planes','single/README.md','§1'
    if i in [9,11,21]:return 'Local','single/README.md','§3'if i==9 else '§§4–6'
    assert i==3
    return 'Crossing','Crossing.md','§§2–5, vertical singleton'
def main():
    out=[];fields=['id','singles','pairs','occupied','method','source','step']
    for i,d in enumerate(D):
        tag,file,step=proof(i,d)
        assert Path(file).exists()
        s=support(d)
        A=Counter(present(d));assert set(A)==set(j for j,w in enumerate(s)if w!='.')
        assert len(A)==d['attained']and sum(A.values())==7776
        if i in C:
            assert C[i]['words']==R[i]['occupied']==len(A)
            assert sum(k for x,y,k in C[i]['hits'])==len(A)
            assert all(x^y==4 and s[x]!=s[y] and '.' not in [s[x],s[y]]for x,y,k in C[i]['hits'])
        out.append([i,''.join(map(str,d['singles'])),''.join(map(str,d['coupled'])),len(A),tag,file,step])
    assert Counter(r[4]for r in out)==dict(Prior=15,Rectangle=63,Crossing=3,Planes=4,Local=3,**{'Two pairs':15,'One pair':22})
    t=','.join(fields)+'\n'+''.join(','.join(map(str,x[:-1]))+',"'+x[-1]+'"\n' for x in out)
    p=Path('routes.csv')
    if '--write'in sys.argv:p.write_text(t)
    assert p.read_text()==t
    print('methods',sorted(Counter(r[4]for r in out).items()))
    print('words, conflicts, batches',sum(r['words']for r in C.values()),sum(r['conflicts']for r in C.values()),sum(len(r['hits'])for r in C.values()))
    print('rank-eight extensions tested',sum(r['extensions']for r in one[:7]))
    print('rank-ten third-step survivors',sum(r['third']for r in two))
    print('charge',sum(x['count']for k,x in prices().items()if k not in ('outputs','raw')))
    return out
def prices():
    log=Path('../fives26/native/symbolic.log').read_text().splitlines()
    return {s.split()[0]:ast.literal_eval(s[s.index('{'):])for s in log if '{'in s}
if __name__=='__main__':main()
