"""An independent check over the actual native tapes. No compiler imports."""
from collections import Counter
from functools import reduce
from operator import xor,or_
from pathlib import Path
import csv,json,lzma,re
D=Path('../../common')
a=json.loads((D/'clean.json').read_text())
ops=[None]+a['ops']
R=a['taps']['residents'][1]
n=len(ops)-1
P=a['phases']['Assemble'];end=a['phases']['First rollback']
assert (P,end,n)==(1682,3372,6776)
assert ops[1:]==ops[:0:-1] and ops[1:P+1]==ops[end:end-P:-1]
assert tuple(R)==tuple(range(69,75))
J=[36,20,11,4,2,1,128,64,512,256]
J8=[22,41,73,134,97,146,148,104]
E=[1,2,4,8,16,32]
U=[14,13,11,7,16,32]
def lin(L,x):return reduce(xor,(z for i,z in enumerate(L)if x>>i&1),0)
def xy(x,y,M=J):return (lin(M,x)&y).bit_count()%2
def port(f,p):
    return [7,32,0,4,10,18,38,62,64,128,256,512]+[32*(p>>j&1)for j in range(12)]+[
            f[j] if i==j else 0 for j in range(6)for i in range(6)]
def validate(f):
    text=lzma.decompress((D/'words'/('Frame'+('E'if f==E else 'U')+'.obl.xz')).read_bytes()).decode()
    lines=text.splitlines()
    assert lines[1].split('[')[1][:-1].split(',')==a['names']
    assert json.loads(lines[2].split('= ')[1])==[[xy(x,y)for y in port(f,1554)]for x in port(f,1554)]
    # Require literal agreement between each logical update and actual SSA.
    assert lines[4]=='nilp = other(targetp,targetp)'
    names=['nilp']+a['names']+['nilp']*(a['width']-a['boot'])
    names=names.copy();at=5
    prev={};aliases={}
    cuts={}
    for pc in range(1,n+1):
        k,d,u,*r=ops[pc]
        assert d>=a['boot'] and d not in [u]+r
        w='v'+str(pc)
        prev[pc]=names[d]
        x,y=names[u],names[d]
        if k=='C':
            v,z=[names[t]for t in r]
            block=[f'c{pc} = compare([{x}],[{v}])',f'a{pc} = read([nilp,{z}],c{pc})',f'{w} = other(a{pc},{y})']
        elif k=='T' and lines[at].startswith('t'):
            block=[f't{pc} = braid({x},{y})',f'{w} = read(t{pc},0)']
        else:block=[w+' = '+('turn' if k=='T' else 'other')+f'({x},{y})']
        assert block==lines[at:at+len(block)],(pc,block,lines[at:at+len(block)])
        aliases[pc]=block;at+=len(block)
        names[d]=w
        if str(pc) in a['views']:
            label,idx=a['views'][str(pc)]
            cuts[pc]=names.copy()
            view=['case set'+label+' = ['+','.join(names[j] for j in idx)+']','read '+label+' = compare(targetp,set'+label+')']
            if label=='sealed':
                view.extend([f'case outcome = [{names[idx[0]]}]','read passbit = compare(targetp,outcome)'])
            assert lines[at:at+len(view)]==view
            at+=len(view)
    assert lines[at].startswith('case trail') and names==a['trail'][-len(names):]
    return lines[:at],prev,aliases,cuts
