"""Native gate synthesis, commissioned profile acquisition and holdout replay."""
import argparse,ast,hashlib,itertools,json,os,re,subprocess as sp,tempfile
from functools import reduce
from operator import xor
from pathlib import Path

here=Path(__file__).resolve().parent
prior=here.parents[1]/'blueprint-derive'
labels='ABCDE'
def encode(x):return json.dumps(x,separators=(',',':'),sort_keys=True)
def show(v):return '['+','.join(map(str,v))+']'
def X(v):return reduce(xor,v,0)
def sha(data):return hashlib.sha256(data).hexdigest()
def dump(f,x): (out/f).write_text((x if isinstance(x,str) else encode(x)).rstrip()+'\n')
def load(p):return json.loads((prior/p).read_text())

# Every original instruction is replayed with exactly one polarity inverted.
receipts={}
def native(name,lines):
    body=('\n'.join(lines)+'\n').encode()
    (out/(name+'.obl')).write_bytes(body)
    with tempfile.TemporaryDirectory() as d:
        f=Path(d)/'guard.obl'
        def call(src,errors):
            f.write_bytes(src)
            proc=sp.run([os.environ['OBL'],'run',f],capture_output=True)
            assert proc.returncode==(0 if not errors else 2),(name,proc.stderr[:700],proc.stdout[-200:])
            p=json.loads(proc.stdout)['payload']
            assert p['input']['source_sha256']==sha(src)
            r=p['result']
            assert r['space']['rank']==8
            wrong=[i for i in r['judgments'] if not i['satisfied']]
            assert [i['index'] for i in wrong]==errors,(name,wrong[:1])
            return r
        r=call(body,[]);flips=[]
        for i,m in enumerate(re.finditer(rb'^(prove|refute)\b',body,re.M)):
            inv=body[:m.start()]+(b'refute' if m[0]==b'prove' else b'prove')+body[m.end():]
            assert call(inv,[i])['values']==r['values']
            flips.append(sha(inv))
        assert len(flips)==len(r['judgments'])>0
        receipts[name]=dict(source=sha(body),flips=flips,judgments=r['judgments'],values=sha(encode(r['values']).encode()))
        return r['values']

def B(x,y):
    return X((row&y).bit_count()%2 for i,row in enumerate(form) if x>>i&1)

def model(tag):
    roster=roots[tag]
    return ['model Commission {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',
        ' compare = '+show(sum(B(x,y)<<j for j,y in enumerate(roster)) for x in roster),'}']

def commission(t):
    # The schedule and chosen sockets are declared, not the resulting table or axis grades.
    path,slots=paths[t]
    names=['p'+str(i) for i in range(8)]+['silent']
    body=model(t)+['born = other(p0,p1)','silent = other(born,p6)']
    for i,(a,x) in enumerate(path):
        lhs,rhs=names[a],names[x]
        body.extend([f'touch{i} = compare([{lhs}],[{rhs}])',f't{i} = turn({lhs},{rhs})'])
        names[x]=f't{i}'
    aa=[names[i] for i in slots]
    q=[*body,'case paid = '+show(aa),'read entry = compare(p7,paid)']
    for i,name in enumerate(aa):q.append(f'read gram{i} = compare({name},paid)')
    q+=['prove covers([0,0],[1,compare([p0],[p1])])',
        'prove covers([0,0],[0,compare([born],[p6])])',
        'prove covers([0,0,0,0,0,0],[1,touch0,touch1,touch2,touch3,touch4])',
        'prove perp([gram0,gram1,gram2,gram3])']
    v=native('Commission'+t,q)
    def unpack(x):
        # The U and E bit coordinates are different bases. Check every native reading.
        y=X(r for j,r in enumerate(roots[t]) if x['coord']>>j&1)
        assert x['answers']==[B(y,r) for r in roots[t]]
        return y
    H=[unpack(v[a]) for a in aa]
    assert unpack(v['born'])==3 and unpack(v['silent'])==67
    info=dict(AXES=H,ROWS=form,P=v['entry'],GRAM=[v[f'gram{i}'] for i in range(5)])
    assert all(info['GRAM'][i][j]==(i!=j) for i,j in itertools.product(range(5),repeat=2))
    assert info['P'][4]==0 and X(H)==0 and len(set(info['P'][:4]))==2
    return (body,aa),info

