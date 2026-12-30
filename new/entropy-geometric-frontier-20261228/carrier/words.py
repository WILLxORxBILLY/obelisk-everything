"""Compose native threshold, star and routing tables on the two signed repairs."""
import csv, hashlib, json, sys
from collections import Counter, defaultdict
from itertools import product
from fractions import Fraction as Q
from pathlib import Path

if not __debug__: raise RuntimeError("enable assertions")
root=Path(__file__).resolve().parent
previous=root.parent/'signed'
examples=['Triple','Threshold','Steer']

def build(name):
    if name=='Triple':
        # Both kinds of leaf use the same three-leaf restriction, permuting coordinates.
        return (previous/'Triad.obl').read_text().replace('model Triad','model Triple')
    if name=='Threshold':
        return (previous/'Bin.obl').read_text().replace('model Bin','model Threshold')
    assert name=='Steer'
    def col(k,L):return 'read '+k+' = ['+','.join(map(str,L))+']\n'
    return ('# Gate is a supplied bit, invariant on the dispatched transpositions.\n'
            'model Steer { case 16 }\n'+col('one',[1]*16)+''.join(col(k,v) for k,v in
            zip(('gate','middle','high','sign'),zip(*product(range(2),repeat=4)))))+"""read zero = other(sign,sign)
read visible = change(other(gate,one),change(middle,other(sign,high)))
read hidden = change(gate,other(one,change(middle,high)))
read nextSign = other(sign,other(hidden,visible))
read nextHigh = other(high,visible)
read visibleAgain = change(other(gate,one),change(middle,other(nextSign,nextHigh)))
read hiddenAgain = change(gate,other(one,change(middle,nextHigh)))
read backSign = other(nextSign,other(hiddenAgain,visibleAgain))
read backHigh = other(nextHigh,visibleAgain)
prove force(zero,0,change(hidden,visible),0)
prove force(zero,0,other(visibleAgain,visible),0)
prove force(zero,0,other(hiddenAgain,hidden),0)
prove force(zero,0,other(sign,backSign),0)
prove force(zero,0,other(high,backHigh),0)
refute covers([middle,high,sign],nextSign)
refute covers([middle,high,sign],nextHigh)
prove derive([nextSign,sign,visible],hidden)
prove derive([nextHigh,high],visible)
"""

if __name__=='__main__':
    for k in examples:
        f=root/(k+'.obl')
        if sys.argv[1:]==['--write']:f.write_text(build(k))
        assert f.read_text()==build(k)

def abi(columns,keys):
    n=len(columns[keys[0]])
    result={tuple(columns[k][a] for k in keys):a for a in range(n)}
    assert len(result)==n==2**len(keys)
    return result

def raw(t):
    rows=abi(t,['g0','g1','g2'])
    def bits(x,j):return [(x>>k)&1 for k in j]
    def parity(x,idx):return t['before'][rows[tuple(bits(x,idx))]]
    def turn(x,k):
        idx=[k]+[b for b in (range(9,12) if k>=9 else [2,5,8]) if b!=k]
        i=rows[tuple(bits(x,idx))]
        value=x
        for a,b in enumerate(idx):
            value^=(t['k'+str(a)][i]^t['g'+str(a)][i])<<b
        assert value==x^(1<<k)
        return value
    active,commands={},{}
    for x in range(4096):
        r=sum(parity(x,[j,j+3,j+6])<<j for j in range(3))
        neg=parity(x,[9,10,11])^(r.bit_count()%2)
        j=256*r+(x&63)+64*(x>>10)
        assert neg==x.bit_count()%2
        active[x]=(j,neg)
        commands[x]={'hold':x,'c0':turn(x,9),'c1':turn(x,10),'c2':turn(x,11),'z8':turn(x,8)}
    assert len(set(active.values()))==4096
    for x,(j,n) in active.items():
        for actor,delta in [('c0',0),('c1',64),('c2',128),('z8',1024)]:
            assert active[commands[x][actor]]==(j^delta,1-n)
    return active,commands

