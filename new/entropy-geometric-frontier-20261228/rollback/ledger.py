"""Observations of the same event. Frequencies below are finite inventories."""
from fractions import Fraction as F
from math import log2
from collections import Counter,defaultdict
from pathlib import Path
import subprocess,json
def read(f):
    return json.loads(Path(f+'.json').read_text())
C=read('../gate/centre')
native=read('native/packet')
alphabet='ABCDE'
monitor=json.loads(subprocess.check_output(['node','-e',Path('../service/monitor/peer.js').read_text()+'\nconsole.log(JSON.stringify(build()))']))
states=monitor['broad']['signed']['states']
Q=[None]*85
names=lambda a:''.join(alphabet[int(x)] for x in a)
for s in sorted(states,key=lambda s:s['depth']):
    inc={}; off=0
    for a,k in sorted(s['prev'].items()):
        inc[names(a)]=[k,off]
        off+=Q[k]['n']
    assert (off or 1)==len(s['prefixes'])
    Q[s['id']]=dict(n=off or 1,inc=inc,out={names(a):k for a,k in s['next'].items()},future=[[names(t),(-1)**b] for t,b in s['future']])
node={}; codes=set()
for u,g,rank,b,c,q0 in native['prefixes']:
    q=j=0
    for a in u:
        q=Q[q]['out'][a]
        j+=Q[q]['inc'][a][1]
    assert g==states[q]['g'] and u in map(names,states[q]['prefixes'])
    assert j<Q[q]['n'] and (q,j) not in codes
    codes.add((q,j))
    t=u.replace('E','')
    assert b==sum(x>y for i,x in enumerate(t) for y in t[i+1:])%2
    node[u]=dict(g=g,r=rank,b=b,c=c,q=q,j=j)
    v=''
    while q:
        (a,p,o),=[(a,p,o) for a,(p,o) in Q[q]['inc'].items() if o<=j<o+Q[p]['n']]
        v=a+v
        j-=o
        q=p
    assert j==0 and v==u
assert len(codes)==sum(q['n'] for q in Q)==231 and max(q['n'] for q in Q)==28
assert len({(z['g'],z['r']) for z in node.values()})==231 and max(z['r'] for z in node.values())==58
print('Unlabelled decoder exhausts 231 pairs. Columns t P G N(G) GB N(GB) Q N(Q)')
for row in native['profile']:
    t=row[0]
    a=[v for u,v in node.items() if len(u)==t]
    counts=[Counter(tuple(v[k] for k in fields) for v in a) for fields in ['g','gb','q']]
    assert row==[t,len(a)]+[n for c in counts for n in [len(c),max(c.values())]]
    print(*row)
words=[w[:4]+'E'+w[4:] for w in C['words']]
sigma=lambda x:(-1)**x.bit_count()
for x,w in enumerate(words):
    assert sigma(x)==(-1)**node[w]['b']
    assert {y for y,v in enumerate(words) if v[:6]==w[:6]}=={x,x^4}
    assert {y for y,v in enumerate(words) if node[v[:6]]['q']==node[w[:6]]['q']}=={x,x^3,x^4,x^7}
    assert sum(v[:7]==w[:7] for v in words)==1
raw=[r[2] for r in C['phases']]
for stream in (raw,list(map(sigma,raw))):
    assert all(stream[d:]+stream[:d]!=stream for d in range(1,512))
laws=read('../service/orbit')
assert laws['raw']['routes']==raw
laws.update(read('frontier')['designs'])
def info(c):
    n=sum(c.values())
    return sum(k*log2(n/k) for k in c.values() if k)
def fmt(x):
    return round(x,11)
def stats(groups):
    cells=[];U=F(0);loss=F(0);C=H=0
    for key,c in groups.items():
        p=sum(k for x,k in c.items() if sigma(x)==1)
        z=sum(c.values());m=z-p
        U+=F(4*p*m,z)
        loss+=z-F(sum(k*k for k in c.values()),z)
        C+=info({1:p,0:m})
        H+=info(c)
        cells.append([key,p,m,len(c)])
    U/=512
    r=F(36,49)+F(4,147)*U
    return dict(U=str(U),C=fmt(C/512),H=fmt(H/512),L=str(loss/512),r=str(r),peak=max(p+m for _,p,m,_ in cells),cells=cells if len(cells)<512 else [])
print('Attached original. t |G| |Q| |P| |P/Q|max N(phase|P) U(Q) U(P) r²(P) C(Q) C(P) H(Y|Q) H(Y|P) H(P|Q)')
out={}
for name,d in laws.items():
    routes=d['routes'];ed=sum(i!=j for i,j in zip(routes,raw,strict=True))
    assert all((i^j) in (0,3) for i,j in zip(routes,raw))
    assert all(Counter(f(i) for i in routes)==Counter({k:128 for k in range(4)}) for f in (lambda x:x%4,lambda x:x//4))
    cuts=[]
    for t in range(10):
        views=defaultdict(lambda:defaultdict(Counter))
        cond=defaultdict(Counter)
        for h,x in enumerate(routes):
            u=words[x][:t]; v=node[u];q=v['q'];e=int(x!=raw[h])
            for a,y in dict(G=v['g'],Q=q,P=u,Qe=f'{q}/{e}',Pe=f'{u}/{e}',T=h,B=(v['g'],v['b'])).items():
                views[a][y][x]+=1
            cond[q][u]+=1
        assert sorted(views['Q'].values(),key=str)==sorted(views['B'].values(),key=str)
        cut={a:stats(c) for a,c in views.items() if a!='B'}
        Qc,Pc=cut['Q'],cut['P']
        j=max(map(len,cond.values()))
        delta=sum(info(c) for c in cond.values())/512
        assert abs(delta-Qc['H']+Pc['H'])<2e-10
        if name=='raw':
            print(t,*(len(views[x]) for x in 'GQP'),j,Pc['peak'],Qc['U'],Pc['U'],Pc['r'],Qc['C'],Pc['C'],Qc['H'],Pc['H'],fmt(delta))
        if t==6:
            assert Qc['U']=='1'
            for y in ('P','Pe','T'):
                assert cut[y]['H']==cut[y]['C'] and 2*F(cut[y]['L'])==F(cut[y]['U'])
            assert F(cut['Pe']['U'])<=F(42671,42840)
        if t>=7:
            assert Qc['U']==Pc['U']=='0' and Pc['H']==0
        cuts.append(dict(**cut,width=j,delta=fmt(delta)))
    out[name]=dict(routes=routes,cuts=cuts,edits=ed)
    print(name,ed,*(cuts[6][a]['U'] for a in ('P','Pe','Qe')))
assert out['raw']['cuts'][6]['P']['U']=='42671/42840'
assert out['rotor']['cuts'][6]['Pe']['U']=='42671/42840'
assert out['safe']['cuts'][6]['P']['U']=='1'
Path('ledger.json').write_text(json.dumps(dict(words=words,Q=Q,node=node,profile=native['profile'],phases=C['phases'],laws=out),separators=(',',':'))+'\n')
