"""Independent endpoint products, global digit checks and original line syntax."""
from literal import *
import json,subprocess,os
from pathlib import Path
from math import comb
def native():
    f=Path('Literal.obl')
    src=['model Explicit {',' port ['+','.join('p'+str(i) for i in V)+']',
         ' compare = '+json.dumps([[hit(x,z) for z in V] for x in V],separators=(',',':')),'}']
    for x,z in [(10,11),(10,14),(11,15),(14,15),(15,11),(15,14),(11,10)]:
        src.append(f'line e{x}to{z} = line(p{x},p{z})')
    src+=['line joinA = compose(e10to11,e11to15)','line joinB = compose(e10to14,e14to15)',
          'prove compose(e10to11,e11to15)','prove compose(e10to14,e14to15)',
          'refute compose(e10to11,e14to15)','refute compose(e10to11,e11to10)',
          'line child = compose(e11to10,e10to14)','prove compose(e10to11,child)']
    # Eight more 4s, always joined onto an intact left operand rooted at 10.
    for q in ['A','B']:
        t='join'+q
        for j in range(8):
            u='u'+q+str(j)
            v='e15to11' if j%2==0 else 'e11to15'
            src.append(f'line {u} = compose({t},{v})')
            t=u
        src.append(f'prove compose({t},e15to11)')
    src+=['refute compose(e15to11,e11to15)',
          'case trial = [turn(p1,p10),turn(p4,p10),turn(p4,p11),turn(p1,p14),turn(p4,p15)]',
          'case declared = [p11,p14,p15,p15,p11]',
          'read blank = other(compare(p1,trial),compare(p1,trial))']
    for a in [1,2,4,8,16,32]:
        src.append(f'prove force(blank,0,other(compare(p{a},trial),compare(p{a},declared)),0)')
    # All 63 profile rows serve as actual externally installed endpoint names.
    src.append('case bank = ['+','.join('p'+str(i) for i in V)+']')
    for a in V:src.append(f'read test{a} = compare(p{a},bank)')
    f.write_text('\n'.join(src)+'\n')
    j=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']
    assert j['space']['rank']==6 and j['space']['ports']==63
    m=j['values']
    for a in V:assert m['test'+str(a)]==[hit(x,a) for x in V]
    assert m['joinA']==m['joinB']==m['uA7']==m['uB7']
    return m['joinA']

def reject(f,*z):
    try:f(*z)
    except ValueError:return
    raise AssertionError((f,z))
def check():
    common=native()
    # Check the two-cell recurrence against a direct matrix recursion with
    # the diagonal removed after every multiplication (not just at the end).
    row=[[0 if i==j else hit(i,j) for j in V] for i in V]
    matrices=[None,row]
    for n in range(2,H+1):
        M=[[0]*63 for _ in V]
        for i in range(1,n):
            A,B=matrices[i],matrices[n-i]
            for x in range(63):
                for y in range(63):
                    t=A[x][y]
                    if t:M[x]=[p+t*q for p,q in zip(M[x],B[y])]
                M[x][x]=0
        assert all(M[x-1][z-1]==(0 if x==z else C[n][hit(x,z)]) for x in V for z in V)
        assert sum(map(sum,M))==base[n+1]-base[n]
        matrices.append(M)
    # Every chart and every rank in each endpoint and junction fibre.
    checked=0
    for x in V:
        for t in T:
            ch=end(x,t)
            Z=[z for z in V if x!=z and hit(x,z)==t]
            assert sorted(ch.rank(z) for z in Z)==list(range((30,32)[t]))
            for z in Z:
                for u in T:
                    for v in T:
                        mid=middle(x,u,z,v)
                        W=[y for y in V if y not in (x,z) and hit(x,y)==u and hit(y,z)==v]
                        assert sorted(mid.rank(y) for y in W)==list(range(ways(t,u,v)))
                        checked+=len(W)
    assert checked==63*62*61
    for k in range(base[3]):
        assert rank(tree(k))==k
    # Both outer boundaries of every split interval and every middle digit,
    # for one representative of each outer type and length.
    ends=set()
    for n in range(2,H+1):
        for t,z in [(0,4),(1,2)]:
            for i,u,v,start,stop,step in blocks(n,t):
                for d in range(ways(t,u,v)):
                    for off in [0,step-1]:
                        k=pack(n,1,z,start+d*step+off)
                        a,b=split(k)
                        assert join(a,b)==k
                        assert deposit(a,b,0)==(0,0,k)
                        assert withdraw(0,0,k)==(a,b,0)
                        assert unpack(a)[0]==i and unpack(b)[0]==n-i
                        ends.add(k)
    for n in range(1,H+1):
        for k in [base[n],base[n+1]-1]:
            assert rank(tree(k))==k
    for k in [-1,limit,2**68-1]:reject(unpack,k)
    reject(split,0);reject(split,63);reject(load,10,10);reject(load,0,1)
    reject(join,load(10,1),load(14,1))
    reject(join,load(10,1),load(11,1))
    reject(join,load(10,0),load(10,1))
    for a,b,c in product([0,63,limit-1,limit,2**68-1],repeat=3):
        assert withdraw(*deposit(a,b,c))==(a,b,c)==deposit(*withdraw(a,b,c))
        if not J(a,b):assert deposit(a,b,0)==(a,b,0)
    p=path(10,[1,4]+[4]*8)
    reject(join,p,load(15,4))
    # Top endpoints differ but a collapsed child prohibits the left association.
    reject(path,10,[1,1,4])
    alt=join(load(10,1),path(11,[1,4]))
    assert unpack(alt)[1:3]==(10,14)
    shapes=[path(10,[1,4,1]),join(load(10,1),path(11,[4,1]))]
    assert shapes[0]!=shapes[1] and unpack(shapes[0])[:3]==unpack(shapes[1])[:3]
    fixtures=[]
    for prefix in [[1,4],[4,1]]:
        seed=path(10,prefix)
        w=prefix+[4]*8
        k=path(10,w)
        assert rank(tree(k))==k
        seq=[k]
        for _ in range(8):
            a,b=split(seq[-1])
            assert tree(b)[1]==4
            seq.append(a)
        assert seq[-1]==seed
        fixtures.append(dict(word=w,cut=seed,codes=seq,split=split(seed),tree=tree(k)))
    # The two exact ten-letter Blueprint 09 commuting words both return to start.
    for name,w in json.loads(Path('../peer/native/stimuli.json').read_text()):
        if not name.startswith('Commuting'):continue
        y=10
        for a in w:
            assert hit(y,a)
            y^=a
        assert y==10
    full=63*(1+sum(32**n*comb(2*n-2,n-1)//n for n in range(1,H+1)))
    assert 2**67<limit==288860735533098613311<2**68<full==348069662054218204191<2**69
    summary=dict(nativeLine=common,pointed=full,literal=limit,unused=2**68-limit,
        C=C,base=base,fixtures=fixtures,shapes=shapes,alternative=alt,
        charts=checked,allCodesThroughTwo=base[3],boundaryTests=len(ends))
    Path('counts.json').write_text(json.dumps(summary,indent=2)+'\n')
    print('Literal counts',limit,full,'padding',2**68-limit,'charts',checked,'codes',base[3],'boundaries',len(ends))
if __name__=='__main__':check()
