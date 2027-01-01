"""Blueprint 23. Compile from eight named grades. No grade→port conversion."""
from pathlib import Path
from functools import reduce
from operator import xor
from itertools import combinations
import argparse,hashlib,json,re
from collections import Counter
BASE=Path(__file__).resolve().parent
ROWS=[22,41,73,134,97,146,148,104]
H=[36,96,67,99,100]
PAIRS=[(6,33),(9,18),(105,106),(151,255)]
WIDTH=8
MODES=['terminal','temporal','implicit']
OPEN={'E':[(8,5),(0,1),(5,1),(1,2),(2,6)],'U':[(8,5),(5,3),(3,6),(0,1),(5,1)]}
ENC={'E':[(0,1),(1,3),(4,3),(3,6),(6,2),(2,1),(1,5)],
     'U':[(1,0),(4,2),(2,6),(6,3),(3,0),(3,5)]}
SLOT={'E':[6,1,8,5,2],'U':[6,1,8,5,3]}
IMAGE={'E':[3,2,5,1,6],'U':[2,0,5,3,6]}
TARGET={'E':[1,96,100,8,16,99,36,128,67],'U':[14,96,11,100,16,99,36,128,67]}
def initial(t):return ([1,2,4,8] if t=='E' else [14,13,11,7])+[16,32,64,128]
def B(x,y):return sum((row&y).bit_count() for i,row in enumerate(ROWS) if x>>i&1)&1
def rows(v):return [sum(B(x,y)<<i for i,y in enumerate(v)) for x in v]
def coords(x):return [B(x,t) for p,r in PAIRS for t in (r,p)]
def cross(a,b):return sum(i*j for i,j in zip(coords(a)[1::2],coords(b)[::2]))&1
def digest(s):return hashlib.sha256(s).hexdigest()
def arr(xs):return '['+','.join(map(str,xs))+']'
def par(xs):return reduce(lambda a,b:f'other({a},{b})',xs)
def cmp(a,b):return f'compare([{a}],[{b}])'
def eq(a,b):
    assert len(a)==len(b)
    return 'covers('+arr([0]*(1+len(a)))+',other('+arr([0]+list(a))+','+arr([0]+list(b))+'))'
def histories():
    def rec(x,w):
        if len(w)==4 and B(x,100):return
        if len(w)==8:
            assert x==128
            yield w
        else:
            for a,y in zip('ABCD',H):
                if w.count(a)<2 and B(x,y):yield from rec(x^y,w+a)
    yield from rec(128,'')
