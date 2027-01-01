"""Replay unmodified peer native controls from SHA-checked source, then study local cut quotients."""
from pathlib import Path
import sys, subprocess, os, hashlib, json, tempfile, lzma, math, itertools
from collections import Counter
pins={'Joint':'ac508a0083923ed0f3773b57c461c9bbec8ff96ad54d55f0bef6129cc9df9e04',
      'Twin':'b01a63f760a74b3d02383d8b1b029195bb511ef8d21b1804d3774b49aad39070',
      'Fold':'6422271bcc55b5f463c9714f9e662e6c1a9d70ef51a342953509db160fe01537',
      'Bound8':'bfd711a4a79a4ee2619a307cbc37a82879f0f973a0a29e92d9f10ae6a7803d46',
      'Seam':'7a987cb5d38e4dcf9622fdd13eb2736133597e5f3716d6dfd0221c89b158e6a8'}
def taps(xs):
    first={}
    mod=512
    for j,x in enumerate(xs):
        mod=math.gcd(mod,j-first.setdefault(x,j))
    return len(first),mod
def geometry(r):
    x=r['xbit0']
    assert len(x)==512 and sum(r['verified'])==512
    offsets=(0,4,2,8,6,10)
    for j,s in enumerate(offsets):
        assert r['xbit'+str(j)]==x[s:]+x[:s]==r['recovered'+str(j)]
    def rows(t):
        return [sum(x[(j+s)%512]<<i for i,s in enumerate(t))for j in range(512)]
    X=rows(offsets)
    assert taps(X)==(64,1)
    cuts=[]
    for k in range(6):
        for extra in itertools.combinations((1,3,5,7,9),k):
            sample=rows(offsets+extra)
            w,m=taps(sample)
            bad=next(([i,j]for i in range(0,512,2) for j in range(1,512,2) if sample[i]==sample[j]),[])
            assert bool(bad)==(m==1)
            cuts.append([extra,w,m,bad])
    assert [(t,d)for t,_,d,_ in cuts if d>1]==[((1,3,5,7),512),((3,5,7,9),512),((1,3,5,7,9),512)]
    assert taps(rows(range(9)))==(512,512)
    edges=Counter(zip(X,X[1:]+X[:1]))
    print('512 mounted phases | distinct edges',len(edges),'loops',sum(n for (i,j),n in edges.items()if i==j),
          '| service',sum(r['served']),'| original',cuts[0],'| successful',[(t,d)for t,_,d,_ in cuts if d>1])
    path=Path('taps.json')
    data=json.dumps(dict(X=X,bits=x,cuts=cuts),separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(data)
    assert path.read_text()==data
with tempfile.TemporaryDirectory() as tmp:
    for name,sha in pins.items():
        p=Path(tmp)/(name+'.obl')
        raw=lzma.decompress(Path('upstream/'+p.name+'.xz').read_bytes())
        assert hashlib.sha256(raw).hexdigest()==sha
        p.write_bytes(raw)
        j=json.loads(subprocess.check_output([os.environ['B'],'run',str(p)]))['payload']
        assert j['input']['source_sha256']==sha and j['result']['all_satisfied']
        r=j['result']['values']
        if name=='Seam':geometry(r)
        elif name=='Fold':
            c=[[sum(r[k][i:i+384])for i in range(0,1536,384)]for k in ('cut2','cut3')]
            assert c==[[12,12,16,16],[21,18,21,18]] and not any(r['fail20'])
            print('Six-bin PairFold',c,'on 384 three-step paths per rank pair')
        elif name=='Bound8':
            assert len(r['packet'])==102 and not any(r['failed'])
            print('Bound8 packet',len(r['packet']),'reversed',len(r['reversedb0']))
        else:
            assert r['flag']==r['expected'] and r['historic']==r['historicgoal'] and all(r['undo'])
            print(name,'live',r['flag'],'committed',r['historic'],'undo',r['undo'])
        if '--inspect' not in sys.argv:
            subprocess.run([sys.executable,str(Path('../native.py').resolve()),p.name],cwd=tmp,check=True)
