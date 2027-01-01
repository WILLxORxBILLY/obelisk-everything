"""Local acceptance battery. Run with a path to the pinned obelisk-lang binary."""
import csv
import hashlib
import io
import json
from collections import Counter, defaultdict
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

from fold import ROWS, CELLS, DIRECTIONS, B, program, write, step

HERE=Path(__file__).resolve().parent
if not __debug__: raise RuntimeError("Assertions required")
ENGINE=str(Path(sys.argv[1]).resolve())


def call(path,rc=0):
    p=subprocess.run([ENGINE,'run',str(path)],capture_output=True,text=True)
    assert p.returncode==rc, (path,p.returncode,p.stderr[:1000])
    if p.stdout:
        return json.loads(p.stdout)['payload']['result']
    return p.stderr


def verify(path,scratch):
    original=path.read_text()
    r=call(path)
    js=r['judgments']
    assert r['all_satisfied'] and js and all(j['satisfied'] for j in js)
    # Change one verdict at a time. The entire program, including all other judgments, must run.
    spots=list(re.finditer(r'^(prove|refute)\b',original,re.M))
    assert len(spots)==len(js)
    for i,s in enumerate(spots):
        scratch.write_text(original[:s.start()]+('prove' if s[0]=='refute' else 'refute')+original[s.end():])
        broken=call(scratch,2)
        assert not broken['all_satisfied']
        assert [j['index'] for j in broken['judgments'] if not j['satisfied']]==[i]
    print(f'{path.name} rank {r["space"]["rank"]}, {len(js)} judgments, {len(js)} individual inverted controls')
    return r['values']


def bits(v,prefix,n):
    return [sum(b<<j for j,b in enumerate(row)) for row in zip(*(v[prefix+str(j)] for j in range(n)),strict=True)]


def selector(rank,values,scratch):
    target=64 if rank==8 else 16
    live=39
    actors=[target,32]*2
    cycle=[]
    for a in actors:
        live^=a
        cycle.append(live)
    expected=[]; proposal=[]
    for u in (False,True):
        roster=([14,13,11,7] if u else [1,2,4,8])+[1<<i for i in range(4,rank)]
        for _ in range(3 if rank==8 else 1):
            expected.extend(cycle)
            proposal.extend(v if v==a else 0 for a in actors for v in roster)
        if rank==8:
            blind=7 if u else 1
            expected.append(17^blind)
            proposal.extend(v if v==blind else 0 for v in roster)
    assert bits(values,'outputbankb',rank)==expected
    assert bits(values,'contributionsb',rank)==proposal
    assert bits(values,'reversedb',rank)==[0]*(24 if rank==8 else 8)
    if rank==8:
        assert bits(values,'cutsb',8)==[103,39,39]*2
    # Replace the primary E and U actors by equal-valued, differently named axes.
    # Program syntax is intentionally different. Verifier sees returned values only.
    raw=(HERE/'inputs'/f'Actual{rank}.obl').read_text()
    old=['e5','u5','e'+str(target.bit_length()-1),'u'+str(target.bit_length()-1)]
    for resident in old:
        replacement='v'+str(1<<int(resident[-1]))
        head,body=raw.split('}\n',1)
        changed=re.sub(r'\b'+resident+r'\b',replacement,body)
        assert changed!=body
        scratch.write_text(head+'}\n'+changed)
        twin=call(scratch)
        assert twin['all_satisfied'] and twin['values']==values
    print('Origin',rank,[7,39]+cycle,'verified',len(proposal),'proposals, 4 whole-output equal substitutions')


def fold_audit(v):
    def decode(prefix):
        out=[]
        for row in zip(*(v[f'{prefix}z{j}'] for j in range(21)),strict=True):
            assert sum(row)==1
            out.append(CELLS[row.index(1)])
        return out
    traces=[decode(f'a{j}') for j in range(4)]
    for j in range(3):
        assert decode(f'b{j}')==traces[j]
    # Single-step map, all 21 cells, not just the chosen starting menu.
    for d in range(4):
        pairs=[step(c,d) for c in CELLS]
        assert len(set(pairs))==21
        assert max(Counter(c for c,b in pairs).values())==2
    controls=[defaultdict(set) for _ in range(3)]
    starts=[defaultdict(set) for _ in range(3)]
    tickets=[defaultdict(set) for _ in range(3)]
    # Independent trade preparation from signed lists.
    t1=[(3,1,1),(2,0,1),(2,1,-1),(3,0,-1)]
    t2=[(1,0,1),(2,2,1),(3,0,1),(4,1,1),(1,1,-1),(2,0,-1),(3,2,-1),(4,0,-1)]
    counts=Counter()
    for idx,(a,b,j,*ds) in enumerate(ROWS):
        assert (1-v['sE'][idx],1-v['tE'][idx])==(a,b)
        bank=[(5-x,5-y) for trade,mark in [(t1,a),(t2,b)] for x,y,s in trade if s==2*mark-1]
        assert bank==write(a,b)
        point=bank[j]
        assert point==traces[0][idx]
        for t,d in enumerate(ds):
            x,y=point
            # Re-evaluate the wall and the fold without the compiler transition table.
            if d<2: x+=(-1)**d
            else: y+=(-1)**d
            wall=min(x,y)<0 or max(x,y)>5
            nxt=point if wall else (min(x,y),max(x,y))
            assert traces[t+1][idx]==nxt and v[f'spill{t}'][idx]==int(wall or x>y)
            assert v[f'cut{t+1}'][idx]==int(nxt[1]<3)
            if nxt[1]<3 and all(k==0 for k in ds[t+1:]):
                counts[t+1,a,b]+=1
            key=(a,b,tuple(ds[:t+1]),nxt)
            controls[t][key].add(point)
            starts[t][key].add(bank[j])
            tickets[t][key].add(j)
            point=nxt
    assert [[counts[t,a,b] for a in range(2) for b in range(2)] for t in [2,3]]==[[3,3,4,4],[21,18,21,18]]
    maxima=[[max(map(len,x.values())) for x in family] for family in (controls,starts,tickets)]
    assert maxima==[[2,2,2],[2,3,4],[3,3,4]]
    print('PairFold 1536 paths, true at cut 3 in world order 00,01,10,11 at ticks 2 and 3')
    print('3 3 4 4 of 96, 21 18 21 18 of 384. Largest inverse fibres per tick',maxima)