def optimize(k,program):
    # Extract a small exact Boolean circuit by evaluating only the emitted local term.
    # All functions here are affine, affine plus one product, or conjunction cubes.
    def bit(expr):return f'bit({expr})'
    def var(i):return f'read({i})'
    def add(a,b):
        if 'bit(0)'==a:return b
        if 'bit(0)'==b:return a
        return f'other({a},{b})'
    def mul(a,b):return f'change({a},{b})'
    def eval_expr(expr):
        def rec(t,xs):
            f=t.func.id
            if f=='bit':return t.args[0].value
            if f=='read':return xs[t.args[0].value]
            i,j=(rec(a,xs) for a in t.args)
            assert f in ('change','other')
            return (i&j) if f=='change' else (i^j)
        t=ast.parse(expr,mode='eval').body
        return sum(rec(t,[(i>>j)&1 for j in range(k)])<<i for i in range(1<<k))
    cols={}
    for mask in range(1<<(k+1)):
        terms=[var(i) for i in range(k) if mask>>i&1]
        if mask>>k:terms.append(bit(1))
        expr=reduce(add,terms,bit(0))
        cols[eval_expr(expr)]=expr
    bits=eval_expr(program['expr'])
    # Möbius inversion certifies the multilinear degree.
    coeff=[(bits>>i)&1 for i in range(1<<k)]
    for i in range(k):
        for x in range(1<<k):
            if x>>i&1:coeff[x]^=coeff[x^(1<<i)]
    degree=max(i.bit_count() for i,v in enumerate(coeff) if v)
    if bits in cols:result=cols[bits]
    elif bits.bit_count()==1:
        j=bits.bit_length()-1
        result=reduce(mul,[var(i) if j>>i&1 else add(var(i),bit(1)) for i in range(k)])
    else:
        options=[]
        for a,b in itertools.combinations(cols,2):
            c=bits^(a&b)
            if c in cols:options.append(add(cols[c],mul(cols[a],cols[b])))
        result=min(options,key=lambda x:(x.count('other'),x))
    assert eval_expr(result)==bits and result.count('change')==degree-1
    return dict(expr=result,degree=degree,change=degree-1,arity=k,truth=bits)



def derive():
    # Fixed local obligations on complete truth domains, independent of instance data.
    specs={
        'odd':(3,lambda i,j,k:(i+j+k)%2),
        'carry':(3,lambda i,j,k:i+j+k>=2),
        'either':(2,lambda i,j:i or j),
        'neg':(1,lambda i:1-i),
        'trap':(3,lambda unfinished,openN,unusedN:not unfinished and not openN and unusedN),
        'marker':(3,lambda hit,used,equal:not hit and not used and equal),
        'paid':(4,lambda hit,full,phase,dead:hit and not full and phase and not dead),
        'phase':(2,lambda used,below:bool(used)!=bool(below))
    }
    lines=model('E')
    for j,(key,(k,f)) in enumerate(specs.items()):
        bits=list(itertools.product([0,1],repeat=k))
        args=[f'r{j}z{i}' for i in range(k)]
        lines.extend(f'read {r} = {show(c)}' for r,c in zip(args,zip(*bits)))
        lines.append(f'read a{j} = '+show(int(f(*v)) for v in bits))
        lines.append(f'd{j} = derive({show(args)},a{j})')
        lines.append(f'prove derive({show(args)},a{j})')
        lines.append(f'refute derive({show(args[:-1])},a{j})' if k>1 else f'refute covers([0,0],a{j})')
    vals=native('Derive',lines)
    defs={key:vals[f'd{i}'] for i,key in enumerate(specs)}
    dump('formulas.json',defs)
    defs={key:optimize(specs[key][0],v) for key,v in defs.items()}
    dump("optimal.json",defs)
    return {key:ast.parse(value['expr'],mode='eval').body for key,value in defs.items()}

