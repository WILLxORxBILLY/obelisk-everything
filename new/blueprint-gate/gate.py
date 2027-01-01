"""Compile nine-role schedules to the archived Obelisk dictionary.

Compilation fixes addresses. All live hits, sign calculations and restoration are native.
"""
import argparse, hashlib, json
from pathlib import Path
from itertools import combinations
from functools import reduce
from operator import xor
BASE=Path(__file__).resolve().parent
PINS=BASE/'pins'
ROWS=[22,41,73,134,97,146,148,104]
H=[36,67,96,99,100]
PAIRS=[(6,33),(9,18),(105,106),(151,255)]
Q=[0,1,2,3,4,3]
TAIL=[[0,1,2],[2,1,0]]
PROBES={2:3,3:4,4:2}  # C reads A+D, D reads A+E, E reads A+C
def initial(tag,seed):
    return ([1,2,4,8] if tag=='E' else [14,13,11,7])+[16,32,64,128,seed]
def B(x,y):
    return sum((r & y).bit_count() for i,r in enumerate(ROWS) if x>>i&1)&1
def rows(v):
    return [sum(B(a,b)<<j for j,b in enumerate(v)) for a in v]
def coords(v):
    return [B(v,t) for p,r in PAIRS for t in (r,p)]
def arr(xs):
    return '['+','.join(map(str,xs))+']'
def digest(s):
    return hashlib.sha256(s).hexdigest()
def plans():
    for kind in ['all','ten']:
        if kind=='all':
            pp=json.loads((PINS/'all-seeds-shortest-replay.json').read_text())
            ins=[(tag,p['seed'],p['path']) for tag in ('E','U') for p in pp[tag]['paths']]
        else:
            pp=json.loads((PINS/'simultaneous-axis-replay.json').read_text())
            ins=[(p['tag'],p['h'],p['ops']) for p in pp['simultaneous']]
        for tag,seed,path in ins:
            for mode in (0,1):
                yield route(tag,seed,path,mode,kind)
def route(tag,seed,path,mode,kind='all'):
    if tag not in ['E','U'] or not 0<seed<256 or mode not in [0,1]:raise ValueError("bad request")
    v=initial(tag,seed)
    if len(set(v))!=9:raise ValueError('admission collision')
    for i,j in path:
        if i==j or not (0<=i<9 and 0<=j<9) or B(v[i],v[j])!=1:raise ValueError('illegal installation')
        v[j]^=v[i]
    if not set(H)<=set(v):raise ValueError('incomplete installation')
    finals=v[:]
    targets=[j for j,x in enumerate(v) if x not in H]
    weight=lambda j: sum(B(v[j],x) for x in H)
    direct=[j for j in targets if weight(j)==2]
    prep=None
    if direct:
        t=7 if 7 in direct else direct[0]
    else:
        t=next(j for j in targets if weight(j)==4)
        prep=next(x for x in H if B(v[t],x))
        v[t]^=prep
    a,c=[x for x in H if B(v[t],x)]
    b,d,e=[x for x in H if not B(v[t],x)]
    order=[a,b,c,d,e]
    slots=[v.index(x) for x in order]
    assert t not in slots and len(set(slots))==5
    prefix=path+([[v.index(prep),t]] if prep else [])
    seq=Q+TAIL[mode]
    schedule=prefix+[[slots[k],t] for k in seq]+prefix[::-1]
    label=f'{kind}{tag}{seed:03d}'+('ABC' if mode==0 else 'CBA')
    return dict(kind=kind,tag=tag,seed=seed,mode=mode,label=label,initial=initial(tag,seed),
                installed=finals,opened=v,target=t,order=order,slots=slots,prep=prep,seq=seq,
                schedule=schedule,depth=len(path),cut=len(prefix))
def bits(v):
    m=coords(v)
    return ''.join(str(i) for i in m[::2]),''.join(str(i) for i in m[1::2])
def par(xs):
    return reduce(lambda a,b:f'other({a},{b})',xs) if xs else '0'
