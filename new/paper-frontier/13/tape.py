"""Tap index and directed path index are independent test sweeps in one file."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path.cwd()))
from emit import *
header('Tape',14,512)
# Actual same-resident pools for each bank.
for n in (6,8):
    x,y=vec(pack(n,7)),vec(pack(n,39))
    sums=[]
    for i,bank in enumerate(f['banks'][int(n==8)]):
        vals=[[],[]]
        for j,v in enumerate(bank[0]):
            key=f'd{n}b{i}v{j}'
            a=vec(pack(n,v))
            print(f'{key} = other(turn({a},{x}),{x})')
            vals[0].append(key)
            vals[1].append(f'other(turn({key},{y}),{y})')
        for k,L in enumerate(vals):print(f's{n}b{i}v{k} = '+nest('other',L))
        sums.append(f's{n}b{i}v1')
    assert f['banks'][n==8][0][1]==f['banks'][n==8][1][1]
    group(f'pools{n}',sums*256)
    read(f'reply{n}',f'compare(s{n}b0v0,pools{n})')
    check('reply'+str(n),[1,0]*256)
    # Select between the actual two path tables using the measured bit.
    age=2+(n==8)
    for i in [0,1]:
        data0=list(routes(i,0,2) if age==2 else routes(0,i,3))
        read(f'm{n}v{i}',values(data0+[0]*(512-len(data0))))
    r=read(f'cut{n}',f'other(m{n}v1,change(reply{n},other(m{n}v0,m{n}v1)))')
    # Separate sweeps per writer table, with selector measured for E then U.
    for i in [0,1]:
        data0=list(routes(i,0,2) if age==2 else routes(0,i,3))
        check(f'm{n}v{i}',data0+[0]*(512-len(data0)))
    a=list(routes(0,0,age));b=list(routes(1,1,age))
    check(r,[([a,b][x%2][x] if x<len(a) else 0) for x in range(512)])
# All 512 counted profiles. Separate from path enumeration.
X=f['X']
for n in (6,8):
    group(f'x{n}',[vec(pack(n,x%(1<<n))) for x in X])
    J0=D if n==6 else J8
    t=[read(f't{n}v{i}',f'compare({vec(pack(n,J0[i]))},x{n})') for i in range(n)]
    for i in range(n):check(t[i],[x>>i&1 for x in X])
    check(nest('other',[t[i] for i in [0,1,4,5]]),[dot(51,x) for x in X])
    if n==6:
        label=nest('other',[t[i] for i in [0,1,4,5]]+[f'change({t[i]},{t[j]})' for i,j in [(0,4),(1,5),(2,3)]])
        read('label',label)
        check(label,[Q(x&63) for x in X])
        read('nextQ',values([Q(x&63) for x in X[1:]+X[:1]]))
        print('refute covers(label,nextQ)')
