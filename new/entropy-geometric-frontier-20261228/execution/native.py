"""Replay two controller tables and their reversals, then compose on every input."""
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
    gate=check('Gate',Path(tmp))
    mask=check('Mask',Path(tmp))
# Compose the actual read tables. The host supplies the visible decoder,
# previous mark, route lookup and F18 vector. No rank bit controls a choice.
from runpy import run_path
m=run_path(str(root/'ring.py'))
F,N,K=m['F'],m['N'],m['K']
group,route,choose,prev=(m[k] for k in ('group','route','choose','prev'))

def run_mask(t,r):
    c=1
    slot=rank=0
    marks=[]
    for k in range(8):
        row=((t>>k)&1)*4+c*2+((r>>k)&1)
        if mask['stop'][row]:marks.append(k)
        c=mask['next'][row]
        slot+=mask['slot'][row]<<k
        rank+=mask['rank'][row]<<k
    if c: marks.append(8)
    rank+=((r>>8)^c)<<8
    return marks,slot,rank

for t in range(256):
    f=route(7,t)
    for r in range(512):
        marks,slot,rank=run_mask(t,r)
        assert marks==[f-277] and slot==(t+1)%256
        assert rank==r^m['outgoing'](f)[2] and rank==(r^t^((t+1)%512))
print('8 Mask stages and high-bit XOR agree on 131072 inputs')
counts=Counter()
for i in range(N):
    for t in range(K):
        e=int(i>=F)
        j=i-F if e else group(i)
        match=int(route(j,t)==i)
        options=(0,1) if e else (match,)
        cmd,b=choose(i,t)
        for flag in options:
            idx=4*e+2*flag+int(j==7)
            counts[idx]+=1
            assert gate['out'][idx]==int(m['press'](i,0,cmd)[0]>=F)
            assert gate['active'][idx]==int(i in cmd[:2])
            assert gate['wrap'][idx]==int(cmd[2]!=0)
            assert b==((prev(j,t)+1)%K if e else (t+gate['advance'][idx])%K)
print('Gate rows on all 75264 addresses, with both ignored values',sorted(counts.items()))
print('PASS')