def phases(v):
    data=json.loads((HERE/'inputs/words.json').read_text())
    packet=list(csv.DictReader(io.StringIO((HERE/'inputs/packet.csv').read_text())))
    assert len(packet)==4382 and sum(int(row['weight']) for row in packet)==150528
    assert all((int(r['name']),int(r['weight']),int(r['four_slide']),r['phase'])==(i,512,1 if i<269 else -1,'') for i,r in enumerate(packet[:286]))
    w=data['words'][0]
    assert (w['mode'],w['d'],len(w['actors']),len(w['initial']))==('alternating',266,527,8)
    lo=(1<<266)-1
    def dual(a):
        b=((a&lo)<<266)^((a>>266)&lo)
        if a>>532&1: b^=4095
        b^=((a&4095).bit_count()%2)<<532
        return b^(((a>>533)&1)<<534)^(((a>>534)&1)<<533)
    def run(z,steps):
        for a,d in steps:
            if (d&z).bit_count()&1:z^=a
        return z
    steps=[(a,dual(a)) for a in (int(u,16) for u in w['actors'])]
    inv=steps[::-1]
    assert all((a&d).bit_count()%2==0 for a,d in steps)
    for addr,z0 in enumerate(w['initial']):
        word=[]; z=int(z0,16)
        for t in range(512):
            word.append(z)
            new=run(z,steps)
            assert run(new,inv)==z
            z=new
        assert word[0]==z and len(set(word))==512
        lamps=[(z&4095).bit_count()%2 for z in word]
        assert lamps==list(map(int,data['trace']))
        X=[sum(lamps[(t+k)%512]<<i for i,k in enumerate([0,4,2,8,6,10,1,3])) for t in range(512)]
        for t,y in enumerate(word):
            row=packet[286+512*addr+t]
            x=X[t]; p=x&63; f=lambda mask:(x&mask).bit_count()&1
            q=lamps[t]+2*(y&63)+128*((y>>10)&3)
            assert tuple(int(row[k]) for k in ('name','weight','leaves','phase','raw_rank','original','X6','X8','four_slide','Fx','Dwire_c','lift_c'))==(
                addr+286,1,y&4095,t,q,(-1)**lamps[t],p,x,(-1)**f(51),
                sum(f(m)<<i for i,m in enumerate((3,4,8,48))),f(15),f(60))
            j=[sum(lamps[(t+i)%512] for i in range(k+1) if (k&i)==i)%2 for k in range(12)]
            assert j[9:]==[y>>b&1 for b in [12,13,14]]
            assert j==[v['j'+str(k)][t] for k in range(12)]
            assert (v['h'][t],v['tag'][t],v['baseContact'][t],v['liftContact'][t])==(f(51),f(3),f(15),f(60))
        X6=[x&63 for x in X]
        assert bits(v,'x',6)==X6 and bits(v,'next',6)==X6[1:]+X6[:1]
    assert sum(v['h'])==256 and v['nh']==v['h'][1:]+v['h'][:1]
    assert (X6[0],X6[8],X6[1],X6[9])==(36,36,50,12)
    assert len(set(zip(X6,X6[1:]+X6[:1])))==512
    assert [max(Counter(x).values()) for x in [X6,X]]==[15,4]
    print('Entropy 8 x 512 full 535-bit forward states, 527 turns each with separate inverses')
    print('4382 source rows, 256 negative signs per active lap, 512 distinct ordered X6 transitions')
    print('X6 and X8 maximum present fibres 15 and 4. X6 36 advances to 50 and 12')


def main():
    for line in (HERE/'sources.tsv').read_text().splitlines():
        digest,commit,path,local=line.split('\t')
        if local!='-':
            assert hashlib.sha256((HERE/local).read_bytes()).hexdigest()==digest,path
    assert (HERE/'Fold.obl').read_text()==program()
    with TemporaryDirectory() as work:
        scratch=Path(work)/'trial.obl'
        for rank in (6,8):
            selector(rank,verify(HERE/f'inputs/Actual{rank}.obl',scratch),scratch)
        assert 'generated profiles are not boundary ports' in call(HERE/'inputs/Denied.obl',2)
        print('Generated-port cast rejected by original checker')
        for f,k in [('Joint',6),('Twin',3)]:
            v=verify(HERE/f'inputs/{f}.obl',scratch)
            assert v['flag']==[1]*k+[0]*k and v['undo']==[1]*2*k
            assert v['historic']==v['historicgoal']
            assert (v['old']==v['oldgoal'])==(k==3)
        fold_audit(verify(HERE/'Fold.obl',scratch))
        phases(verify(HERE/'inputs/Step.obl',scratch))


if __name__=='__main__': main()