def support():
    # Root-use epochs are bounded by the *specified* conversion opportunities.
    # With no initial ID at all, the first group is also a role occurrence.
    out={};roles=[];timelines={}
    _,_,blocks,_=validate(E)
    for stage in ('compare','turn','literal','expanded'):
        for dual in (False,True):
            bank={r:[] for r in R};j=0;ms=[]
            for i in range(1,n+1):
                k,d,u,*r=ops[i]
                def sample():
                    nonlocal j
                    j+=1
                    ms.append(i)
                if u in R:
                    assert k in ('T','C')
                    bank[u].append((j,i,0))
                if k=='C':
                    sample()
                    if u in R:
                        assert r==[1,u]
                        bank[u].append((j,i,1))
                    if stage in ('literal','expanded'):sample()
                elif k=='T' and stage!='compare':
                    sample()
                    # Optional non-atomic turn with an extra operand fetch
                    # between measurement and application.
                    if stage=='expanded':
                        if u in R:bank[u].append((j,i,1))
                        sample()
                    if stage in ('literal','expanded') and len(blocks[i])==2:sample()
                if str(i) in a['views']:
                    sample()
                    if i==end:sample()
            if dual:
                bank={'whole':sorted(sum(bank.values(),[]))}
            groups=[len(set(g for g,_,_ in v))for v in bank.values()]
            starts=[min(g for g,_,_ in v)for v in bank.values()]
            ends=[max(g for g,_,_ in v)for v in bank.values()]
            # One permanent switched copy can first be used in any later group.
            # A transient switch can strike a single unguarded group.
            out[stage+('_whole'if dual else '')]=dict(cuts=len(ms),uses=sum(map(len,bank.values())),
                  groups=groups,with_unknown_origin=sum(groups),since_ingress=sum(groups)-starts.count(0),
                  relative=sum(groups)-len(groups),
                  first=starts,last=ends,live_cuts=sum(ends),
                  splits=sum(y-x for x,y in zip(starts,ends)))
            if not dual:
                # For each candidate cut the map lists all actual roles whose
                # later-use identity would change. Separate the first cut
                # that touches the role from cuts preceding its first fetch.
                last=[g[-1][0] for g in bank.values()]
                late=sum(sum(i<=v for v in last)for i in range(1,len(ms)+1))
                assert late==sum(ends)
                timelines[stage]=dict(cuts=ms,uses=bank)
            if stage=='turn' and not dual:
                roles=bank
    assert all(len(v)==108 for v in roles.values())
    assert all(v[0][0]>0 for v in roles.values())
    Path('timelines.json').write_text(json.dumps(timelines,separators=(',',':'))+'\n')
    return out
def data():
    words=list(map(int,json.load(open(D/'peer/words.json'))['trace']))
    assert len(words)==512
    packet=sorted([r for r in csv.DictReader(open(D/'peer/packet.csv')) if r['leaves']],key=lambda r:int(r['leaves']))
    assert [int(r['leaves'])for r in packet]==list(range(4096))
    assert all(int(r['weight'])==1 for r in packet)
    w=[]
    for i in range(512):
        x=sum(words[(i+k)%512]<<j for j,k in enumerate([0,4,2,8,6,10,1,3]))
        w.append(x)
    for r in packet:
        x=w[int(r['phase'])]
        assert x==int(r['X8']) and x&63==int(r['X6']) and 1-2*((x&51).bit_count()%2)==int(r['four_slide'])
    assert Counter(int(r['phase'])for r in packet)==Counter({i:8 for i in range(512)})
    return w,packet
w,packet=data()
M=(1<<len(packet))-1
def bitset(xs):return sum(1<<i for i,q in enumerate(xs)if q)
first=bitset(int(r['name'])==286 for r in packet)
plus=bitset(r['four_slide']=='1' for r in packet)
assert first.bit_count()==512 and (first&plus).bit_count()==256
def pop(mask):
    p=(mask&first&plus).bit_count();m=(mask&first&~plus).bit_count()
    assert (mask&plus).bit_count()==8*p and (mask&~plus).bit_count()==8*m
    return [p,m]
def const(x):return [M*(x>>j&1) for j in range(10)]
def add(x,y):return [a^b for a,b in zip(x,y)]
def beta(x,y):
    # Contraction using explicit six base edges and extra hyperbolic pairs.
    return reduce(xor,((x[i]&y[j])^(x[j]&y[i])for i,j in [(0,2),(0,5),(1,2),(1,4),(2,3),(6,7),(8,9)]),0)
def diff(x,y):return reduce(or_,add(x,y),0)
def step(s,i):
    k,d,u,*r=ops[i]
    z=s[u]
    if k=='T':z=[v&beta0 for beta0 in [beta(z,s[d])]for v in z]
    if k=='C':z=[v&beta0 for beta0 in [beta(z,s[r[0]])]for v in s[r[1]]]
    s[d]=add(s[d],z)
    return reduce(or_,z)
def oracle(f):
    s=[const(z)for z in [0]+port(f,0)+[0]*(a['width']-a['boot'])]
    for j in range(12):s[13+j]=[0]*5+[bitset(i>>j&1 for i in range(4096))]+[0]*4
    return s
def payload(s):return [s[ops[i][2]] for i in range(P+1,P+9)]
def expected(f):
    x=[int(r['X6'])for r in packet];t=[int(r['Fx'])for r in packet]
    cols=[M,bitset(k&1 for k in x),bitset((k>>3^k>>5)&1 for k in x),M*(f==U)]
    return [[0]*5+[h]+[0]*4 for h in cols+[bitset(k>>j&1 for k in t)for j in range(4)]]
