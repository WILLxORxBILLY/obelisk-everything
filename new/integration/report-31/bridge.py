"""Exact structural lowering of the coordinated core source. No truth values changed."""
from pathlib import Path
import hashlib,re,json,sys,os,subprocess,tempfile
from collections import Counter
from itertools import combinations
root=Path('inputs/concordance')
def digest(t):return hashlib.sha256(t.encode()).hexdigest()
def save(fn,value):
    p=Path(fn)
    if '--write' in sys.argv:p.write_text(value)
    assert p.read_text()==value,p
def write(name,d):save('data/'+name+'.json',json.dumps(d,sort_keys=True,indent=1)+'\n')
def flip(row):
    a,b=row.split(' ',1)
    return ('prove ' if a=='refute' else 'refute ')+b
def run(name,src,allind=False):
    lines=src.splitlines()
    at=[i for i,t in enumerate(lines)if t.startswith(('prove ','refute '))]
    with tempfile.TemporaryDirectory() as d:
        p=Path(d,'Fixture.obl')
        def go(txt,bad):
            p.write_text(txt)
            a=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True,text=True)
            assert a.returncode==(2 if bad else 0),(a.stderr[:280],a.stdout[-140:])
            data=json.loads(a.stdout)['payload']
            assert data['input']['source_sha256']==digest(txt)
            t=data['result']['judgments']
            assert len(t)==len(at) and [i for i,v in enumerate(t)if not v['satisfied']]==bad
            return data['result']
        out=go(src,[])
        rows=lines.copy()
        for r in at:rows[r]=flip(lines[r])
        go('\n'.join(rows)+'\n',list(range(len(at))))
        tests=list(range(len(at))) if allind else sorted({0,len(at)//2,len(at)-1})
        for j in tests:
            rows=lines.copy();rows[at[j]]=flip(rows[at[j]])
            go('\n'.join(rows)+'\n',[j])
    print(name,'judgments',len(at),'reversed',len(at),'isolated',len(tests),flush=True)
    info=dict(sha256=digest(src),total=len(at),isolated=tests,heads=Counter(t['head']for t in out['judgments']))
    return out,info
def main():
    inp=(root/'Concordance.obl').read_text()
    head,*parts=re.split(r'(?=^model )',inp,flags=re.M)
    assert len(parts)==4
    parts[0]=head+parts[0]
    parts.append((root/'PortConcordance.obl').read_text())
    # The historical engine requires a single model and explicit family syntax.
    parts[1]=parts[1].replace('derive(lp,','derive([lp],').replace('perp(lp)','perp([lp])')
    def fold(m):
        v=m[1].split(',')
        w=v[0]
        for b in v[1:]:w='enact('+w+','+b+')'
        return w
    parts[2]=re.sub(r'enact\((g[0-9](?:,g[0-9])+)\)',fold,parts[2])
    parts[2]=re.sub(r'word (com\d+) = enact\((w\d+),(w\d+),(.+)\)',r'word \1 = enact(enact(\2,\3),\4)',parts[2])
    # Four arguments in each commutator are now three. Keep ordered factors.
    vals=[];led={}
    for p in parts:
        name=re.search(r'^model (\w+)',p,re.M)[1]
        if name not in ('Derived_ports',):save('lowered/'+name+'.obl',p)
        out,led[name]=run(name,p)
        vals.append(out['values'])
    assert sum(m['total'] for m in led.values())==2959
    X=[sum(vals[0]['r'+str(k)][i]<<k for k in range(8))for i in range(10)]
    words=[sum(((x&g).bit_count()%2)<<i for i,x in enumerate(X))for g in range(256)]
    Q=[z.bit_count()//2%2 for z in words]
    dot=lambda a,b:(a&b).bit_count()%2
    J=[sum(dot(words[1<<i],words[1<<j])<<j for j in range(8))for i in range(8)]
    assert [vals[2]['sq'+str(i)][0]for i in range(256)]==Q
    for i,j in combinations(range(8),2):
        assert vals[2][f'sig{i}{j}']==[J[i]>>j&1]
    for a in range(256):
        p=vals[3]['p'+str(a)]
        assert (1<<p['id'] if p['kind']=='port' else p['coord'])==a
    # Literal ordered words to the rephased original section.
    def vec(g):
        w=vals[2]['w'+str(g)]
        return int(w['x'],2),int(w['z'],2),w['phase']
    def mul(a,b):
        x,z,p=a;y,w,q=b
        return x^y,z^w,(p+q+2*dot(z,y))%4
    def prod(g):
        y=(0,0,0)
        for i in range(8):
            if g>>i&1:y=mul(y,vec(1<<i))
        return y
    v=[prod(g)for g in range(256)]
    gauge=[(v[g][2]-vec(g)[2])%4 for g in range(256)]
    for g in range(256):
        assert gauge[g] in (0,2) and vec(g)[:2]==v[g][:2]
        for h in range(256):
            eta=dot(g,h)^sum(dot(m&((1<<i)-1),h)for i,m in enumerate(J)if g>>i&1)%2
            a,b,c=mul(v[g],v[h]);x,y,z=v[g^h]
            assert (a,b)==(x,y) and (c-z)%4==2*eta
    write('source',dict(X=X,J=J,word=words,Q=Q,gauge=[x//2 for x in gauge],ledger=led))
if __name__=='__main__':main()
