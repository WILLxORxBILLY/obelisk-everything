"""Native collisions and exact signed return. Run check.py BIN in return/."""
from pathlib import Path
from subprocess import run,check_output
from tempfile import TemporaryDirectory
from collections import Counter
import re,json,sys,hashlib
assert __debug__
def native(name,src):
    with TemporaryDirectory() as td:
        p=Path(td)/'check.obl'
        for inv in [0,1]:
            code=re.sub(r'(?m)^(prove|refute) ',lambda m:'prove ' if m[1]=='refute' else 'refute ',src) if inv else src
            p.write_text(code)
            def one():
                r=run([sys.argv[1],'run',p],capture_output=True)
                assert r.returncode==2*inv,(r.returncode,r.stderr[:500],r.stdout[-600:])
                return r.stdout
            x=one()
            assert x==one()
            packet=json.loads(x)['payload']
            assert hashlib.sha256(code.encode()).hexdigest()==packet['input']['source_sha256']
            out=packet['result']
            assert all(j['satisfied']!=bool(inv) for j in out['judgments'])
            print(name,'exit',2*inv,len(out['judgments']),'judgments',hashlib.sha256(x).hexdigest())
            if not inv:ok=out
        return ok
pin='d92abba426b55635cc47e15e88d22c280556e9bf'
legacy=check_output(['git','show',pin+':1-obl-language/20261222-repo-obelisk-obl-foundations/obl-forced-29580/Direction.obl']).decode()
native('Direction',legacy)
root=Path('../../routed/generated')
lift=json.loads((root/'lift.json').read_text())
src=lift['source']; A,C=lift['actions'];X=range(304)
assert len(src)==len(set(map(str,src)))==304
def prod(g,h):return tuple(h[x] for x in g)
def close(alphabet):
    words={tuple(X):''}
    Q=list(words)
    for g in Q:
        for a,H in alphabet.items():
            y=prod(g,H)
            if y not in words:
                Q.append(y);words[y]=words[g]+a
    return words
words=close(dict(A=A,C=C));Q=list(words)
assert len(Q)==8
def vec(l):return '['+','.join(map(str,l))+']'
def col(k,l):return 'read '+k+' = '+vec(l)
book=(root/'Binary.obl').read_text().split('y0a0 =')[0]
pre=book+'case live = '+vec('p'+str(x) for x,_ in src)+'\n'
keys=['b'+str(i) for i in range(8)]
pre+='\n'.join('read '+k+' = compare(p'+str(2**i)+',live)' for i,k in enumerate(keys))+'\n'
pre+='\n'.join([col('ii',(v[1] for x,v in src)),col('jj',(v[2] for x,v in src)),
    col('unit',[1]*304),'read h = compare(p1,live)','read k = compare(p7,live)'])+'\n'
target=['w'+str(i) for i in range(8)]
pre+='\n'.join(col(k,(int(g[x]==x)for x in X)) for g,k in zip(Q,target))+'\n'
pre+='refute covers('+vec(keys)+','+vec(target)+')\nprove covers([h,k,ii,jj],'+vec(target)+')\nrefute covers([h,k],'+vec(target)+')\n'
pre+='prove force(unit,1,w2,"free")\n'
out=native('Origin',pre)
for j in out['judgments'][::2]:print('least collisions',j['evidence'])
v=out['values']
rows=[tuple(v[k][x]for k in target) for x in X]
print('initial return profiles',sorted(Counter(rows).items()))
assert len(set(rows))==5
pre+='''read joint = change(h,k)
read z = change(other(k,joint),jj)
read u = other(ii,joint)
read p = other(other(unit,k),z)
read q = other(unit,other(unit,k))
read r = other(unit,other(unit,u))
'''
pre+='prove covers([z,u,p,q,r],'+vec(target)+')\nprove covers('+vec(target)+',[z,u,p,q,r])\n'
v=native('Load',pre)['values']
def rank(rows):
    cs=set()
    for b in rows:
        z=sum(x<<k for k,x in enumerate(b))
        for a in sorted(cs,reverse=True):z=min(z,z^a)
        if z:cs.add(z)
    return len(cs)
