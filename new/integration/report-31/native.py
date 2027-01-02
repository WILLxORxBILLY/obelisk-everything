"""No prepared bank. Only native successes can enter subsequent generations."""
from pathlib import Path
import ast, os, sys, itertools, json, subprocess, tempfile, hashlib
from collections import Counter
write='--write' in sys.argv
J=json.loads(Path('data/source.json').read_text())['J']
assert J==list(ast.literal_eval(Path('inputs/Chart.txt').read_text().split('=')[1]))
E=[1<<i for i in range(8)]
def fmt(v):return '['+','.join(map(str,v))+']'
def names(S):return fmt('p'+str(x) for x in S)
def bil(x,y):return sum((m&y).bit_count() for i,m in enumerate(J) if x>>i&1)%2
def q(x):return (x.bit_count()+sum((m&x&((1<<i)-1)).bit_count() for i,m in enumerate(J) if x>>i&1))%2
def put(p,s):
    p=Path(p)
    if write:p.write_text(s)
    assert p.read_text()==s
def hx(s):return hashlib.sha256(s.encode()).hexdigest()
logs={}
def run(name,code,save=True):
    idx=[i for i,l in enumerate(code) if l.startswith(('prove ','refute '))]
    def check(txt,pos):
        with tempfile.TemporaryDirectory() as td:
            f=Path(td,'Panel.obl');f.write_text(txt)
            r=subprocess.run([os.environ['OBELISK'],'run',str(f)],capture_output=True,text=True)
            assert r.returncode==(0 if pos==-1 else 2),(name,r.stderr[:300],r.stdout[-300:])
            obj=json.loads(r.stdout)['payload']
            assert obj['input']['source_sha256']==hx(txt)
            j=obj['result']['judgments']
            assert len(j)==len(idx) and [t['index'] for t in j if not t['satisfied']]==([] if pos==-1 else [pos])
            return obj['result']
    src='\n'.join(code)+'\n'
    if save:put(name+'.obl',src)
    main=check(src,-1)
    for j,i in enumerate(idx):
        bad=code[:];a,b=bad[i].split(' ',1)
        bad[i]=('refute ' if a=='prove' else 'prove ')+b
        check('\n'.join(bad)+'\n',j)
    logs[name]=dict(sha=hx(src),count=len(idx),witnesses=[t['evidence']for t in main['judgments'] if t['mode']=='refute'])
    print(name,hx(src)[:12],len(idx),'judgments + individual reversals',flush=True)
    return main['values']
def main():
    chart=['model Bank {','port '+names(E),'compare = '+str([[bil(i,j) for j in E]for i in E]),'}']
    seen=set();parents={};A=E[:];sizes=[];jobs=[]
    while True:
        sizes.append(len(A))
        tests=[(a,b) for a,b in itertools.combinations(A,2) if (a,b) not in seen]
        jobs.append(len(tests))
        cols=run('Batch'+str(len(sizes)),chart+[f't{i} = produce(p{a},p{b})' for i,(a,b) in enumerate(tests)]+[
          'case axes = '+names(E),'read row = compare(p1,axes)','prove force(row,1,row,1)'],False)
        old=set(A);seen.update(tests)
        for i,(a,b) in enumerate(tests):
            z=cols['t'+str(i)]['coord']
            assert z==((a^b) if bil(a,b) else 0)
            if z and z not in old and z not in parents:
                parents[z]=(a,b);chart.append(f'p{z} = produce(p{a},p{b})')
        A=sorted(old|set(parents))
        if set(A)==old:break
    assert A==[x for x in range(256) if q(x)] and len(seen)==7140
    turns=fmt(f'turn(p{i})' for i in E)
    chart+=['case bank = '+names(A)]+[f'read b{a} = compare(p{a},bank)' for a in A]
    f=fmt('b'+str(i) for i in E)
    chart+=['classes = compile(bank,b1,'+turns+')','prove compile(bank,b1,'+turns+')',
        'refute reuse(bank,b1,'+turns+')','refute covers(b1,classes)',
        'prove covers('+f+',classes)','prove covers(classes,'+f+')','prove reversible(bank,'+f+',b1,'+turns+')']
    out=run('Generated',chart)
    assert len(set(out['classes']['class_of']))==120
    B={a:out[f'b{a}'] for a in A}
    for a in A:assert B[a]==[bil(a,b) for b in A]
    # Include all ordered raw pairs, independently of the arithmetic chart.
    cases=list(itertools.product(range(len(A)),repeat=2))
    dist=[sum(B[a][i]^B[a][j]for a in A) for i,j in cases]
    diff=[A[i]^A[j]for i,j in cases]
    hits=[sum((B[a][i]^B[a][j])<<k for k,a in enumerate(E)) for i,j in cases]
    assert len(set(zip(hits,diff)))==len(set(hits))==len(set(diff))==256
    assert all(d==(64-8*q(x) if x else 0) for d,x in zip(dist,diff))
    # Select a distinguishing future without supplying either a collision or a repair.
    targets=[x for x in sorted(set(diff)) if x!=0]
    z=next(t for t in targets if len(set(zip(dist,[x==t for x in diff])))>len(set(dist)))
    # First occurrence per computed row, only after checking all ordered pairs.
    reps=sorted(diff.index(j)for j in set(diff))
    pair=['model Paired { case '+str(len(reps))+' }']
    def add(k,col):listcol=list(col);pair.append('read '+k+' = '+fmt([listcol[i] for i in reps]))
    for k,a in enumerate(E):
        for pos,prefix in enumerate(['l','r']):add(prefix+str(k),(B[a][row[pos]]for row in cases))
        pair.append(f'read d{k} = other(l{k},r{k})')
    add('grade',diff);add('group',dist);add('same',(int(d==0) for d in dist))
    add('late',(int(x==z) for x in diff))
    add('charge',(int(d==56) for d in dist))
    rec=fmt('d'+str(i)for i in range(8))
    pair+=['refute covers(same,charge)','refute covers(group,late)','refute covers(group,grade)',
        'prove covers('+rec+',grade)','prove covers(grade,'+rec+')','prove derive('+rec+',late)',
        'prove force(group,56,late,"free")','prove force(same,1,late,0)','prove force(same,0,charge,"free")']
    run('Paired',pair)
    # Greedily delete redundant coordinates until minimal under inclusion.
    keep=list(range(8))
    def ok(K):return len(set(tuple(h>>j&1 for j in K)for h in set(hits)))==len(set(diff))
    for i in range(8):
        trial=[j for j in keep if j!=i]
        if ok(trial):keep=trial
    reduced=[diff.index(j)for j in sorted(set(diff))]
    terms=['model Repair { case '+str(len(reduced))+' }','read future = '+fmt(diff[i]for i in reduced)]
    for j in keep:terms.append('read g'+str(j)+' = '+fmt((hits[i]>>j)&1 for i in reduced))
    for j in [-1]+keep:
        terms.append(('prove' if j<0 else 'refute')+' covers('+fmt('g'+str(k) for k in keep if k!=j)+',future)')
    run('Repair',terms)
    req={k:len({x for x,d in zip(diff,dist) if d==k}) for k in sorted(set(dist))}
    assert sum(req.values())==256 and max(req.values())==135
    data=dict(ledger=logs,layers=sizes,jobs=jobs,parents=parents,roster=A,repair=keep,late=z,distances=dict(Counter(dist)),fibres=req)
    put('data/native.json',json.dumps(data,sort_keys=True,indent=1)+'\n')
    print('fibre sizes',req,'basis',keep,'total',sum(v['count'] for v in logs.values()))
if __name__=='__main__':main()