class Circuit:
    def __init__(self):
        self.nodes={};self.memo={}
    def gate(self,op,a,b):
        a,b=sorted((a,b))
        if a==b:return a if op=='change' else 'zero'
        if 'zero' in (a,b):return 'zero' if op=='change' else (a if b=='zero' else b)
        if op=='change' and 'one' in (a,b):return a if b=='one' else b
        key=op,a,b
        if key not in self.memo:
            label='g'+str(len(self.nodes))
            self.memo[key]=label;self.nodes[label]=key
        return self.memo[key]
    def apply(self,name,*pins):
        def rec(t):
            op=t.func.id;args=t.args
            if op=='bit':return ('zero','one')[args[0].value]
            if op=='read':return pins[args[0].value]
            assert op in ['change','other'] and len(args)==2
            return self.gate(op,rec(args[0]),rec(args[1]))
        return rec(lib[name])
    def add(self,acc,row):
        out=[];carry='zero'
        for i,a in enumerate(acc):
            b=row[i] if i<len(row) else 'zero'
            out.append(self.apply('odd',a,b,carry))
            if i+1<len(acc):carry=self.apply('carry',a,b,carry)
        return out
    def join(self,op,*wires):
        f=self.gate if op in ('change','other') else self.apply
        return reduce(lambda a,b:f(op,a,b),wires)
    def neg(self,v):return self.apply('neg',v)
    def trap(self,low,high):
        ps=[i for i,b in enumerate(P[:4]) if b]
        ns=[i for i,b in enumerate(P[:4]) if not b]
        unfinished=self.neg(self.join('change',*(high[i] for i in ps)))
        openN=self.join('either',*(low[i] for i in ns))
        # Under not openN every N is either unused or closed.
        leftN=self.neg(self.join('change',*(high[i] for i in ns)))
        return self.apply('trap',unfinished,openN,leftN)
    def compile(self,fast=True):
        low=['lo'+str(i) for i in range(4)]
        high=['hi'+str(i) for i in range(4)]
        positives=[i for i in range(4) if P[i]]
        negatives=[i for i in range(4) if not P[i]]
        assert len(positives)==len(negatives)==2
        if fast:
            # On the balance surface floor(k/2)=closed P + distinct used N.
            u,v=(high[i] for i in positives)
            w,z=(self.join('other',low[i],high[i]) for i in negatives)
            carry=self.apply('carry',u,v,w)
            equal=self.join('other',carry,self.join('change',z,self.apply('odd',u,v,w)))
            # equal is the second binary digit of floor(k/2). Its only relevant
            # range is 0..2 (before E), where it detects k=4 exactly.
            phase=self.neg(self.join('change',self.neg('flag'),equal))
            left=self.neg(self.join('change',*(high[i] for i in negatives)))
        else:
            k=['zero']*4
            for i in range(4):k=self.add(k,[low[i],high[i]])
            equal=self.join('change',self.neg(k[0]),self.neg(k[1]),k[2],self.neg(k[3]))
            below=self.neg(self.apply('either',k[2],k[3]))
            phase=self.apply('phase','flag',below)
        out={'trap':self.trap(low,high)}
        for j in range(5):
            hit=self.join('other','one' if P[j] else 'zero',*(low[i] for i in range(4) if GRAM[j][i]))
            out['hit'+str(j)]=hit
            if j==4:
                adm=self.apply('marker',hit,'flag',equal)
            else:
                if fast:
                    # A first hit cannot enter the trap. A second hit by N
                    # leaves odd paid length. Only the final P closure can trap.
                    dead='zero'
                    if P[j]:
                        i,=[i for i in positives if i!=j]
                        dead=self.join('change',low[j],high[i],left)
                else:
                    L=low.copy();H=high.copy()
                    L[j]=self.neg(low[j]);H[j]=low[j]
                    dead=self.trap(L,H)
                out['dead'+str(j)]=dead
                out['pre'+str(j)]=self.apply('paid',hit,high[j],phase,'zero')
                adm=self.apply('paid',hit,high[j],phase,dead)
            out['permit'+str(j)]=adm
        return out


def rust(g,outputs,info,path='generated.rs'):
    # Prune unused outputs separately for admission and trap, then emit actual gates.
    lines=['// Emitted by guard/build.py from acquired pairings and native derive. No prefix rows.',
        'pub const AXES:[u8;5]='+show(info['AXES'])+';',
        'pub const ROWS:[u8;8]='+show(info['ROWS'])+';',
        'pub const P:[bool;5]='+encode(list(map(bool,P)))+';',
        'pub const GRAM:[[bool;5];5]='+encode([list(map(bool,r)) for r in GRAM])+';']
    cost={}
    for key,ws in [('trap',[outputs['trap']]),('admissions',[outputs['permit'+str(j)] for j in range(5)])]:
        live=set(ws)
        for name,(_,a,b) in reversed(g.nodes.items()):
            if name in live:live.update([a,b])
        args='c:[u8;4]'+(',flag:bool' if key=='admissions' else '')
        ret='[bool;5]' if key=='admissions' else 'bool'
        lines.append(f'pub fn {key}({args})->{ret}{{')
        lines.append('    debug_assert!(c.iter().all(|&v|v<=2));')
        for x,y in [('zero','false'),('one','true')]:
            if x in live:lines.append(f'    let {x}={y};')
        for i in range(4):
            for n,k in [('lo',1),('hi',2)]:
                if n+str(i) in live:lines.append(f'    let {n}{i}=c[{i}]=={k};')
        cnt={'other':0,'change':0}
        for name,(op,a,b) in g.nodes.items():
            if name in live:
                sym='^' if op=='other' else '&'
                lines.append(f'    let {name}={a}{sym}{b};')
                cnt[op]+=1
        lines.append('    '+(ws[0] if key=='trap' else show(ws)))
        lines.append('}');cost[key]=cnt
    lines+=['pub fn allows(c:[u8;4],e:bool,a:usize)->bool{a<5 && admissions(c,e)[a]}']
    dump(path,'\n'.join(lines))
    return cost