linear=[v[k]for k in keys+['unit','ii','jj']]
print('input span',rank(linear),rank(linear+[v[k]for k in 'zu']))
assert rank(linear+[v[k]for k in 'zu'])==rank(linear)+2
initial=[sum(v[k][x]<<i for i,k in enumerate('zupqr')) for x in X]
assert set(initial)=={4,8,13,22,26}
K=[C[A[x]] if v['joint'][x] else x for x in X]
D=[j for j in range(32) if j&12]
base=[1,2,1,2,2]
edges=[[(2,1),(4,0)],[(3,2),(1,0)]]
board=[book]
hits=[[] for _ in range(8)]
for t in D:
    for j,es in enumerate(edges):
        for i,(s,b) in enumerate(es):
            B='p'+str(base[b]^(6*((t>>b)&1)))
            S='p'+str(base[s]^(6*((t>>s)&1)))
            tag=f'g{j}m{t}o{i}'
            board.extend([f'{tag}a = turn({S},{B})',f'{tag}b = turn(p{base[s]},{tag}a)'])
            hits[4*j+2*i].append(f'compare({S},{B})')
            hits[4*j+2*i+1].append(f'compare(p{base[s]},{tag}a)')
board.append(col('unit',[1]*24))
for h in hits:board.append('prove force(unit,1,'+vec(h)+',1)')
for i,k in enumerate('zupqr'):board.append(col(k,[(t>>i)&1 for t in D]))
board+=['read v = other(p,q)','read w = change(r,other(v,unit))',
 'read both = change(other(z,v),other(unit,other(u,r)))',
 'read now = change(both,other(unit,w))',col('actual',[int(t in initial)for t in D]),
 'prove force(unit,1,other(now,actual),0)']
dev='\n'.join(board)+'\n'
v=native('Detector',dev)['values']
if '--write' in sys.argv:
    Path('Load.obl').write_text(pre);Path('Detector.obl').write_text(dev)
assert Path('Load.obl').read_text()==pre and Path('Detector.obl').read_text()==dev
def step(j,t):
    if j==2:return step(1,step(0,t)) if t&24==24 else t
    y=t
    for i,(s,b) in enumerate(edges[j]):
        d=v[f'g{j}m{t}o{i}b']['coord']^base[b]
        assert d==6*(((t>>s)^(t>>b))&1)
        y^=((d!=0)^((t>>b)&1))<<b
    return y
def moves(t,g):
    for a in words[g]:t=step('ACK'.index(a),t)
    return t
for j in range(2):
    assert all(step(j,step(j,t))==t for t in D)
    print('fixed counts','AC'[j],sum(step(j,t)==t for t in D))
assert len({tuple(moves(t,g)in initial for g in Q)for t in D})==24
for g in Q:
    splits=[sum((g[x]==x)!=(g[H[x]]==H[x]) for x in X)for H in (A,C)]
    print('word',words[g] or 'empty','fixed',sum(g[x]==x for x in X),'split directed edges',splits)
    assert any(splits)==bool(len(words[g])%2)
alts=[]
for x in X:
    y=x;pattern=[]
    for j in range(8):
        pattern.append(int(x==y))
        y=(A,C)[j%2][y]
    assert x==y
    alts.append(''.join(map(str,pattern)))
assert len({a[k:]+a[:k] for a in alts for k in range(8)})==24
print('alternating',sorted(Counter(alts).items()))
alphabet=dict(A=A,C=C,K=K)
words=close(alphabet)
assert len(words)==32
for g in words:
    splits=[sum((g[x]==x)!=(g[H[x]]==H[x]) for x in X)for H in (A,C)]
    assert any(splits)==bool((words[g].count('A')+words[g].count('C'))%2)
    for x in X:
        t=moves(initial[x],g)
        assert (t&24==24)==(initial[x]==26)
        assert v['now'][D.index(t)]==int(x==g[x])
        for j,H in enumerate(alphabet.values()):
            assert moves(initial[x],prod(g,H))==step(j,t)
print('PASS 304 starts x 32 transformations x 3 successors')
# Safe observer tracks regular code cycle at q=r=1 plus a public branch.
def track(b,m,word):
    for a in word:
        if a=='K' and not b:continue
        m=step('ACK'.index(a),m)
    return m
def safe(m):
    if m==26:return 1
    return -1 if m in (27,29,24,31) else 0
for g,wrd in words.items():
    for x in X:
        m=track(initial[x]==26,26,wrd)
        # The parity function below is also checked independently.
        if (wrd.count('A')+wrd.count('C'))%2:
            assert safe(m)==-1,(m,wrd)
        else:
            assert safe(m)==int(g[x]==x)
assert len({tuple(safe(track(b,m,w))for w in words.values())for b in (0,1)for m in range(24,32)})==16
print('Safe observer: 16 different continuation rows')
