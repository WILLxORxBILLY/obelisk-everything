"""Recompute all future answer traces from Report 22, checking each against the new machine."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import sys,hashlib,json
root=Path(__file__).resolve().parent
src=root.parent.parent/'controller22'/'rows.json'
new=root.parent/'finite'/'data.json'
def check(name,b):
    p=root/name
    if '--write' in sys.argv:p.write_bytes(b)
    assert p.read_bytes()==b,name
def sha(b):return hashlib.sha256(b).hexdigest()
def span(xs):
    s={0}
    for x in xs:s|={x^a for a in s}
    return sorted(s)
def labels(keys):
    u={};return [u.setdefault(k,len(u))for k in keys]
def first(x,y):
    return next((j+1 for j,(a,b)in enumerate(zip(x,y,strict=True))if a!=b),0)
def derive():
    r=json.loads(src.read_bytes())
    F,P=r['signed'][-1],r['words']
    I={w:i for i,w in enumerate(P)}
    G=[r['states'][f]['grade']for f in F]
    assert r['axes'][0]==36 and len(r['form'])==8
    def compare(i,a):return (r['form'][i]&a).bit_count()&1
    def tocol(a):return sum(compare(i,a)<<i for i in range(8))
    assert len(set(map(tocol,range(256))))==256
    def produce(g):return (g^36) if (tocol(g)&36).bit_count()%2 else 0
    H=[produce(g)if w and w[-1]!='E'else 0 for g,w in zip(G,P)]
    raw=[]
    for i,w in enumerate(P):
        past=[I[w[:k]]for k in range(1,len(w)+1)]
        W=span(H[x]for x in past)
        paths={t[len(w):]:[I[t[:k]]for k in range(len(w)+1,len(t)+1)]for t in r['terms']if t.startswith(w)}
        T=span(H[x]for path in paths.values() for x in path)
        L=sorted(set(W)&set(T))
        raw.append(dict(id=i,word=w,old=F[i],g=G[i],h=H[i],col=tocol(H[i]),past=past,W=W,T=T,L=L,paths=paths))
    for q in raw:
        w=q['word']
        q['inc']=int(bool(w)and q['h']not in raw[I[w[:-1]]]['W'])
        assert len(q['W'])==(len(raw[I[w[:-1]]]['W'])<<q['inc'])
        q['rank']=len(q['W']).bit_length()-1
    for q in raw:
        q['responses']={suffix:''.join(str(raw[k]['inc'])for k in path)for suffix,path in q['paths'].items()}
    seq=[F]
    for h in range(1,11):
        nxt=labels((q['old'],tuple((s,tr[:h])for s,tr in q['responses'].items()))for q in raw)
        if nxt==seq[-1]:break
        seq.append(nxt)
    assert [len(set(t))for t in seq]==[85,99,109,113,117,121]
    assert labels((q['old'],tuple(q['L']))for q in raw)==seq[-1]
    assert len(set((q['old'],tuple(q['W']))for q in raw))==157
    for i,q in enumerate(raw):
        q['refined']=[v[i]for v in seq]
    states=[]
    for f in range(85):
        ids=[i for i,b in enumerate(F)if b==f]
        ns=[len({v[i]for i in ids})for v in seq]
        assert [P[i]for i in ids]==r['states'][f]['words']
        assert all(raw[i]['paths'].keys()==raw[ids[0]]['paths'].keys()for i in ids)
        pairs=[]
        for a,b in combinations(ids,2):
            left,right=raw[a],raw[b]
            diffs=[(first(x,right['responses'][s]),s)for s,x in left['responses'].items()]
            diffs=sorted((h,s) for h,s in diffs if h)
            d,s=diffs[0]if diffs else (0,min(left['paths']))
            assert d==first(left['refined'][1:],right['refined'][1:])
            pairs.append([a,b,d,s])
        pick=next((r for r in pairs if r[2]),pairs[0]if pairs else [ids[0],ids[0],0,min(raw[ids[0]]['paths'])])
        states.append(dict(id=f,ids=ids,counts=ns,pick=pick))
    assert states[4]['pick']==[4,119,5,'EBDDC']
    return dict(raw=raw,states=states,counts=[len(set(t))for t in seq],src=sha(src.read_bytes()),form=r['form'])
def crosscheck(d):
    z=json.loads(new.read_bytes())
    r=d['raw']
    assert [q['refined'][-1]for q in r]==z['q']
    for k,rk in [('H','h'),('W','W'),('T','T'),('L','L')]:
        assert [q[rk]for q in r]==z[k],k
    print('PASS finite/data.json',sha(new.read_bytes()))
if __name__=='__main__':
    D=derive()
    print('Prefixes',len(D['raw']),'completions',sum(len(q['paths'])for q in D['raw']))
    for j,n in enumerate(D['counts']):
        print('Horizon',j,'classes',n,sorted(Counter(s['counts'][j]for s in D['states']).items()))
    for k in D['states'][4]['ids']:
        r=D['raw'][k]
        print(k,r['word'],r['refined'],r['W'],r['T'],r['L'],r['responses'])
    crosscheck(D)
    data=json.dumps(D,separators=(',',':'))
    check('traces.json',(data+'\n').encode())
    check('index.html',(root/'page.html').read_text().replace('@@DATA@@',data).encode())
    print('PASS source',D['src'])
