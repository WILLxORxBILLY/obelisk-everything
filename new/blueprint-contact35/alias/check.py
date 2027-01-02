"""Run with OBL set to the original interpreter. No third-party modules."""
import hashlib, itertools, json, os, re, subprocess, tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
def run(filename):
    original=(here/filename).read_text()
    def execute(path,src,fail):
        path.write_text(src)
        p=subprocess.run([os.environ['OBL'],'run',path],capture_output=True)
        if isinstance(fail,str):
            assert p.returncode and fail in p.stderr.decode(),p.stderr
            return
        assert p.returncode==(0 if not fail else 2),(filename,p.stderr)
        v=json.loads(p.stdout)['payload']
        assert v['input']['source_sha256']==hashlib.sha256(src.encode()).hexdigest()
        r=v['result']
        assert [x['index'] for x in r['judgments'] if not x['satisfied']]==fail
        return r
    with tempfile.TemporaryDirectory() as tmp:
        q=Path(tmp)/filename
        ok=execute(q,original,[])
        mutations=list(re.finditer(r'^(prove|refute)\b',original,re.M))
        assert len(mutations)==len(ok['judgments'])>0
        for i,t in enumerate(mutations):
            mutant=original[:t.start()]+('prove' if t[0]=='refute' else 'refute')+original[t.end():]
            assert execute(q,mutant,[i])['values']==ok['values']
        print(filename,len(mutations),'isolated verdict inversions')
        if filename=='SameCut.obl':
            for expr,why in [('compare(ab,p0)','got Graph('),('turn(genuine,p1,ab)','graph turn requires original boundary Port'),('line(genuine,p1)','generated profiles are not boundary ports')]:
                execute(q,original+'bad = '+expr+'\n',why)
            print('Graph read, Profile actor cast and Profile endpoint cast all rejected')
    return ok
def evolve(G,a,t):
    # Independently build the new Gram matrix by changing one vector.
    ans=[]
    for i,ri in enumerate(G):
        if i==t:ri^=G[a]
        ans.append(ri^(((ri>>a)&1)<<t))
    return ans
def census(n):
    pairs=list(itertools.combinations(range(n),2))
    counts=[0,0,0,0]
    for m in range(1<<len(pairs)):
        G=[0]*n
        for k,(i,j) in enumerate(pairs):
            if m>>k&1:G[i]|=1<<j;G[j]|=1<<i
        turns=[(i,j) for i in range(n) for j in range(n) if G[i]>>j&1]
        data={p:evolve(G,*p) for p in turns}
        for (i,j),(u,v) in itertools.combinations(turns,2):
            zero=G[i]==1<<j and G[u]==1<<v
            twin=j==v and G[i]==G[u]
            edge=j!=v and G[i]==G[u]==((1<<j)|(1<<v))
            same=data[i,j]==data[u,v]
            assert same==(zero or twin or edge),(G,i,j,u,v)
            counts[0]+=1
            if same:counts[1 if zero else 2 if twin else 3]+=1
    print('n',n,'graphs',1<<len(pairs),'pairs, zero, nonzero twin, swapped centre',counts)
def main():
    assert __debug__
    for bank,D in [('SameCut',[22,41,73,134,97,146,148,104]),('SameCutU',[230,217,185,118,110,157,155,103])]:
        turns={(i,j):tuple(evolve(D,i,j)) for i in range(8) for j in range(8) if D[i]>>j&1}
        assert len(set(turns.values()))==len(turns) and tuple(D) not in turns.values()
        print(bank,'original ordered hits uniquely visible in Graph',len(turns))
        G=[r|((r&1)<<8) for r in D]+D[:1]
        r=run(bank+'.obl');v=r['values']
        assert r['judgments'][2]['evidence']['reason']=='permission_mismatch'
        assert v['ab']==v['ac'] and v['ab']['adjacency']==evolve(G,0,1)!=G
        assert v['genuine']==v['clone']==v['pc']==v['pg']
        assert v['rg']==v['rc']==v['resetA']==v['resetB']
        assert v['prior']==v['rg'] and v['usedA']==v['cReturnA'] and v['usedB']==v['cNow']
        assert v['rg']['answers']==[(G[1]>>i)&1 for i in range(9)]
        assert v['cReturnA']==v['cReturnB'] and v['cReturnA']['item_representatives']==['p0','p8']
        assert v['name']==v['bitNow']==[1,0] and v['tagEcho']==[0,0]
        assert v['enabledNow']==v['hit']==[1,1]
        assert v['formula']['expr']=='read(0)'
        for j in ('undoB','undoC','endA','endB'):assert v[j]['adjacency']==G
        M=evolve(G,1,8);F=evolve(M,1,0)
        assert v['tagA']!=v['tagB'] and v['forkA']==v['forkB']
        for i,k in [(0,'A'),(8,'B')]:
            assert v['tag'+k]['adjacency']==evolve(M,i,1)
            assert v['drop'+k]['adjacency']==M
            assert v['fork'+k]['adjacency']==evolve(F,i,1)
        print('same hit',v['hit'],'distinct names',v['name'],'unilateral',v['bitNow'],'both marked',v['tagEcho'])
    v=run('Minimal.obl')['values']
    assert v['left']==v['right'] and v['leaf']==v['same']==v['silent']!=v['left']
    assert v['leftValue']==[1,0] and v['rightValue']==[0,1] and v['edge']==[1,1] and v['stale']==[0,0]
    for n in range(2,6):census(n)
if __name__=='__main__':main()
