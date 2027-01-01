"""Read native atoms, derive the equations again over sets and invert the test.
No imports of the construction or its evaluator."""
from itertools import combinations
from pathlib import Path
import json,re,ast
assert __debug__
data=json.loads(Path('data/programs.json').read_text());reports={}
for label,c in data.items():
    src=Path('native/Yes'+label+'.obl').read_text().splitlines()
    table=ast.literal_eval(src[2].split(' = ')[1]);n=c['n']
    E=list(combinations(range(n),2));m=len(E)
    physical={'p'+str(i):{i}for i in range(len(table))}
    def expand(s):
        if s in physical:return physical[s]
        assert s.startswith('other(')
        l,r=s[6:-1].rsplit(',',1)
        return expand(l)^expand(r)
    for line in src:
        if re.match('h[0-9]+ = ',line):
            l,r=line.split(' = ');physical[l]=expand(r)
    def parity(i,j):
        return sum(table[a][b]for a in physical['h'+str(i)]for b in physical['h'+str(j)])%2
    actual={ij for ij in E if parity(*ij)}
    truth={e for e in E if c['start'][e[0]]>>e[1]&1}
    assert actual==truth
    terms={'h'+str(i):{i}for i in range(n)}
    use={};guards=[]
    for line in src:
        if line.startswith('read '):
            assert line.startswith('read verdict = [compare(')
            a='out';b=line.split('[compare(')[1][:-2];kind='compare'
        elif re.match('[az][0-9]+ = ',line):
            a,e=line.split(' = ');kind,b=e[:-1].split('(')
            assert kind in ['produce','other']
        else:continue
        l,r=b.split(',');use[a]=[l,r];left=terms[l];right=terms[r]
        terms[a]=left^right
        if kind=='other':continue
        e=set()
        for i in left:
            for j in right:
                if i!=j:e.symmetric_difference_update([tuple(sorted((i,j)))])
        assert len(truth&e)%2
        guards.append(e)
    assert len(guards)==m and c['rows']==[sum(1<<E.index(x)for x in row)for row in guards]
    visit=['out']
    for x in visit:
        for y in use.get(x,[]):
            if y not in visit:visit.append(y)
    assert set(visit)==set(terms)
    # Simultaneously row-reduce the identity and the reconstructed equations.
    L=[x.copy() for x in guards];R=[{i}for i in range(m)]
    for i,pair in enumerate(E):
        j=next(j for j in range(i,m)if pair in L[j])
        for a in [L,R]:a[i],a[j]=a[j],a[i]
        for j in range(m):
            if i!=j and pair in L[j]:L[j]^=L[i];R[j]^=R[i]
    assert all(X=={e}for e,X in zip(E,L))
    witnesses=[]
    for i in range(m):
        candidate=truth^{e for e,col in zip(E,R)if i in col}
        assert [j for j,u in enumerate(guards)if not len(u&candidate)%2]==[i]
        witnesses.append(sum(1<<E.index(e) for e in candidate))
    reports[label]=witnesses
print('independent native parse',len(reports),'circuits, omission witnesses',sum(map(len,reports.values())))
Path('data/inverse.json').write_text(json.dumps(reports,separators=(',',':'))+'\n')