def negative(word):return sum(x>y for i,x in enumerate(word) for y in word[i+1:])%2
def name(t,w,m,f):return f'{t}{w}_{m}'+(f'_flip{f}' if f>=0 else '')
class Machine:
    def __init__(self,t,w,m,f=-1):
        assert t in OPEN and w in tuple(histories()) and m in MODES and f in range(-1,8)
        self.t,self.seq,self.mode,self.fault=t,w,m,f
        self.label=name(t,w,m,f)
        self.p=[f'p{i}' for i in range(8)]
        self.x=self.p[:];self.y=self.p[:]
        self.w=[f'w{i}' for i in range(8)]
        self.lines=['model Original {',' port '+arr(self.p),' compare = '+arr(rows(initial(t))),'}']
        self.G='compare'
        self.stage='chart';self.cost={}
        self.guards=[];self.step=0;self.nd=0
        self.events=[]
        self.z='0'
    def let(self,n,e):
        self.lines.append(f'{n} = {e}')
        c=self.cost.setdefault(self.stage,Counter())
        c['assign']+=1
        for op in re.findall(r'([a-z]+)\(',e):
            if op=='turn':op='graph' if n.startswith('G') else 'profile'
            if op=='enact':op='inv' if '"inv"' in e else 'sign' if '"sign"' in e else 'mul'
            c[op]+=1
        return n
    def check(self,n,a,b):
        self.guards.append(self.let(n,eq(a,b)))
    def snapshot(self,n,x,v):
        self.check(n,[cmp(a,'dual'+str(j)) for a in x for j in range(8)],[b for a in v for b in coords(a)])
    def chart(self):
        self.let('unit','word("IIII")');self.let('minus','word("-IIII")')
        orig=initial(self.t)
        for i,d in enumerate(t for p,r in PAIRS for t in (r,p)):
            m=next(m for m in range(1,256) if reduce(xor,[x for j,x in enumerate(orig) if m>>j&1])==d)
            self.let(f'dual{i}',par([f'p{j}' for j in range(8) if m>>j&1]))
            self.let(f'axis{i}','word("'+'I'*(i//2)+'XZ'[i%2]+'I'*(3-i//2)+'")')
        bits=[]
        for j in range(8):
            last='unit'
            for k in range(8):
                b=self.let(f'b{j}k{k}',cmp(f'p{j}',f'dual{k}'))
                bits.append(b)
                last=self.let(f'w{j}' if k==7 else f'build{j}k{k}',f'enact({last},read([unit,axis{k}],{b}))')
        self.check('roots',bits,[b for a in orig for b in coords(a)])
        self.check('gram',[cmp(f'p{i}',f'p{j}') for i,j in combinations(range(8),2)],
                   [B(orig[i],orig[j]) for i,j in combinations(range(8),2)])
    def install(self):
        self.stage='open'
        self.check('parentHit',[cmp('p0','p1')],[1])
        self.x.append(self.let('junction','produce(p0,p1)'))
        self.w.append(self.let('joined','enact(w0,w1)'))
        self.snapshot('born',[self.x[8]],[3])
        self.check('quiet',[cmp('p6','junction')],[0])
        self.x[8]=self.let('mobile','other(junction,p6)')
        self.w[8]=self.let('mobileWord','enact(joined,w6)')
        self.snapshot('crossed',['mobile'],[67])
        self.stage='install'
        for n,(i,j) in enumerate(OPEN[self.t]):self.shear(n,i,j,False)
        self.snapshot('installed',self.x,TARGET[self.t])
    def shear(self,k,i,j,undo):
        a,b=self.x[i],self.x[j]
        u,v=self.w[i],self.w[j]
        h=self.let(f'gate{k}',cmp(a,b));self.guards.append(h)
        self.x[j]=self.let(f'role{j}i{k}',f'turn({a},{b})')
        if undo:u=self.let(f'inverse{k}',f'enact({u},"inv")')
        self.w[j]=self.let(f'live{j}i{k}',f'enact({v},read([unit,{u}],{h}))')
    def graph(self,i,j):
        self.nd+=1
        k=self.nd
        a,b=self.y[i],self.y[j]
        h=self.let(f'edge{k}',cmp(a,b))
        self.G=self.let(f'G{k}',f'turn(p{i},p{j},{self.G})')
        self.y[j]=self.let(f'rail{j}v{k}',f'turn({a},{b})')
        self.events.append((i,j))
        return h
    def encode(self):
        self.stage='encode'
        for i,j in ENC[self.t]:self.guards.append(self.graph(i,j))
        self.axes=[self.x[j] for j in SLOT[self.t]]
        self.words=[self.w[j] for j in SLOT[self.t]]
        y=self.y
        self.let('shift',par([y[j] for j in IMAGE[self.t]]))
        self.let('dualShift',par([y[j] for j in ([0,2] if self.t=='E' else [1,4,5])]))
        self.dec=[self.let('actor'+str(l),f'other({y[i]},shift)') for l,i in enumerate(IMAGE[self.t])]
        ext=[y[0],par([y[i] for i in [1,2,3,4]])] if self.t=='E' else [par([y[i] for i in [0,1,3]]),par([y[i] for i in [2,4]])]
        decoded=[ext[0],self.dec[1]]+([self.dec[4],ext[1]] if self.t=='E' else [ext[1],self.dec[4]])+[y[4],self.dec[3],self.dec[0],y[7],self.dec[2]]
        self.snapshot('image',decoded,TARGET[self.t])
        self.snapshot('axesMatch',[f'other({a},{d})' for a,d in zip(self.axes,self.dec)],[0]*5)
        self.check('incidences',[cmp(self.axes[i],self.axes[j]) for i,j in combinations(range(5),2)],[1]*10)
        self.check('startRow',[cmp(a,self.x[7]) for a in self.axes],[1,0,1,0,0])
        for i,b in [(2,3),(3,4),(4,2)]:
            self.let(f'probe{i}',f'other({self.axes[0]},{self.axes[b]})')

    def witness(self):
        self.stage='reference'
        if self.mode=='temporal':
            self.let('early','enact(w7,"sign")')
        else:
            self.let('witnessGrade',f'produce(p7,{self.axes[0]})')
            self.let('witnessWord',f'enact(w7,{self.words[0]})')
            self.snapshot('positiveChild',['witnessGrade'],[164])
            if self.mode=='implicit':
                # Consume the opened relation. Subsequent uses of w7 are as live input only.
                self.let('reverseParent',f'enact(w7,{self.words[0]})')
                self.let('reverseJoint','enact(reverseParent,"inv")')
                self.link=self.let('link0','enact(reverseJoint,witnessWord)')
        self.entrySelf=self.x[7]
    def contact(self,k,l):
        self.stage='service'
        e=self.graph(IMAGE[self.t][l],7)
        x,u=self.x[7],self.w[7]
        a,w=self.axes[l],self.words[l]
        live=self.let(f'live{k}',cmp(a,x))
        self.check(f'aligned{k}',[live],[e])
        h=self.let(f'h{k}',f'change({e},{live})')
        self.let(f'stale{k}',cmp(f'p{IMAGE[self.t][l]}','p7'))
        self.let(f'raw{k}',f'turn({a},{x})')
        y=self.y[7]
        # Extract B(dualShift,y) * shift through two legal profile turns.
        f=self.let(f'f{k}',f'turn(dualShift,{y})')
        self.let(f'mask{k}',f'other({f},turn(shift,{f}))')
        self.x[7]=self.let(f'target{k}',f'other({y},mask{k})')
        # The decoded target is the next input, including after a refusal.
        self.snapshot(f'equal{k}',[f'other(target{k},raw{k})'],[0])
        g=self.let(f'factor{k}',f'enact(unit,read([unit,{w}],{h}))')
        before=self.let(f'contact{k}',f'enact({u},{g})')
        # The only fault site in an injected run. Predictor and reference receive no flag.
        fault=(k!=5 and self.fault==k-1-int(k>5))
        self.w[7]=self.let(f'out{k}',f'enact({before},minus)' if fault else before)
        if l in (2,3,4):
            r=self.let(f'tap{k}',cmp(x,f'probe{l}'))
            self.z=self.let(f'z{k}',f'other({self.z},change({h},{r}))')
        if self.mode=='implicit':
            inv=self.let(f'rev{k}',f'enact(out{k},"inv")')
            defect=self.let(f'defect{k}',f'enact({inv},{u},{g})')
            self.link=self.let(f'link{k}',f'enact({self.link},{defect})')
        if k in (2,7):
            self.let(f'parity{k}',cmp(self.x[7],self.x[4]))
            for j in range(2):self.let(f'track{k}a{j}',cmp(self.x[7],self.axes[j]))
    def meter(self):
        self.stage='receipt'
        self.let('predicted',self.z)
        self.let('twoCut','other(parity2,parity7)')
        self.let('fourCut','[track2a0,track2a1,track7a0,track7a1]')
        self.check('allHits',[f'h{i}' for i in range(1,10)],[1,1,1,1,0,1,1,1,1])
        self.let('refused','other(h5,1)')
        self.snapshot('backToStart',[self.x[7]],[128])
        self.stage='readout'
        if self.mode=='temporal':
            self.let('late','enact(out9,"sign")')
            self.let('observed','other(early,late)')
        else:
            held='witnessWord'
            if self.mode=='implicit':
                self.let('idealEnd','enact(unit,read([unit,minus],predicted))')
                self.let('rebuiltX',f'enact(out9,{self.link},idealEnd)')
                held=self.let('rebuiltChild',f'enact(rebuiltX,{self.words[0]})')
            self.let('refInv',f'enact({held},"inv")')
            self.let('relation',f'enact(refInv,out9,{self.words[0]})')
            self.let('observed','enact(relation,"sign")')
        self.let('mismatch','other(observed,predicted)')
        self.stage='repair'
        self.w[7]=self.let('fixed','enact(out9,read([unit,minus],observed))')
        if self.mode!='temporal':
            self.let('closeRelation',f'enact(refInv,fixed,{self.words[0]})')
            self.check('closeGrade',[cmp(f'other(witnessGrade,other({self.x[7]},{self.axes[0]}))',f'dual{i}') for i in range(8)],[0]*8)
            self.check('closeSign',['enact(closeRelation,"sign")'],[0])
        else:self.check('timeRestored',['enact(fixed,"sign")'],['early'])
    def restore(self):
        self.stage='decode'
        for i,j in reversed(ENC[self.t]):self.guards.append(self.graph(i,j))
        self.snapshot('unpacked',self.y,initial(self.t))
        self.stage='restore'
        for k,(i,j) in enumerate(reversed(OPEN[self.t]),5):self.shear(k,i,j,True)
        self.stage='close'
        self.check('quietBack',[cmp(self.x[8],self.x[6])],[0])
        self.let('childBack',f'other({self.x[8]},{self.x[6]})')
        self.let('invSix',f'enact({self.w[6]},"inv")')
        self.let('backWord',f'enact({self.w[8]},invSix)')
        self.let('parentsNow',f'enact({self.w[0]},{self.w[1]})')
        self.let('invParents','enact(parentsNow,"inv")')
        self.let('release','enact(invParents,backWord)')
        self.check('sameChild',['enact(release,"sign")'],[0])
        self.snapshot('matches',[f'other(childBack,other({self.x[0]},{self.x[1]}))'],[0])
        self.snapshot('original',self.x[:8],initial(self.t))
        self.check('signedRoots',[f'enact({w},"sign")' for w in self.w[:8]],[0]*8)
        self.let('valid',eq(self.guards,[1]*len(self.guards)))
        self.let('read packet','[valid,refused,predicted,observed,mismatch,sameChild,original,signedRoots]')
    def run(self):
        self.chart();self.install();self.encode();self.witness()
        for k,l in enumerate(self.seq[:4]+'E'+self.seq[4:],1):
            self.contact(k,ord(l)-65)
        self.meter();self.restore()
        self.lines+=['prove covers([0,0,0,0],[1,valid,original,signedRoots])',
                     'refute covers([0,0],[1,h5])',
                     'prove covers([0,0,0,0],[0,other(predicted,'+str(negative(self.seq))+'),other(mismatch,'+str(int(self.fault>=0))+'),other(observed,'+str(negative(self.seq)^int(self.fault>=0))+')])']
        return ('\n'.join(self.lines)+'\n').encode()
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('bank',choices=['E','U'])
    parser.add_argument('word',help='eight successful letters, E inserted after the first four')
    parser.add_argument('mode',choices=MODES)
    parser.add_argument('--fault',type=int,choices=range(-1,8),default=-1)
    a=parser.parse_args()
    if a.word not in tuple(histories()):parser.error('illegal history')
    print(Machine(a.bank,a.word,a.mode,a.fault).run().decode(),end='')
