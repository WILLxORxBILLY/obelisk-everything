"""Replay the swaps with the evaluator built by ../../native/replay.py. Certificate checks follow ../../intrinsic/native.py."""
import sys, os, json, subprocess, re, tempfile, hashlib
from pathlib import Path
from itertools import product
from collections import Counter

if not __debug__:
    raise RuntimeError('Use assertions')
root=Path(__file__).resolve().parent
work=Path(sys.argv[1]).resolve()
binary=work/'target/debug/obelisk-lang'
env=dict(os.environ,LEAN_PATH=str(work/'tree'))
def digest(file):
    return hashlib.sha256(file.read_bytes()).hexdigest()

def run(file, code):
    p=subprocess.run([binary,'run',file],cwd=work,capture_output=True,env=env)
    assert p.returncode==code,p.stderr
    data=json.loads(p.stdout)['payload']
    assert data['input']['source_sha256']==digest(file)
    return data['result']

def check(name,tmp):
    src=root/(name+'.obl')
    table=run(src,0)
    print(src.name,digest(src))
    assert table['all_satisfied']
    lines=src.read_text().splitlines()
    n=0
    for i,line in enumerate(lines):
        if not line.startswith(('prove ','refute ')):continue
        word,goal=line.split(' ',1)
        rev=lines.copy()
        rev[i]=('prove ' if word=='refute' else 'refute ')+goal
        dst=tmp/(name+'Reversed.obl')
        dst.write_text('\n'.join(rev)+'\n')
        neg=run(dst,2)
        assert [j['index'] for j in neg['judgments'] if not j['satisfied']]==[n]
        n+=1
    assert n==len(table['judgments'])
    print(n,'positive judgments and',n,'isolated reversal controls')
    raw=tmp/(name+'Raw.lean')
    p=subprocess.run([binary,'certify',src,raw],cwd=tmp,env=env,capture_output=True)
    assert p.returncode==2 and b"unknown module prefix 'StandardComplexity'" in p.stderr
    print('Raw certify exit 2 missing StandardComplexity',digest(raw))
    assert raw.read_text().count('import StandardComplexity\n')==1
    copy=tmp/(name+'Checked.lean')
    copy.write_text(raw.read_text().replace('import StandardComplexity\n',''))
    assert not re.search(r'\b(axiom|sorry|admit|native_decide)\b',copy.read_text())
    p=subprocess.run(['lean','-j1','-DwarningAsError=true','-DmaxRecDepth=100000',
        '-DmaxHeartbeats=4000000',copy],cwd=tmp,env=env,capture_output=True,text=True)
    print(p.stdout,end='')
    assert p.returncode==0 and p.stdout.count('.j_')==n,p.stderr
    for line in p.stdout.splitlines():
        assert 'does not depend on any axioms' in line or ('depends on axioms: [' in line and
            set(line.split('[',1)[1].rstrip(']').split(', ')) <= {'propext','Quot.sound','Classical.choice'})
    print('Copy without unused import, exit 0',digest(copy))
    return table['values']

print('Python',sys.version.split()[0], 'evaluator', digest(binary))
print(subprocess.check_output(['lean','--version'],text=True).strip())
with tempfile.TemporaryDirectory(dir=work) as tmp:
    table=check('Sweep',Path(tmp))

def target(row, keys):
    b=[table[k][row] for k in keys]
    assert sum(b)==1
    return b.index(1)

def turns(x,word):
    for i,j in word:
        x=j if x==i else i if x==j else x
    return x

W=[(0,2),(1,3),(0,3)]
for i in range(4):
    assert target(i,('af','abg','au','abv'))==target(i,('baf','bg','bau','bv'))==turns(i,W[:2])
    assert target(i,('wf','wg','wu','wv'))==turns(i,W)
    assert target(i,('wwf','wwg','wwu','wwv'))==turns(i,W*2)
    assert target(i,('wrf','wrg','wru','wrv'))==turns(i,W+W[::-1])==i
def visits(point,tape,n):
    out=[]
    hit=Counter()
    for _ in range(n):
        for i,j in tape:
            out.append(point)
            if point==i:
                point=j
                hit[i,j]+=1
            elif point==j:
                point=i
                hit[j,i]+=1
    return out,hit,point

assert all(Counter(visits(i,W,4)[0])=={v:3 for v in range(4)} for i in range(4))
for t in [W*2,W+W[::-1]]:
    x,_,_=visits(0,t,2)
    print('Four-item trace from f0',x,'counts',sorted(Counter(x).items()))

from math import factorial,gcd
m,d=286,8
D=range(m+d)
# Under copy symmetries, p,q count centers joined to each flat type.
size,p,q=min((269*p+17*q,p,q) for p in range(1,9) for q in range(1,9) if p+q>=9)
assert (size,p,q)==(405,1,8)
assert (factorial(269)*factorial(17)).bit_length()==1837
print('Minimum connected copy-invariant menu',size,'degrees',p,q,'seed lower bound 1837 bits')

