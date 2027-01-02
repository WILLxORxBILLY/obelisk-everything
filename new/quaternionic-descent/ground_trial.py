"""Generate, simulate and score two-button classical challenges. Never contacts a device."""
from pathlib import Path
from itertools import product
import json, argparse, csv, random
from fractions import Fraction

assert __debug__
P=Path(__file__).parent
plan=json.loads((P/'buttons.json').read_text())
labels=[tuple(map(int,k.split('/'))) for k in plan['terminal']]
pull={(s,x):[tuple(pair) for pair in plan['pullback'][f'{s}/{x}']] for s,x in labels}
push=[{pull[z][a]:z for z in labels} for a in [0,1]]
assert all(len(m)==540 for m in push)

def ticket(w,j,r):
    s,x,m,b=plan['alice'][j]['table'][r]
    t,y=s,x
    for c in w:t,y=push['ac'.index(c)][t,y]
    follow=plan['terminal'][f'{t}/{y%256}']
    return dict(alice=j,word=w+follow,mask=m,flip=b^(y//256),prefix=w,cell=r)

def verdict(t,a,b):
    if a=='lost' or b=='lost':return False
    if not (0<=a<256 and 0<=b<2):raise ValueError('expected a byte and a bit')
    return ((t['mask']&a).bit_count()&1)^t['flip']==b

def test():
    count=0
    for n in range(4):
        for w0 in product('ac',repeat=n):
            w=''.join(w0)
            for j,row in enumerate(plan['alice']):
                for r,(s,x,m,b) in enumerate(row['table']):
                    t=ticket(w,j,r)
                    z=(0,6)
                    for c in reversed(t['word']):z=pull[z]['ac'.index(c)]
                    assert z==(s,x+256*(b^t['flip']))
                    ans=(m&73).bit_count()%2^t['flip']
                    assert verdict(t,73,ans) and not verdict(t,73,ans^1)
                    assert not verdict(t,'lost',ans)
                    count+=1
    # Verify all joint characters, including the signs of dependent cells.
    from bank import eta
    for row in plan['alice']:
        for slot in [0,1]:
            lut={x:(m,b) for s,x,m,b in row['table'] if s==slot}
            lut[0]=0,0
            for x,(m,b) in lut.items():
                for y,(k,c) in lut.items():
                    assert lut[x^y]==(m^k,b^c^eta(x,y))
    # Concrete interventional obstruction. A pair of calls flipping the
    # same terminal grade makes two conditional response laws distinguishable.
    for a in ['a','c']:
        trials=[]
        for j,row in enumerate(plan['alice']):
            for r,(s,x,m,b) in enumerate(row['table']):
                for n in range(1,25):
                    left=ticket('',j,r)
                    right=ticket(a*n,j,r)
                    if left['word']==right['word'][n:] and left['flip']!=right['flip']:
                        trials.append((n,j,r,left['word']))
        print('opposite live predictions',a,min(trials) if trials else 'no pure power')
    print('two-button trials',count,'all histories through depth 3, character products and loss')
def generate(folder,n):
    # The schedule is a private verifier file. Never send this file to a box.
    if n<1:raise ValueError('positive number of trials required')
    folder.mkdir(mode=0o700)
    rng=random.SystemRandom()
    with (folder/'private.jsonl').open('x') as f:
        for _ in range(n):
            w=''
            while rng.randrange(2):w+=rng.choice('ac')
            print(json.dumps(ticket(w,rng.randrange(14),rng.randrange(30))),file=f)

def score(folder,responses):
    ts=[json.loads(s) for s in (folder/'private.jsonl').read_text().splitlines()]
    with responses.open(newline='') as f:
        rows=list(csv.reader(f))
    if not ts or rows[0]!=['trial','alice','bob'] or len(rows)!=len(ts)+1:
        raise ValueError('one row per trial, with header trial,alice,bob')
    ok=0
    for i,(t,(k,a,b)) in enumerate(zip(ts,rows[1:],strict=True)):
        if int(k)!=i:raise ValueError('missing or reordered trial')
        if t!=ticket(t['prefix'],t['alice'],t['cell']):raise ValueError('inconsistent ticket')
        ok+=verdict(t,*[v if v=='lost' else int(v) for v in [a,b]])
    print('observed passes',ok,'of',len(ts))
    if ok==len(ts):
        p=Fraction(104,105)**ok
        print('all-pass local classical upper bound',float(p),'below 1/20',p<Fraction(1,20))
    print('No finite run certifies perfect operation or a particular physical owner.')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--new',type=Path)
    parser.add_argument('--trials',type=int,default=320)
    parser.add_argument('--score',type=Path)
    parser.add_argument('--csv',type=Path)
    opts=parser.parse_args()
    if opts.new:generate(opts.new,opts.trials)
    elif opts.score and opts.csv:score(opts.score,opts.csv)
    else:test()