def census(f):
    validate(f)
    s=oracle(f);boot=s.copy()
    masks=[0];cost={k:[0,0,0]for k in 'XTC'}
    hits={}
    for i in range(1,n+1):
        k,d,u,*r=ops[i]
        if i<=P and u in R:hits[i]=s.copy()
        delta=step(s,i)
        masks.append(delta)
        z=cost[k]
        z[0]+=1;z[1]+=(delta&plus).bit_count();z[2]+=(delta&~plus).bit_count()
        if i==P:actual=payload(s)
        if i==end:
            assert s[a['base']:]==boot[a['base']:]
            assert actual==s[a['boot']:a['base']]==expected(f)
    assert s==boot and len(hits)==144
    assert masks[1:]==masks[:0:-1]
    # At each paired omission, suffix W^-1 is unchanged.
    # All explicit states at all three cuts coincide exactly iff payload does.
    profiles=[]
    for i,prior in hits.items():
        k,d,u,*r=ops[i]
        assert ops[end+1-i]==ops[i]
        for j in range(i+1,P+1):step(prior,j)
        changed=masks[i]
        bad=reduce(or_,(diff(x,y)for x,y in zip(actual,payload(prior))))
        refused=diff(actual[0],payload(prior)[0])
        assert not (bad&~changed or refused&~bad)
        profiles.append(dict(pc=i,mirror=end+1-i,role=u-R[0],kind=k,active=pop(changed),
                    hidden=pop(changed&~bad),refused=pop(refused),visible_pass=pop(bad&~refused)))
    def price(kind):
        here=[z for z in profiles if z['kind']==kind]
        def count(field):return [sum(z[field][i]for z in here)for i in range(2)]
        return dict(sites=len(here),active=count('active'),hidden=count('hidden'),
          refused=count('refused'),visible_pass=count('visible_pass'),
          always_hidden=[z['pc'] for z in here if sum(z['hidden'])==512],
          sometimes_hidden=sum(any(z['hidden'])for z in here))
    return dict(omissions=cost,T=price('T'),C=price('C')),profiles
def rank8():
    # A separate eight-bit access contract. Never projected from the six-bit echo.
    out={};actors=[23,142,178,212]
    for idx,f0 in enumerate([E,U]):
        key='EU'[idx];f=f0+[64,128]
        lines=(D/'access'/f'Transport{key}.obl').read_text().splitlines()
        data=[3]+f
        assert json.loads(lines[2].split('= ')[1])==[[xy(x,y,J8) for y in data]for x in data]
        def run():
            values=dict(zip(['x0']+['r'+str(i)for i in range(8)],[3]+f))
            values['nilp']=0
            uses=Counter();hit=0;middle=[]
            for row in lines:
                m=re.fullmatch(r'v(\d+) = (turn|other)\((\w+),(\w+)\)',row)
                if not m:continue
                pc,op,u,d=m.groups();pc=int(pc)
                p=values[u];q=values[d]
                if op=='turn' and u.startswith('r'):uses[u]+=1
                b=xy(p,q,J8)
                values[f'v{pc}']=q^(p if op=='other' else p*b)
                if op=='turn':
                    hit+=b
                    if 179<=pc<=186:middle.append([p,b,values[f'v{pc}']])
            return hit,middle,uses
        h,z,v=run()
        assert len(z)==8 and [a[0]for a in z]==actors+actors[::-1]
        assert z[3][2]==63 and z[7][2]==3
        assert v==Counter({'r'+str(i):6+2*(i==5)for i in range(8)})
        # General payload after preparation, with literal fixed actors.
        active=[]
        for x in w:
            y=x;mask=[]
            for actor in actors+actors[::-1]:
                b=xy(actor,y,J8);mask.append(b);y^=actor*b
                if len(mask)==4:assert y==lin(J8,x)
            assert y==x
            active.append(sum(mask))
        out[key]=dict(turns=90,active=h,root_uses=sum(v.values()),packet_turns=512*8,packet_active=sum(active))
    return out
if __name__=='__main__':
    result={'cuts':support(),'rank8':rank8()}
    for f in [E,U]:
        key='EU'[int(f==U)]
        result[key],rows=census(f)
        Path(key+'.json').write_text(json.dumps(rows,separators=(',',':'))+'\n')
    print('Checked all 4,096 active starts per bank, four cut models, all single omissions and 144 resident deletion pairs per frame.')
    Path('summary.json').write_text(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n')
