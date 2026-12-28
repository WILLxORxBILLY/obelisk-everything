"""Replay the gate with the evaluator built by ../../native/replay.py. Certificate checks follow ../../intrinsic/native.py."""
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
    table=check('Bridge',Path(tmp))

def get(row, *names):
    return tuple(table[k][row] for k in names)

gate={get(i,'named','early','u','v','w','h'):i for i in range(18)}
assert len(gate)==18
print('Gate essential-input checks, indices of zero-based row pairs')
for i,key in enumerate(('named','early','u','v','w')):
    def omitted(t):
        return t[:i]+t[i+1:5]
    j,k=min((j,k) for x,j in gate.items() for y,k in gate.items()
            if j<k and omitted(x)==omitted(y) and table['gate'][j]!=table['gate'][k])
    print(key,j,k)

# Negative labels are the 286 flat histories. Nonnegative raw labels are
# integers whose low 12 bits index signs z0..z8,c0..c2. Visible integers 0..7
# encode u,v,w with u high. Only -1 and 0 move in the proposed gate.
def signs(raw):
    return tuple((raw >> i)&1 for i in range(12))

def profile(raw):
    if raw<0:
        return (int(raw==-1),0,0,0,0,0)
    bits=signs(raw)
    return (0,1,*(sum(bits[i:9:3])%2 for i in range(3)),sum(bits[9:])%2)

def label(raw):
    if raw<0:
        return raw
    n,e,u,v,w,h=profile(raw)
    return 4*u+2*v+w

def swap(label):
    return 0 if label==-1 else -1 if label==0 else label

def flip(label):
    return label if label<0 else label^4

raws=range(-286,4096)
labels=range(-286,8)
visits=Counter()
outgoing=Counter()
target={}
commutator=set()
for raw in raws:
    x=profile(raw)
    row=gate[x]
    visits[row]+=1
    n,e,u,v,w,h=x
    loc=label(raw)
    n2,e2,u2,v2,w2,h2=get(row,'toNamed','toEarly','u','v','w','outH')
    changed=4*u2+2*v2+w2 if e2 else -1 if n2 else raw
    assert changed==swap(loc)
    assert get(row,'backNamed','backEarly')==(n,e)
    assert table['gate'][row]==int(changed!=loc)
    assert table['error'][row]==(n^n2)
    assert table['sb'][row]==((max(0,swap(flip(loc))) >>2)&1)
    assert table['bs'][row]==((max(0,flip(swap(loc))) >>2)&1)
    assert h==h2^table['memo'][row]
    outgoing[changed,h2]+=1
    if flip(swap(loc))!=swap(flip(loc)):
        commutator.add(loc)
    for i in range(12):
        post=raw if raw<0 else raw^(1<<i)
        mask=0 if raw<0 or i>=9 else 4>>(i%3)
        assert label(post)==(loc^mask)
    if loc==0:
        # For 000, signs z6..z8 are fixed by the six preceding z bits.
        # A 9-bit index consists of those six free bits and the three c bits.
        ix=(raw&63)|((raw>>9)<<6)
        assert ix not in target
        target[ix]=raw
assert visits=={0:1,1:285,**{i:256 for i in range(2,18)}}
assert commutator=={-1,0,4}
assert set(target)==set(range(512))
assert outgoing[-1,0]==512 and outgoing[0,0]==1 and outgoing[0,1]==0
assert all(swap(swap(i))==i for i in labels)
assert sum(flip(i)==i for i in labels)==286
print('4382 raw paths. Native row multiplicities 1, 285, then 16 times 256')
print('294 visible states. S squared is identity. B fixes precisely the 286 flats')
print('SB and BS disagree exactly on named, 000, 100')
print('All 52584 single sign edits (including inert flat commands) preserve early status')
print('After deterministic lift: inputs sent to named, (000,h=0), (000,h=1):',
      outgoing[-1,0],outgoing[0,0],outgoing[0,1])

# Extra register valid on flat words only. The same involution extends to
# a permutation with scratch set to zero on entry, but NOT to a lift with
# arbitrary, independent initial scratch for both kinds of word.
def exchange(raw,aux,named=-1):
    if raw==named:
        return target[aux],0
    if raw>=0 and label(raw)==0 and aux==0:
        return named,(raw&63)|((raw>>9)<<6)
    return raw,aux

ext=Counter()
for raw in raws:
    for aux in (range(512) if raw<0 else (0,)):
        ext[label(raw)]+=1
        r,b=exchange(raw,aux)
        assert label(r)==swap(label(raw)) and (r<0 or b==0)
        assert exchange(r,b)==(raw,aux)
assert ext=={q:512 for q in labels}
assert label(exchange(target[0],1)[0])!=swap(0)
print('Flat-only 9-bit padding: all',sum(ext.values()),'states pass reversible lift checks')
print('Common scratch on both populations: (target word 0, scratch 1) fails')
# Construct a spanning traversal for the network with every named exchange.
# Also check stability of (visible, latent h) under all signs and exchanges.
def latent(raw,aux):
    return (aux>>6).bit_count()%2 if raw<0 else (raw>>9).bit_count()%2

reached={(0,0)}
for i in range(12):
    reached|={(raw^(1<<i),0) for raw,_ in reached}
assert reached=={(raw,0) for raw in range(4096)}
for raw,_ in reached:
    for i in range(12):
        assert latent(raw^(1<<i),0)==latent(raw,0)^(i>=9)
for named in range(-286,0):
    for r,raw in target.items():
        y=exchange(raw,0,named)
        assert (raw,0) in reached and y==(named,r)
        assert exchange(*y,named)==(raw,0)
        assert latent(*y)==latent(raw,0)==profile(raw)[-1]
        reached.add(y)
assert len(reached)==150528
sizes=Counter((label(raw),latent(raw,aux)) for raw,aux in reached)
assert len(sizes)==588 and set(sizes.values())=={256}
print('All 286 proposed lifted exchanges plus sign flips reach',len(reached),'extended states')
print('Visible and latent parity classes:',len(sizes),'with',sizes[0,0],'states each')
print('PASS')