def compose(out):
    for name in examples:assert (root/(name+'.obl')).read_text()==build(name)
    t,b,s=[out[k] for k in examples]
    active,cmd=raw(t)
    steps=abi(b,['x','y','lo','register'])
    steer=abi(s,['gate','middle','high','sign'])
    def lt(x,y):
        test=0
        for k in range(11):
            test=b['less'][steps[x>>k&1,y>>k&1,test,0]]
        assert test==(x<y)
        return test
    thresholds=(544,578,979,1024,1056,1103,1581)
    cmp={j:{v:lt(j,v) for v in thresholds} for j in range(2048)}
    def record(H,j,neg,label,align=False):
        if H==13:return 'A' if not neg or lt(label,7) else 'hidden-'
        c=cmp[j]
        if not neg:return 'A' if c[1056] else 'B'
        if c[578]:return 'A'
        is_B=(c[1581] and not c[1056]) if align else c[1103]
        return 'B' if is_B else 'hidden-'
    def flat(H,i):
        if lt(i,16 if H==1 else 24):return 'A'
        return 'B' if lt(i,25 if H==1 else 24) else 'F'+str(i)

    def guard(mode,H,j,neg,label):
        if mode=='none':return 0
        if H==13:
            if mode=='independent':return int(lt(label,6) or (lt(label,7) and cmp[j][1024]))
            return lt(label,7)
        if mode in ('name','signed'):return int(j<512)
        if mode in ('c0','aligned'):
            c=cmp[j]
            return int(c[578] or (not c[1056] and c[1581 if mode=='aligned' else 1103]))
        # Canonical negative endpoint k of the incident hidden edge.
        delta=64 if mode=='c1' else 128
        k=j if neg else j^delta
        h=cmp[k]
        hidden=h[544 if mode=='independent' else 578] or (h[1103] and not cmp[k^delta][1056])
        if mode=='both' and (j>>9&1) and (neg^(j>>10)):
            # Potential visible edge. Gate zero activates it, one excludes it.
            v=cmp[j if neg else j^1024]
            return int(v[578] or not v[1024])
        return int(hidden)

    traces=[]
    def process(H,mode):
        packed=['?']*(4096*H)
        aligned=mode=='aligned'
        weighted,atoms,grouped,transfers=Counter(),Counter(),Counter(),Counter()
        observations=defaultdict(set)
        actions={}
        def count(i,x,neg,R,w):
            weighted[R,neg]+=w
            atoms[R,neg]+=1
            grouped[i,x,(-1)**neg,R]+=w
        for a in range(H):
            for i in range(286):
                count(i,0,int(i>=269),flat(H,i),512)
            for x,(j,n) in active.items():
                r=j>>8
                R=record(H,j,n,a,aligned)
                count(286+r,2*(j%256)+n,n,R,1)
                g=guard(mode,H,j,n,a)
                mid=(r>>1)&1 if mode=='both' else int(mode=='signed' and r%4==3)
                if H==1 and mode=='independent':
                    v=cmp[j if n else j^1024]
                    mid=int(not v[578] and v[979])
                u=steer[g,mid,r>>2,n]
                actor='hold'
                if s['visible'][u]:actor='z8'
                if s['hidden'][u]:actor={'c1':'c1','both':'c2','c2':'c2'}.get(mode,'c0')
                if H==1 and mode=='independent' and actor=='c0':actor='c2'
                offset=['hold','c0','c1','c2','z8'].index(actor)
                packed[4096*a+2*j+n]=chr(65+offset+5*['A','B','hidden-'].index(R))
                y=cmd[x][actor]
                k,m=active[y]
                assert (s['nextSign'][u],s['nextHigh'][u])==(m,k>>10)
                assert R==record(H,k,m,a,aligned)
                assert g==guard(mode,H,k,m,a)
                assert s['visibleAgain'][u]==s['visible'][u] and s['hiddenAgain'][u]==s['hidden'][u]
                actions[x,a]=y,a
                observations[r,n].add(actor)
                if n!=m:transfers[R,actor]+=1
        assert all(actions[outcome]==source for source,outcome in actions.items())
        assert len(actions)+286*H==4382*H
        assert max(map(len,observations.values()))<=(3 if mode=='independent' else 2)
        if mode in ('name','signed'):
            assert max(map(len,observations.values()))==1
        changes=sum((active[x][0]>>8)!=(active[y][0]>>8) for (x,a),(y,b) in actions.items())
        assert changes==dict(both=892,signed=512,independent=802 if H==1 else 0).get(mode,0)
        if not aligned:
            file=previous/'atlas'/f'partition{H}.csv'
            digest=hashlib.sha256(file.read_bytes()).hexdigest()
            assert digest=={1:'b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb',
                            13:'b31511e6408b1c9b9683607670367b896fbfaeae2c3dcdecb4b1965411758f74'}[H]
            with file.open() as f:
                fixture=Counter()
                for i,k,sign,w,R in list(csv.reader(f))[1:]:
                    fixture[int(i),int(k),int(sign),R]+=int(w)
                assert grouped==fixture
        total=150528*H
        labels={R for R,n in weighted}
        mean={R:Q(weighted[R,0]-weighted[R,1],weighted[R,0]+weighted[R,1]) for R in labels}
        U=sum((1-mean[R]**2)*v for (R,n),v in weighted.items())/total
        assert U==Q(4,147) and sum(weighted.values())==total
        assert sum(mean[R]*(1-mean[R]**2)*v for (R,n),v in weighted.items())==total*U*Q(6,7)
        pairs=sum(transfers.values())//2
        p=Q(2*pairs,total)
        assert pairs==dict(none=0,name=512,signed=768,independent=1024*H,c0=625 if H==1 else 14336,c1=642,c2=657,both=1103,aligned=1103)[mode]
        # Evaluate the squared error independently on the moved and unmoved fibres.
        mse=Q()
        for (R,n),v in weighted.items():
            flips=sum(k for (r,a),k in transfers.items() if R==r)//2
            mse+=flips*4*mean[R]**2+(v-flips)*4*((-1)**n-mean[R])**2
        assert mse/total==4*(U-p)
        # Posterior loss for two separate readouts of the same step.
        flag_loss=sign_loss=0
        for R,m in mean.items():
            if abs(m)==1:continue
            w=weighted[R,0]+weighted[R,1]
            pR=Q(sum(k for (r,a),k in transfers.items() if R==r),w)
            delta=1-m*m
            flag_loss+=Q(w,total)*m*m*pR/(1-pR)
            sign_loss+=Q(w,total)*(delta-2*pR)**2/delta
            if mode=='independent':
                assert pR*2==delta
                for n in (0,1):
                    assert pR*w*w==2*weighted[R,n]*weighted[R,1-n]
        assert (flag_loss>0)==(pairs>0)
        assert (sign_loss==0)==(mode=='independent')
        if pairs==(1103 if H==1 else 14336):assert U-flag_loss==p
        countR=Counter()
        for (R,n),v in atoms.items():countR[R]+=v
        row=dict(H=H,mode=mode,pairs=pairs,pivot=str(p),mse=str(mse/total),mass=total,
                 mixed={R:dict(weights=[weighted[R,n] for n in range(2)],atoms=[atoms[R,n] for n in range(2)],
                               pairs={a:k//2 for (r,a),k in transfers.items() if r==R})
                        for R in sorted(labels) if abs(mean[R])<1},
                 max_fibre=max(countR.values()),max_signed_fibre=max(atoms.values()))
        print('H',H,mode,'checked',4382*H,'atoms, pairs',pairs,'p',p,'MSE',mse/total,'receipts',row['max_fibre'],row['max_signed_fibre'])
        if mode=='independent':
            row.update(flag_loss=str(flag_loss),sign_loss=str(sign_loss),changed_addresses=changes)
            print('Public pivot loss',flag_loss,'public next-sign loss',sign_loss,'changed addresses',changes)
        assert '?' not in packed
        traces.append(dict(H=H,mode=mode,actions=''.join(packed)))
        return row

    rows=[process(H,mode) for H,modes in [(1,['none','name','c0','c1','c2','both','aligned']),(13,['none','c0'])] for mode in modes]
    rows.append(process(1,'signed'))
    readout=[process(H,'independent') for H in (1,13)]
    assert rows[5]['mixed']['B']['pairs']=={'c2':79,'z8':446}
    assert sum(record(1,j,n,0)!=record(1,j,n,0,True) for j,n in active.values())==956
    # All possible capacities when reassigning the negative active labels.
    for q in range(1104):
        B=min(525,q//2)
        A=q-B
        N=(['A']*A+['B']*(525-B)+['hidden-']*(1056-A-525+B)
           +['B']*B+['A']*(578-A)+['hidden-']*(992-B-578+A))
        assert Counter(N)=={'A':578,'B':525,'hidden-':945}
        assert N[:1056].count('A')+N[1056:].count('B')==q
    print('All 1104 fixed-signed-count c0 capacities realized. Nearest optimum changes 956 labels.')
    # Each old-name and sign cell has 256 words. Full-pulse cells require
    # equality of the positive and negative label histograms at the same address.
    for H in [1,13]:
        valid=[]
        cap=0
        cells=[]
        for r in range(8):
            P,N=[Counter(record(H,j,n,a) for a in range(H) for j in range(256*r,256*r+256))
                 for n in range(2)]
            cells.append((P,N))
            if P==N:valid.append(r)
            cap+=sum((P & N).values())
        assert valid==([0,1] if H==1 else []) and cap==(657 if H==1 else 14336)
        # Among whole signed-address cells, list the eligible negative origins.
        origins=[r for r,(P,N) in enumerate(cells) if any(N==other[0] for other in cells)]
        assert origins==([0,1,3] if H==1 else [])
        print('H',H,'unconditional old-name pulse cells',valid,'preserved-address capacity',cap,'whole negative origins',origins)
    # At R=2, B and A negatives require different pulses. H=13 positives
    # coincide in every raw bit and differ in the label test.
    assert guard('both',1,577,1,0)==1 and guard('both',1,578,1,0)==0
    assert guard('c0',13,0,0,6)==1 and guard('c0',13,0,0,7)==0
    # Count every fixed odd XOR.

    scores=Counter(sum((j<578)==((j^d)<1056) for j in range(1103)) for d in range(2048))
    assert scores=={657:928,478:576,414:416,625:64,642:32,418:32}
    print('2048 odd masks, allowed-pair histogram',dict(sorted(scores.items())))
    for H in [1,13]:
        edges=Counter((record(H,j,0,a),record(H,j,1,a)) for j in range(2048) for a in range(H))
        print('H',H,'c0 labels',dict(edges))
        assert sum(v for (P,N),v in edges.items() if P!=N)=={1:1423,13:12288}[H]
    path=root/'native.json'
    data=json.dumps(dict(rows=rows,fixed_odd=scores,readout=readout),sort_keys=True,indent=2)+'\n'
    if '--write' in sys.argv[2:]:path.write_text(data)
    assert path.read_text()==data
    path=root/'atlas/traces.json'
    doc=dict(index='4096*copy + 2*j + signBit', encoding='ASCII A + 5*bin + command',
             bins=['A','B','hidden-'],commands=['hold','c0','c1','c2','z8'],xor=[0,0,64,128,1024],
             raw=[x for x in sorted(active,key=active.get)],traces=traces)
    data=json.dumps(doc,indent=1)+'\n'
    if '--write' in sys.argv[2:]:path.write_text(data)
    assert path.read_text()==data
    print('PASS')
