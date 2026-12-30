"""Independent checks of original native receipts, fibre traces and the common carrier."""
from collections import Counter
from pathlib import Path
from itertools import product
import csv,json,sys,importlib.util
here=Path(__file__).resolve().parent
d=here.parent/'evidence'
spec=importlib.util.spec_from_file_location("glue",here.parents[1]/"blueprint-port/glue.py")
glue=importlib.util.module_from_spec(spec)
spec.loader.exec_module(glue)
def data(name):
    return list(map(json.loads,(d/name).read_text().splitlines()))
def action(n,word):
    good=[]
    for start in range(1,1<<n):
        u=start
        for a in word:
            if sum(((a>>i)&1)*((u>>(i^1))&1) for i in range(n))%2==0:
                u=0
                break
            u^=a
        if u:
            good.append((start,u))
    assert good
    shifts={x^y for x,y in good}
    assert len(shifts)==1
    return sum(1<<x for x,y in good),shifts.pop()

def check():
    rows=data('wire.jsonl')
    words=json.loads((here/'starts.json').read_text())
    assert len(rows)==16
    for t in range(8):
        push=rows[t]
        pop=rows[15-t]
        for w,i,j,k,h in zip(words,push['inputs'],push['rows'],pop['inputs'],pop['rows']):
            assert i[2]==w[t] and k==[*j[:2],0] and h[:3]==i
            assert tuple(j[3:5])==action(4,w[:t+1])
            assert tuple(h[3:5])==action(4,w[:t])
        assert push['rows'][-1][-1]==0
    assert [r[1] for r in rows[7]['rows'][:3]]==[0,1075199,1048576]
    raw=list(csv.reader((d/'factor.csv').open()))
    f={(int(n),int(t)):int(m) for tag,n,t,_,m,*tail in raw if tag=='layer'}
    sc=list(csv.DictReader((d/'scaling.csv').open()))
    for r in sc:
        n,t=int(r['rank']),int(r['t'])
        assert t==0 or int(r['max_fibre'])==f[n,t]
    for tag,n,t,x,y,j,s in (r for r in raw if r[0]=='replay'):
        assert action(int(n),list(map(int,s.split())))==(1<<int(x),int(x)^int(y))
    six=data('six.jsonl')
    for j,row in zip([0,8431430270976,16862860541951],[0,1,3]):
        s=next(r[-1] for r in raw if r[0]=='replay' and r[1]=='6' and int(r[5])==j)
        w=list(map(int,s.split()))
        z=six[0]['rows'][row]
        assert z[2]==w[-1] and tuple(z[3:5])==action(6,w[:-1])
    print('Literal partial actions agree at every native cut, including the rank-six prefix samples')
    vals=json.load((d/'Join.json').open())['payload']['result']
    assert vals['all_satisfied'] and len(vals['judgments'])==13
    u=vals['values']
    for i,(a,b,c) in enumerate(product(range(2),repeat=3)):
        assert (a,b,c)==tuple(u[k][i] for k in ['L','R','K'])
        assert u['accept'][i]==(a^b==c)
        assert u['impossible'][i]==0 and u['repaired'][i]==(a==c!=b)
    # Three compatible pair counts, with no joint extension. Price the repair.
    count=0
    for signs in product(range(2),repeat=3):
        tables={():Counter({():2})}
        for i in range(3):
            tables[i,]=Counter({(0,):1,(1,):1})
        for pair,p in zip([(0,1),(1,2),(0,2)],signs):
            tables[pair]=Counter({(0,p):1,(1,p^1):1})
        assert glue.validate(tables,3,2)==2
        result=glue.reconstruct(tables,3,2)
        assert (result is None)==bool(sum(signs)%2)
        count+=int(result is None)
    assert count==4
    print('All 8 pair alignments locally consistent at total 2, exactly 4 global populations and 4 obstructions')
    for r in data('product.jsonl'):
        k={'plane':2,'four':1075200,'six':16862860541952}[r['label']]
        if r['strategy']=='independent':
            k*=k
        assert int(r['slots'])==k*47278194688 and r['bits']==(k*47278194688-1).bit_length()
        assert r['after35']==[(k*x-1).bit_length() for x in [35299262464,94472503296]]
    print('All six products with the 36-bit fixture checked, including bound propagation')
    for mode,sel in [('append',rows[:8]),('undo',rows[8:])]:
        print(mode,sum(r['products'] for r in sel),'change',sum(r['xor'] for r in sel),'other')
if __name__=='__main__':
    assert __debug__
    check()
