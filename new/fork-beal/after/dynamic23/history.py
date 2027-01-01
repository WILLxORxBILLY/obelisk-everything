"""Discover same-state alternatives from the finite controller and compare their native contacts."""
import pathlib,sys
root=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'controller22'))
from synth import *
from native import run,plus,array
words=list(data['terms'])
net=json.loads((root.parent/'controller22/nets.json').read_text())['cut11']
def trace(w):
    g=128
    rows=[]
    raw=128
    for j,a in enumerate(w):
        i=abc.index(a);grade0=g
        assert pair(g,axes[i])==int(i<4)
        if i<4:g^=axes[i]
        val=execute(net,raw+(1<<(12+i)))
        assert val>>12&1 and val&255==g
        raw=val&4095
        actor=(36^g)*pair(36,g) if i<4 else 0
        rows.append(dict(slot=j+1,letter=a,pre=grade0,post=g,actor=actor,profile=mix(form,actor),read=pair(36,actor),raw=raw))
    assert raw&255==128 and (val>>15&3)==1+2*data['terms'][w]
    return rows
traces={w:trace(w) for w in words}
def paid(w,key):return [r[key] for r in traces[w] if r['letter']!='E']
def macro():
    P=data['words'];D=data['signed'][-1];twins=[]
    for i,j in combinations(range(1,231),2):
        u,v=P[i],P[j]
        if D[i]!=D[j]or u[0]==v[0]:continue
        w=next(w for w in words if w.startswith(u))
        z=v+w[len(u):]
        if paid(w,'read')[0]!=paid(z,'read')[0]:twins.append((len(u),i,j,w,z))
    k,i,j,w,z=min(twins)
    assert (k,i,j,w,z)==(4,4,119,'AACBEBDDC','CBAAEBDDC')
    assert traces[w][3]['raw']==traces[z][3]['raw']
    return [z,w]
W=macro()
H=[paid(w,'actor')for w in W]
Arows=[paid(w,'read')for w in W]
def cols(x,n,full=True):
    assert 0<=x<1<<n
    rows=H if full else Arows
    return [sum(rows[x>>i&1][t]<<(i*(8 if full else 1))for i in range(n))for t in range(8)]
def panel():
    d=json.loads((root/'comparison.json').read_text())
    assert d['histories']==words
    taps=[(1,36),(2,68),(2,103),(3,103),(6,68),(6,103),(7,68)]
    masks=[[pair(traces[w][s-1]['post'],h)for s,h in taps]for w in words]
    neg=list(data['terms'].values())
    def ok(J):return len({(tuple(row[j]for j in J),q)for row,q in zip(masks,neg)})==len({tuple(row[j]for j in J)for row in masks})
    best=next(a for k in range(8)if (a:=[J for J in combinations(range(7),k)if ok(J)]))
    assert best==[(1,3,5,6)] and [list(taps[i])for i in best[0]]==d['chosen']
    mult=[[0]*4 for _ in range(4)]
    for r,q in zip(masks,neg):
        a,b,c,e=[r[j]for j in best[0]]
        l=2*a+b;t=2*c+e
        mult[l][t]+=1
        assert d['rows'][l][t]==q==a^b^c^e^((a^e)&b&c)
    assert mult==d['multiplicity']
    print('Derived taps',best,'cartesian support',mult)
    return neg
def native(exe):
    ports=['p'+str(i)for i in range(8)]
    L=['model Contact {',' port '+array(ports),' compare = '+array(form),'}']
    L+=['a'+a+' = '+plus(ports[i]for i in indices(h))for a,h in zip(abc,axes)]
    seen={'':'p7'}
    for i,w in enumerate(data['words'][1:]):
        prev=seen[w[:-1]];a=w[-1]
        seen[w]='v'+str(i)
        L.append(seen[w]+' = '+(prev if a=='E' else 'turn(a'+a+','+prev+')'))
    for t in range(1,10):
        case='s'+str(t)
        post=[seen[w[:t]]for w in words]
        L+=['case '+case+' = '+array(post)]
        if t!=5:
            L+=['case h'+str(t)+' = '+array('produce(aA,'+g+')'for g in post)]
            for i,p in enumerate(ports+['aA']):
                L+=['read r%dv%d = compare(%s,h%d)'%(t,i,p,t)]
    def tap(t,h):
        return 'compare('+plus(ports[i]for i in indices(h))+',s%d)'%t
    for nm,(t,h)in zip(['aa','bb','cc','dd'],[(2,68),(3,103),(6,103),(7,68)]):
        L.append('read '+nm+' = '+tap(t,h))
    L+=['read zero = other(aa,aa)','read parity = other('+plus(['aa','bb','cc','dd'])+',change(change(bb,cc),other(aa,dd)))',
        'read truth = '+array(panel()),'read err = other(parity,truth)','prove force(zero,0,err,0)',
        'prove force(zero,1,truth,"infeasible")','prove force(zero,0,r1v8,"free")',
        'refute covers([aa,bb,cc],truth)','prove covers([aa,bb,cc,dd],truth)',
        'prove derive([aa,bb,cc,dd],truth)','refute build([aa,bb,cc,dd],[truth],1)']
    vals,receipt=run(exe,'Contacts','\n'.join(L)+'\n')
    for i,w in enumerate(words):
        for r in traces[w]:
            t=r['slot']
            if t==5:continue
            assert sum(vals['r%dv%d'%(t,j)][i]<<j for j in range(8))==r['profile']
            assert vals['r%dv8'%t][i]==r['read']
    assert receipt['cost']['checker']==2
    save('contacts.json',dict(native=receipt,walks=traces,macros=W,allEight=H,one=Arows))
    print('Coincident old state 4 after four steps, macros zero/one',W)
    print('Native actor grades',H,'A readings',Arows)
    print('PASS',len(words)*8*9,'native contact bits,',len(words)*9,'cut11 feedback steps')
if __name__=='__main__':native(pathlib.Path(sys.argv[1]).resolve())