def cycles(word,N=m+d):
    cur=list(range(N))
    for i,j in word:
        cur[i],cur[j]=cur[j],cur[i]
    end=[0]*N
    for i,v in enumerate(cur):
        end[v]=i
    rest=set(range(N))
    orbits=[]
    while rest:
        i=min(rest)
        orbit=[]
        while i in rest:
            rest.remove(i)
            orbit.append(i)
            i=end[i]
        assert i==orbit[0]
        orbits.append(orbit)
    return end,orbits

# Rotation formula for rectangular sweeps, fixed flat order in every block.
for a,b in [(17,8),(286,8)]+[(a,b) for a in range(1,36) for b in range(1,a+1)]:
    L=[(i,a+j) for j in range(b) for i in range(a)]
    end,parts=cycles(L,a+b)
    ring=[*range(a),*range(a+b-1,a-1,-1)]
    assert all(end[i]==ring[(k+b)%(a+b)] for k,i in enumerate(ring))
    assert len(parts)==gcd(a,b)
rect=[(i,m+j) for j in range(d) for i in range(m)]
minimal=[(i,m+j) for j in range(d) for i in range(269,m)]+[(i,m) for i in range(269)]
for word in (minimal,rect):
    end,parts=cycles(word)
    print('Rectangular construction',len(word),'period cycles',list(map(len,parts)))
    for orbit in parts:
        v,_,last=visits(orbit[0],word,len(orbit))
        assert last==orbit[0]
        counts=Counter(v)
        print(' Start',orbit[0], 'flat visit histogram',sorted(Counter(counts[i] for i in range(m)).items()),
            'curved visits',[counts[i] for i in range(m,m+d)])

# Certificate. j-th row specifies two commutations, one per indicated pass.
# No search or optimization package is needed for replay.
plan=([(6,0,7)]*3+[(6,1,2)]*3+[(6,2,3)]*2+[(6,4,5)]*2+
       [(6,4,7)]*2+[(6,5,6)]*2+[(7,0,7),(7,2,5)])
tape=[(i,m+(i-r)%8) for r in range(8) for i in range(m)]
fixed=tape.copy()
marked=set()
for j,(b,r,s) in enumerate(plan):
    for v in (r,s):
        k=m*v+b+16*j
        assert not marked.intersection([k,k+1])
        marked.update([k,k+1])
        assert len(set(fixed[k]+fixed[k+1]))==4
        fixed[k],fixed[k+1]=fixed[k+1],fixed[k]
assert len(marked)==64
assert len(set(fixed))==len(set(tape))==len(fixed)==2288
perm,parts=cycles(tape)
assert (perm,parts)==cycles(fixed)
assert list(map(len,parts))==[147]*2
print('Complete menu, 32 disjoint commutations. Same phase-zero permutation and orbit membership')
for j,orbit in enumerate(parts):
    counts=[]
    runs=[]
    for word in [tape,fixed]:
        v,h,last=visits(orbit[0],word,len(orbit))
        assert last==orbit[0] and len(v)==147*2288
        runs.append(h)
        counts.append(Counter(v))
        print(' Original' if word==tape else ' Repaired', 'start',orbit[0],
              'flat visit histogram',sorted(Counter(counts[-1][i] for i in range(m)).items()),
              'curved visits',[counts[-1][m+i] for i in range(8)],
              'directed hits',len(h),'multiplicities',sorted(Counter(h.values()).items()))
    assert runs[0]==runs[1]
    assert len(runs[0])==2288 and set(runs[0].values())=={1}
    assert all(counts[1][i]==1144 for i in D)
    assert all(counts[0][i]==1144 for i in range(m))
    assert all(counts[0][m+i]==1144+(-1)**(j+i)*7 for i in range(8))
# Before every edge the two occupants belong to different boundary orbits.
# The sign on the flat endpoint alternates between passes.
colors=[1 if i in parts[0] else -1 for i in D]
assert all(colors[i]==(-1)**(i//8+i%8-(i%8==7)) for i in range(m))
initial=colors.copy()
for k,(i,j) in enumerate(tape):
    assert colors[i]==initial[i]*(-1)**(k//m)==-colors[j]
    colors[i],colors[j]=colors[j],colors[i]
assert colors==initial
# Every paired interchange at gap i in two passes of opposite parity
# has one of these (total gain, alternating first moment mod 8) signatures.
sigs=Counter()
for i in range(m):
    for r,s in product(range(0,8,2),range(1,8,2)):
        delta=[0]*8
        for v in (r,s):
            k=m*v+i
            (a,b),(c,e)=tape[k],tape[(k+1)%len(tape)]
            delta[b-m]-=initial[a]*(-1)**v
            delta[e-m]+=initial[c]*(-1)**(((k+1)%len(tape))//m)
        J=[(-1)**(j+1)*x for j,x in enumerate(delta)]
        sigs[sum(J),sum((-1)**j*j*t for j,t in enumerate(J))%8]+=1
print('Allowed paired (gain, moment mod 8) signatures',sorted(sigs.items()))
assert set(sigs)=={(-4,0),(-4,2),(-4,6),(0,2),(0,6),(4,0)}
levels={(0,0)}
for k in range(17):
    if (56,4) in levels:
        break
    levels={(a+b,(c+d)%8) for a,c in levels for b,d in sigs}
assert k==16 and (56,4) in levels
print('Minimum under non-overlapping adjacent interchanges',2*k)
print('PASS')
