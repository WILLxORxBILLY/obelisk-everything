"""Compile three explicit .obl tests. The source is register arithmetic on declared rows."""
import sys
from pathlib import Path
from itertools import product

root=Path(__file__).resolve().parent
tables={'Six':[36,20,11,4,2,1], 'Eight':[22,41,73,134,97,146,148,104]}

def emit(name,s):
    path=root/(name+'.obl')
    s='\n'.join(s)+'\n'
    if '--build' in sys.argv:path.write_text(s)
    assert s==path.read_text()

def fold(L):
    if len(L)==1:return L[0]
    m=len(L)//2
    return f'other({fold(L[:m])},{fold(L[m:])})'

def lst(L):return '['+','.join(map(str,L))+']'
def twin(name,rows):
    n=len(rows)
    p=[f'p{i}'for i in range(n)]
    M=[[r>>i&1 for i in range(n)]for r in rows]
    a=['# Two installed arithmetic fixtures. Source identity is an audit label.',
       'model '+name+' {',' port '+lst(p),' compare = '+str(M).replace(' ',''),'}',
       'blank = other(p0,p0)']
    for i in range(4):a.append(f'u{i} = '+fold([x for j,x in enumerate(p[:4]) if i!=j]))
    u=[f'u{i}'for i in range(4)]+p[4:]
    x,y='p4','p5'
    sensor='p0' if n==6 else 'p6'
    for pre,f in [('e',p),('u',u)]:
        for i,v in enumerate(f):
            a.append(f'alias{pre}{i} = other({v},blank)')
        for i,v in enumerate(f):
            a.append(f'pass{pre}{i} = turn({x},turn({v},{y}))')
        for tag,end in [('live',f),('copy',[f'alias{pre}{j}'for j in range(n)]),('cross',u if pre=='e' else p)]:
            terms=[f'other(turn({w},pass{pre}{i}),{y})'for i,w in enumerate(end)]
            a.append(tag+pre+' = '+fold(terms))
        restore=[f'other(turn({v},turn({x},turn({v},turn({v},pass{pre}{i})))),{y})'for i,v in enumerate(f)]
        a.append('undone'+pre+' = '+fold(restore))
        joint=[f'other(turn(other(turn({v},{x}),{x}),{y}),{y})'for v in f]
        a.append('joint'+pre+' = '+fold(joint))
    a+=['# Live, same-valued substitution, cross-frame, restored. Each in E,U order.',
        'case release = [livee,liveu,copye,copyu,crosse,crossu,undonee,undoneu]',
        'case ideal = [jointe,jointu,jointe,jointu,jointe,jointu,jointe,jointu]',
        f'read result = compare({sensor},release)',
        f'read expected = compare({sensor},ideal)',
        'read bank = [0,1,0,1,0,1,0,1]',
        'read genuine = [1,1,0,0,0,0,0,0]',
        'read direct = [1,1,1,1,0,0,0,0]',
        'read restored = [0,0,0,0,0,0,1,1]',
        'read crossed = [0,0,0,0,1,1,0,0]',
        'read mismatch = other(result,expected)']
    a += [f'read end{i} = compare(p{i},release)'for i in range(n)]
    obs=lst([f'end{i}'for i in range(n)]+['bank','expected','direct','restored','crossed'])
    a+=['prove force(bank,0,expected,0)','prove force(bank,1,expected,1)',
        'prove force(direct,1,mismatch,0)','prove force(restored,1,result,0)',
        'refute force(crossed,1,mismatch,0)','refute covers(result,bank)',
        f'refute covers({obs},genuine)']
    emit(name,a)

def panel():
    # bit, surplus direction in {0 (common),1 (not matched)}, offset and target flag
    arr=list(product(range(2),repeat=4))
    a=['# Truth table of one controlled XOR, with arbitrary seed flags.',
       'model Cache {',' port [f,a,m,h,d,e]',
       ' compare = [[0,1,0,0,0,0],[1,0,0,0,0,0],[0,0,0,1,0,0],[0,0,1,0,0,0],[0,0,0,0,0,1],[0,0,0,0,1,0]]','}',
       'blank = other(f,f)','both = other(f,m)','hit = other(h,a)',
       'seth = other(h,d)','sethit = other(hit,d)']
    words=[];initial=[]
    for i,(x,v,z,t) in enumerate(arr):
        start=['h','seth','hit','sethit'][2*x+t]
        initial.append(start)
        c=['blank','m','f','both'][2*v+z]
        a += [f'write{i} = turn(other({c},d),turn({c},{start}))',
              f'undo{i} = turn({c},turn(other({c},d),write{i}))']
    a+=['case initial = '+lst(initial), 'case moved = '+lst([f'write{i}'for i in range(16)]),
        'case recovery = '+lst([f'undo{i}'for i in range(16)])]
    for i,name in enumerate(('signbit','enable','offset','flag')):
        a+=[f'read {name} = '+lst([t[i]for t in arr])]
    a+=['read scaled = change(signbit,enable)','read ans = other(offset,scaled)',
        'read after = other(flag,ans)','read again = other(after,ans)',
        'read slope = other(ans,offset)',
        'read landed = compare(e,moved)','read sourcebit = compare(f,moved)',
        'read returned = compare(e,recovery)','read recovered = compare(f,recovery)',
        'read constone = compare(m,initial)',
        'prove force(constone,1,other(sourcebit,signbit),0)',
        'prove force(constone,1,other(landed,after),0)',
        'prove force(constone,1,other(returned,flag),0)',
        'prove force(constone,1,other(recovered,signbit),0)',
        'prove covers([enable,offset,signbit],ans)',
        'prove covers([after,offset,enable,signbit],flag)',
        'prove force(enable,0,slope,0)',
        'prove force(enable,1,other(slope,signbit),0)',
        'prove covers(again,flag)','prove covers(flag,again)',
        'refute covers([enable,offset,ans],signbit)',
        'refute covers([signbit,flag,enable],after)']
    emit('Cache',a)
for key,M in tables.items():twin(key,M)
panel()
