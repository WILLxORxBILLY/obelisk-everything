"""Replay pinned joint sources unchanged first. Bridge Rust syntax limits
without patching the interpreter. Scalar chunk parities recover global parity."""
from pathlib import Path
import os,json,re,hashlib,tempfile,subprocess
from functools import reduce
def check(p,fail=''):
    t=p.read_bytes()
    a=subprocess.run([os.environ['B'],'run',str(p)],capture_output=True)
    if fail:
        assert a.returncode==2 and fail in a.stderr.decode(),a.stderr[:350]
        return 0
    assert a.returncode==0,(p,a.stderr[:400],a.stdout[:150])
    out=json.loads(a.stdout)['payload']
    assert out['input']['source_sha256']==hashlib.sha256(t).hexdigest()
    J=out['result']['judgments']
    assert len(J)==len(re.findall(rb'^(prove|refute) ',t,re.M)) and all(k['satisfied']for k in J)
    return len(J)
def run(tmp,name,source):
    p=tmp/(name+'.obl');p.write_text(source)
    return check(p)
def lower(line):
    # One component per bit instead of a bare integer vector.
    if line=='prove covers([lp,lq],[0,1,2,3])':return 'prove covers([lp,lq],[lq,lp])'
    if line.startswith(('refute derive(lp,','refute perp(lp)')):return line.replace('(lp','([lp]')
    if not line.startswith('word ')or ' = enact(' not in line:return line
    lhs,rhs=line.split(' = ')
    parts=re.findall(r'enact\(w\d+,"inv"\)|[gw]\d+',rhs[6:-1])
    assert ','.join(parts)==rhs[6:-1]
    return lhs+' = '+reduce(lambda x,y:f'enact({x},{y})',parts)
def static(tmp,p):
    lines=p.read_text().splitlines()
    n=int(lines[0].split()[4])
    assert lines[1]=='read all_indices = ['+','.join(map(str,range(n)))+']'
    goals=[l for l in lines if l.startswith(('prove ','refute '))]
    assert n%2==0 and len(goals)==256
    vector=[0]*256;calls=0
    for start in range(0,n,64):
        u=min(n-start,64)
        out=[f'model Segment {{ case {u} }}']
        cols={}
        for l in lines[2:]:
            if l.startswith('read '):
                name,rhs=l[5:].split(' = ')
                if rhs.startswith('['):
                    v=json.loads(rhs);assert len(v)==n
                    cols[name]=v[start:start+u]
                    l='read '+name+' = '+json.dumps(cols[name])
                else:
                    a,b=rhs[7:-1].split(',')
                    assert rhs=='change('+a+','+b+')'
                    cols[name]=[x&y for x,y in zip(cols[a],cols[b])]
                out.append(l)
            else:
                g=re.fullmatch(r'(?:prove|refute) cancel\(\[(m\d+)\],all_indices\)',l)
                assert g,l
                key=g[1];odd=sum(cols[key])%2;vector[int(key[1:])]^=odd
                out.append(('refute'if odd else 'prove')+f' cancel([{key}],'+json.dumps(list(range(u)))+')')
        calls+=run(tmp,p.stem+str(start),'\n'.join(out)+'\n')
    assert set(cols)=={'m'+str(i)for i in range(256)}
    assert goals==[('refute'if b else 'prove')+f' cancel([m{i}],all_indices)'for i,b in enumerate(vector)]
    print(p.stem,'native segment judgments',calls,'combined',len(goals),'global odd',sum(vector))
    return len(goals)
def main():
    total=0
    with tempfile.TemporaryDirectory() as work:
        tmp=Path(work)
        for p in sorted(Path('reference').glob('*.obl')):
            fail='truth mask requires'if p.stem.startswith('Static')else 'reserved 32-word'if p.stem=='Concordance'else ''
            n=check(p,fail)
            print(p.name,hashlib.sha256(p.read_bytes()).hexdigest(),('original exit 2 '+fail if fail else f'original exit 0 ({n})'))
            if not fail:total+=n
            elif p.stem=='Concordance':
                segs=re.split('(?=^model )',p.read_text(),flags=re.M)[1:]
                assert len(segs)==4
                for i,s in enumerate(segs):
                    a=run(tmp,'seg'+str(i),'\n'.join(map(lower,s.splitlines()))+'\n')
                    print('model',i,'native',a);total+=a
            else:total+=static(tmp,p)
    print('Source obligations accounted for',total)
    assert total==4687
if __name__=='__main__':main()
