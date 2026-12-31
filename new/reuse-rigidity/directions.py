from audit import *
def panels(n,q):
    triples=list(allowed(n).values())
    vals=[i for i in range(1,(1<<n)-1) if 2<=i.bit_count()<=n//2]
    def diff(x,g):return any((x>>i^x>>g[0])&1 for i in g[1:])
    cover={x:sum(1<<k for k,g in enumerate(triples) if diff(x,g[:3]) and diff(x,g[3:])) for x in vals}
    def sub(old,classes,rem):
        if len(old)==q:
            if not rem:yield old
            return
        for y in vals:
            if old and y.bit_count()<old[-1].bit_count():continue
            if rem&cover[y]==0:continue
            if not all((z&y)==0 or (z&y)<(z&~y&-(z&~y) or 1<<n) for z in classes):continue
            new=[r for z in classes for r in (z&y,z&~y) if r]
            yield from sub(old+[y],new,rem&~cover[y])
    yield from sub([],[(1<<n)-1],(1<<len(triples))-1)

def blocked(n,q,root):
    import subprocess
    samples=list(panels(n,q))
    p=subprocess.run([root/'directions',str(n),root/f'r{n}'],
        input=''.join(' '.join(map(str,l+[0]*(5-q)))+'\n' for l in samples),text=True,capture_output=True,check=True)
    ds=[int(s.split()[-1]) for s in p.stdout.splitlines()]
    assert len(ds)==len(samples)
    return list(zip(samples,ds))

def report(root):
    import subprocess
    answer={}
    for n,winner in [(6,[7,11]),(7,[3,13,22]),(8,[7,56,75,89]),(9,[7,25,97,385,170])]:
        p=subprocess.run([root/'directions',str(n),root/f'r{n}'],input=' '.join(map(str,winner+[0]*(5-len(winner))))+'\n',text=True,capture_output=True,check=True)
        assert p.stdout.split()[-1]=='0'
        levels=[]
        for q in range(1,len(winner)):
            fails=blocked(n,q,root)
            for queries,d in fails:
                assert d and panel(n,d) and all(not any(residual(unpack(n,d),v)) for v in queries)
            levels.append(fails)
        print(n,'arbitrary selectors',winner,'smaller K33-cover candidates rejected by full forms',list(map(len,levels)))
        answer[n]=dict(winner=winner,failures=levels)
    put('directions',answer)
if __name__=='__main__':report(Path(sys.argv[1]))