def panel(g,outputs,t,rows,collision=False):
    # The columns are a test of the emitted circuit. They are never synthesis inputs.
    body,names=programs[t]
    n=len(rows);prefix=[r['h'] for r in rows]
    L=body.copy()
    L.append('read zero = '+show([0]*n))
    L.append('read one = read([zero,'+show([1]*n)+'],compare([p0],[p1]))')
    L.append('read flag = '+show(int('E' in w) for w in prefix))
    for j,a in enumerate(labels[:4]):
        L.append(f'read lo{j} = '+show(w.count(a)%2 for w in prefix))
        L.append(f'read hi{j} = '+show(w.count(a)//2 for w in prefix))
    for name,(op,a,b) in g.nodes.items():L.append(f'read {name} = {op}({a},{b})')
    # Compare the sensor value on the submitted current profile. Recompute from
    # the eight roots by paid transports rather than accepting a profile ID.
    values={'':'p7'}
    for h in prefix:
        for k in range(1,len(h)+1):
            v=h[:k]
            if v in values:continue
            actor=names[labels.index(v[-1])]
            label=f'x{len(values)}'
            L.append(f'{label} = turn({actor},{values[v[:-1]]})')
            values[v]=label
    L.append('case actual = '+show(values[h] for h in prefix))
    for j,a in enumerate(names):
        L.append(f'read sensed{j} = compare({a},actual)')
        L.append(f'read hdiff{j} = other(sensed{j},'+outputs[f'hit{j}']+')')
        L.append(f'prove force(zero,0,hdiff{j},0)')
        L.append(f'read result{j} = '+outputs[f'permit{j}'])
    L.append('prove force(zero,0,'+outputs['trap']+',0)')
    if collision:
        # The two candidate destinations agree on grade and on the *entire*
        # projected code y. Source permission must be computed before projection.
        assert prefix==['AACBEB','CDDC']
        paid=[h.replace('E','') for h in prefix]
        parity='zero'
        for i in range(max(map(len,paid))):
            for a in range(4):
                item=f'item{i}a{a}'
                L.append(f'read {item} = '+show(int(s[i:i+1]==labels[a]) for s in paid))
                for b in range(a+1,4):
                    if i==0:continue
                    term=f'term{i}a{a}b{b}'
                    L.append(f'read {term} = other({parity},change({item},par{i-1}a{b}))')
                    parity=term
                prev=f'par{i-1}a{a}' if i else 'zero'
                L.append(f'read par{i}a{a} = other({prev},{item})')
        L.append(f'read paidphase = {parity}')
        L += ['read chooseC = [1,0]','read chooseE = [0,1]',
            'read ok = other(change(chooseC,result2),change(chooseE,result4))',
            'read localok = other(change(chooseC,'+outputs['pre2']+'),change(chooseE,result4))',
            'read deadend = change(chooseC,'+outputs['dead2']+')',
            'read etag = other(flag,chooseE)',
            'read cross = change(chooseC,lo3)',
            'read closedC = other(hi2,change(chooseC,lo2))',
            'read y1 = other(hi1,hi3)',
            'read y2 = other(closedC,other(paidphase,cross))',
            'read y3 = other(hi0,other(hi1,closedC))',
            'read packed = change(change(etag,y1),change(y2,y3))',
            'prove force(zero,0,localok,1)','prove force(zero,0,packed,1)',
            'prove force(chooseC,1,deadend,1)','prove force(chooseC,1,ok,0)',
            'prove force(chooseE,1,ok,1)','prove force(packed,1,ok,"free")',
            'refute covers(packed,ok)','refute derive([etag,y1,y2,y3],ok)']
        a,b=values[prefix[0]],values[prefix[1]]
        L += [f'candidateC = turn({names[2]},{a})',f'candidateE = turn({names[4]},{b})',
              'case candidates = [candidateC,candidateE,p7]',
              *[f'read same{j} = compare(p{j},candidates)' for j in range(8)],
              'refute perp('+show(f'same{i}' for i in range(8))+')']
    else:
        for j in range(5):
            L.append(f'read mismatch{j} = other(result{j},'+show(int(r['next'][j]>=0) for r in rows)+')')
            L.append(f'prove force(zero,0,mismatch{j},0)')
        # Equal source grade before and after the stationary E offer.
        L+=['read beforeafter = '+show(int(h in ['ABCD','ABCDE']) for h in prefix),
             'prove force(beforeafter,1,result4,"free")','refute covers(sensed4,result4)']
    v=native(('Collision' if collision else 'Gate')+t,L)
    if collision:
        assert v['candidateC']['coord']==v['candidateE']['coord']==128
        assert v['ok']==[0,1] and v['deadend']==[1,0]
        assert all(len(set(v[f'same{i}']))==1 for i in range(8))
        for w in prefix:
            u=w.replace('E','')
            assert sum(x>y for i,x in enumerate(u) for y in u[i+1:])%2==0
        return
    ans=[]
    for i,h in enumerate(prefix):
        code=0 if not h else v[values[h]]['coord']
        x=128 if not h else X(r for j,r in enumerate(roots[t]) if code>>j&1)
        assert x==rows[i]['g']
        ans.append([h,[v[f'result{j}'][i] for j in range(5)]])
    return ans

def main():
    global out,form,roots,paths,P,GRAM,programs,lib
    if not __debug__:raise RuntimeError('enable Python assertions')
    parser=argparse.ArgumentParser()
    parser.add_argument('--out',type=Path,default=here/'run')
    parser.add_argument('--synthesize-only',action='store_true')
    args=parser.parse_args()
    out=args.out.resolve();out.mkdir(exist_ok=True,parents=True)
    data=load('contract.json');form=data['form'];roots=data['roots']
    paths={k:(v['path'],v['slots']) for k,v in load('evidence/installation.json')['paths'].items()}
    programs={};info={}
    for t in 'EU':programs[t],info[t]=commission(t)
    assert info['E']==info['U']
    info=info['E'];P=info['P'];GRAM=info['GRAM']
    dump('export.json',info)
    lib=derive()
    g=Circuit()
    outputs=g.compile()
    cost=rust(g,outputs,info)
    general=Circuit()
    slower=rust(general,general.compile(False),info,'reference.rs')
    dump('reference-cost.json',slower)
    dump('cost.json',cost)
    print('E/U agreed on commissioned axes',info['AXES'],'entry',P)
    print('Derived gate count',cost,'unreduced',slower)
    for t in 'EU':panel(g,outputs,t,[dict(h='AACBEB'),dict(h='CDDC')],True)
    print('AACBEBC denied and CDDCE admitted before projection, both candidate grade 128, y=1111.')
    if not args.synthesize_only:
        # Only here can prior prefix outcomes be inspected.
        rows=load('evidence/atlas.json')['rows']
        eu=[panel(g,outputs,t,rows) for t in 'EU']
        assert eu[0]==eu[1]
        dump('answers.json',eu[0])
        print('Held-out prefixes per roster',len(rows),'offers',5*len(rows),'admitted',sum(sum(w) for _,w in eu[0]))
        from lower import lower
        lower(eu[0])
        with tempfile.TemporaryDirectory() as d:
            work=Path(d)
            for f in (out/'generated.rs',out/'reference.rs',here/'check.rs'):
                (work/f.name).write_bytes(f.read_bytes())
            sp.run(['rustc','-O','-Dwarnings','--edition=2021','check.rs'],check=True,cwd=work)
            probe=''.join(h+' '+''.join(map(str,y))+'\n' for h,y in eu[0])
            print(sp.check_output([work/'check'],input=probe.encode()).decode().strip())
    dump('native.json',receipts)
    print('Programs',len(receipts),'individually inverted judgments',sum(len(t['flips']) for t in receipts.values()))
if __name__=='__main__':main()
