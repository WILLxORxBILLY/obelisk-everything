"""Use native F18 values to construct an actual transition table, then count in Python."""
import json,os,subprocess,sys
from pathlib import Path
from itertools import combinations
from fractions import Fraction as F
from math import prod

def run(f):
    return subprocess.run([os.environ['B'],'run',str(f)],capture_output=True,text=True)

def checked(f):
    r=run(f)
    assert not r.returncode,r.stderr
    result=json.loads(r.stdout)['payload']['result']
    assert result['all_satisfied']
    return result

def checks():
    v=checked('Records.obl')['values']
    assert v['code']==[2*i+b for i,b in zip(v['actor'],v['kept'])]
    for actor in range(4):
        groups=[{y for y,z in zip(v['target'],v['code']) if z==2*actor+b} for b in range(2)]
        assert all(len(g)==1+int(actor>=2) for g in groups)
    f=checked('Future.obl')['values']
    assert [f[k] for k in 'abcd']==[f['a'][i:]+f['a'][:i] for i in range(4)]
    v=checked('Moments.obl')['values']
    A=list(range(1,8))
    pairs=[(A,[1,1,2,2,2,4,4,4,4,4,6,6,6,7,7],6,7),
           (list(range(5)),[0,2,2,4],4,5),([45,28],[49,36,36,25],3,2),(A,A+A,6,7)]
    def mean(x,j):return F(sum(z**j for z in x),len(x))
    for i,(a,b,k,den) in enumerate(pairs):
        assert all(mean(a,j)==mean(b,j) for j in range(1,k))
        if i==2:assert prod(a)**len(b)==prod(b)**len(a)
        assert [den*mean(x,k) for x in (a,b)]==v['last'][2*i:2*i+2]

def pair(x,y):
    return ((((x&5)<<1)^((x&10)>>1))&y).bit_count()%2

def actors(tmp):
    lines=['model F18 {',' port [a,b,c,d]',
           ' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}']
    for i in range(16):
        term='other(a,a)'
        for j,a in enumerate('abcd'):
            if i>>j&1:term=f'other({term},{a})'
        lines.append(f'x{i} = {term}')
    lines.append('case allCases = ['+','.join(f'turn(x{i},x{j})' for i in range(16) for j in range(16))+']')
    for a in 'abcd':lines.append(f'read out{a} = compare({a},allCases)')
    lines.append('read ids = ['+','.join(str(j) for j in range(16) for i in range(16))+']')
    lines.append('read names = ['+','.join(str(i) for j in range(16) for i in range(16))+']')
    lines+=['prove covers([ids,outa,outb,outc,outd],names)','refute covers([outa,outb,outc,outd],names)']
    path=tmp/'Turns.obl'
    path.write_text('\n'.join(lines)+'\n')
    v=checked(path)['values']
    result=[sum(x<<i for i,x in enumerate(t)) for t in zip(*(v['out'+a] for a in 'badc'))]
    assert result==[x^(a if pair(a,x) else 0) for a in range(16) for x in range(16)]
    lineset={frozenset([0,x,y,x^y]) for x,y in combinations(range(1,16),2) if not pair(x,y)}
    assert len(lineset)==15
    R=frozenset([0,1,4,5])
    def J(U):return len(U&R).bit_length()-1
    rows={}
    for U in lineset:
        count=[0]*3
        for a in range(16):
            V=frozenset(result[16*a+x] for x in U)
            assert V in lineset
            count[J(V)]+=1
        assert rows.setdefault(J(U),count)==count
    assert rows=={0:[10,6,0],1:[8,6,2],2:[0,12,4]}
    p=[F(0),F(0),F(1)]
    ans=[F(0)]*3
    for w in [3,0,24,64]:
        ans=[x+w*y/91 for x,y in zip(ans,p)]
        p=[sum(p[j]*rows[j][i]/16 for j in range(3)) for i in range(3)]
    assert ans==[F(3,7),F(3,7),F(1,7)]
    print('256 native turn results, 15 silent planes x 16 actors, rows /16',sorted(rows.items()))
    print('independent masses (3,0,24,64)/91, exact output (3,3,1)/7')
    return path

def archive(tmp):
    def source(name):
        return subprocess.check_output(['git','show','d92abba426b55635cc47e15e88d22c280556e9bf:beal-pickup-20261223/'+name+'.obl'],text=True)
    f=tmp/'Parity.obl'
    f.write_text(source('B16-parity'))
    print('unchanged B16-parity judgments',len(checked(f)['judgments']))
    src=source('B16-decoder')
    f=tmp/'Decoder.obl'
    f.write_text(src)
    first=run(f)
    if first.returncode:
        assert 'expected Boolean 0/1 reading' in first.stderr
        print('unchanged B16-decoder',first.stderr.strip())
    claim='prove derive([means3, mean4], length_is_five)'
    f.write_text(src.replace(claim,''))
    v=checked(f)['values']
    # Lossless binary expansion of the two integer codes just for derive.
    definitions=[];names=[]
    for name in ['means3','mean4']:
        for i in range(max(v[name]).bit_length()):
            ident='flag'+str(len(names))
            names.append(ident)
            definitions.append('read '+ident+' = '+str([(x>>i)&1 for x in v[name]]))
    s='['+','.join(names)+']'
    f.write_text(src.replace(claim,'\n'.join(definitions+[f'prove covers({s},[means3,mean4])',
                  f'prove covers([means3,mean4],{s})',f'prove derive({s},length_is_five)'])))
    print('B16-decoder with',len(names),'bits for derive, judgments',len(checked(f)['judgments']))

if __name__=='__main__':
    tmp=Path(sys.argv[1])
    checks()
    path=actors(tmp)
    sys.path.insert(0,str(Path('../occurrence').resolve()))
    from cases import check
    for f in [path]+sorted(Path('.').glob('*.obl')):check(f,tmp)
    archive(tmp)