def match(xs,ys):
    assert len(xs)==len(ys)
    # Include zero to distinguish equality from agreement up to complement.
    return 'covers('+arr([0]*(len(xs)+1))+',other('+arr([0]+xs)+','+arr([0]+ys)+'))'
def diff(x,y):
    return f'other({x},{y})'
def cmp(x,y):
    return f'compare([{x}],[{y}])'

class Gate:
    def __init__(self,p):
        self.p=p
        self.lines=['model Gate {',' port '+arr('p'+str(i) for i in range(9)),
                    ' compare = '+arr(rows(p['initial'])),'}']
        self.decl=[]
        self.phase='chart'
        self.x=[f'p{i}' for i in range(9)]
        self.w=[f'w{i}' for i in range(9)]
        self.g='compare'
        self.z='0'
        self.parities=['0']*5
        self.hits=[]
    def let(self,name,expr):
        self.lines.append(f'{name} = {expr}')
        self.decl.append((self.phase,name,expr))
        return name
    def probe(self,grade):
        # Fixed wiring for this roster. Sums are profiles, never Ports.
        cols=self.p['initial'][:8]
        m=next(m for m in range(1,256) if reduce(xor,(x for i,x in enumerate(cols) if m>>i&1))==grade)
        return par([self.x[i] for i in range(8) if m>>i&1])
    def chart(self):
        self.let('unit','word("IIII")')
        self.let('minus','word("-IIII")')
        marks=[]
        for i,d in enumerate(t for p,r in PAIRS for t in (r,p)):
            self.let(f'dual{i}',self.probe(d))
            self.let(f'axis{i}', 'word("'+'I'*(i//2)+'XZ'[i%2]+'I'*(3-i//2)+'")')
        for i in range(9):
            prev='unit'
            for k in range(8):
                b=self.let(f'b{i}k{k}',cmp(f'p{i}',f'dual{k}'))
                marks.append(b)
                dst=f'build{i}k{k}' if k<7 else f'w{i}'
                prev=self.let(dst,f'enact({prev},read([unit,axis{k}],{b}))')
        self.let('roots',match(marks,[k for v in self.p['initial'] for k in coords(v)]))
        pairs=list(combinations(range(9),2))
        init=self.p['initial']
        self.let('gram',match([cmp(f'p{i}',f'p{j}') for i,j in pairs],[B(init[i],init[j]) for i,j in pairs]))
    def snapshot(self,name,expected,slots=range(9)):
        self.let(name,match([cmp(self.x[i],f'dual{k}') for i in slots for k in range(8)],
                            [k for i in slots for k in coords(expected[i])]))
    def step(self,n,i,j,letter=None,undo=False):
        a,x=self.x[i],self.x[j]
        u,w=self.w[i],self.w[j]
        h=self.let(f'h{n}',cmp(a,x))
        self.let(f'static{n}',cmp(f'p{i}',f'p{j}'))
        self.g=self.let(f'G{n}',f'turn(p{i},p{j},{self.g})')
        self.x[j]=self.let(f'p{j}v{n}',f'turn({a},{x})')
        if undo:u=self.let(f'undo{n}',f'enact({u},"inv")')
        self.w[j]=self.let(f'w{j}v{n}',f'enact({w},read([unit,{u}],{h}))')
        if letter is None:return
        # Direct one-bit loop lift. Live target before this attempt.
        self.hits.append(h)
        if letter in PROBES:
            r=self.let(f'r{n}',cmp(x,f'probe{letter}'))
            self.z=self.let(f'z{n}',f'other({self.z},change({h},{r}))')
        self.parities[letter]=self.let(f'odd{n}',diff(self.parities[letter],h))
    def run(self):
        self.chart()
        p=self.p
        t=p['target']
        cut=p['cut']
        steps=p['schedule']
        self.phase='install'
        for n,(i,j) in enumerate(steps[:cut],1):
            if n>p['depth']:self.phase='prepare'
            self.step(n,i,j)
            if n==p['depth']:self.snapshot('installed',p['installed'])
        self.phase='access'
        self.snapshot('startGrade',p['opened'],[t])
        self.let('complete',match([cmp(self.x[i],self.x[j]) for i,j in combinations(p['slots'],2)],[1]*10))
        self.let('twoHits',match([cmp(self.x[i],self.x[t]) for i in p['slots']],[1,0,1,0,0]))
        self.let('entry',f'enact({self.w[t]},"sign")')
        for i,b in PROBES.items():
            self.let(f'probe{i}',diff(self.x[p['slots'][0]],self.x[p['slots'][b]]))
        self.phase='test'
        for k,letter in enumerate(p['seq']):
            self.step(cut+k+1,*steps[cut+k],letter)
        self.phase='receipt'
        self.snapshot('returned',p['opened'],[t])
        self.let('exitSign',f'enact({self.w[t]},"sign")')
        self.let('observed',diff('entry','exitSign'))
        self.let('predicted',self.z)
        self.let('sameSign',diff(1,diff('observed','predicted')))
        self.let('refused',diff(1,self.hits[4]))
        self.let('even',match(self.parities,[0]*5))
        counts=[]
        for a in range(5):
            f=[h for h,l in zip(self.hits,p['seq']) if l==a]
            hi=self.let(f'pair{a}',f'change({f[0]},{f[1]})' if len(f)==2 else 'bit(0)')
            counts.extend((self.parities[a],hi))
        self.let('tally',arr(counts))
        self.let('countsOK',match(counts,[0,1]*4+[0,0]))
        self.phase='repair'
        self.w[t]=self.let('corrected',f'enact({self.w[t]},read([unit,minus],observed))')
        self.let('clean',diff(1,diff('entry','enact(corrected,"sign")')))
        self.phase='restore'
        for n,(i,j) in enumerate(steps[cut+9:],cut+10):
            self.step(n,i,j,undo=True)
            if p['prep'] and n==cut+10:self.snapshot('unprepared',p['installed'],[t])
        self.phase='close'
        self.snapshot('original',p['initial'])
        self.let('sections',match([f'enact({x},"sign")' for x in self.w],[0]*9))
        self.let('pathOK',match([f'h{n}' for n in range(1,len(steps)+1) if n<=cut or n>cut+9],[1]*(2*cut)))
        checks=['roots','gram','installed','startGrade','complete','twoHits','pathOK',
                'refused','countsOK','even','returned','sameSign','clean','original','sections']
        if p['prep']:checks.append('unprepared')
        self.let('accepted',match(checks,[1]*len(checks)))
        self.let('read packet',arr(['accepted','refused','countsOK','returned','predicted','observed',
                                      'clean','original','sections']))
        self.lines+=['prove covers([0,0,0,0,0],[1,roots,gram,installed,pathOK])',
                     'prove covers([0,0,0,0],[1,complete,startGrade,twoHits])',
                     f'refute covers([0,0],[1,{self.hits[4]}])',
                     'prove covers([0,0,0,0],[1,even,countsOK,returned])',
                     'prove covers([0,0],[predicted,observed])',
                     ('refute' if p['mode']==0 else 'prove')+' covers([0,0],[0,observed])',
                     'prove covers([0,0,0,0,0],[1,accepted,clean,original,sections])']
        return ('\n'.join(self.lines)+'\n').encode()
def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('roster',choices=['E','U'])
    ap.add_argument('seed',type=int)
    ap.add_argument('suffix',choices=['ABC','CBA'])
    ap.add_argument('--ten',action='store_true',help='fixed five-step installation of a true seed')
    ap.add_argument('-o','--out',type=Path)
    args=ap.parse_args()
    goal=('ten' if args.ten else 'all')+args.roster+f'{args.seed:03d}'+args.suffix
    for p in plans():
        if p['label']==goal:
            program=Gate(p).run()
            if args.out:args.out.write_bytes(program)
            else:print(program.decode(),end='')
            break
    else:ap.error('not a declared seed/layout')
if __name__=='__main__':main()
