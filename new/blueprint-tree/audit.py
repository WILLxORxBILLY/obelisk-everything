"""Independent audit of exact counts, replay handoffs and peer digests."""
from pathlib import Path
import hashlib
import json
from math import comb
from collections import defaultdict, Counter
from native.transport import INPUT,OUTPUT,bind,sha

root=Path(__file__).resolve().parent
data=root/'evidence'


def counts():
    stats=['rank,n,shapes,words,unpointed,pointed,ubits,pbits,line4']
    for rank,h in [(4,8),(6,10)]:
        q=1<<rank
        size,pointed=1,q-1
        fs=[1]*(rank+1)
        for n in range(h+1):
            cat=comb(2*n-2,n-1)//n if n else 1
            if n:
                size+=cat*fs[0]
                pointed+=(q-1)*(q//2)**n*cat
            line4=12*2**(n-1)*cat if n else 0
            stats.append(f'{rank},{n},{cat},{fs[0]},{size},{pointed},{(size-1).bit_length()},{(pointed-1).bit_length()},{line4}')
            fs=[(1<<i)//2*y+(q-(1<<i))*z for i,(y,z) in enumerate(zip(fs,fs[1:]+[0]))]
        if rank==4:
            assert (size,pointed)==(109127971201,112286101575)
        else:
            assert (size,pointed)==(337591329071490261685,348069662054218204191)
    return ('\n'.join(stats)+'\n').encode()


def extract(m):
    blob=(data/f'roots{m}.bin').read_bytes()
    assert len(blob)==69
    z=int.from_bytes(blob,'little')
    return [(m,(z>>(69*i))%2**69) for i in range(8)]


def matrix(work):
    logs=list(map(json.loads,(data/'native.jsonl').read_text().splitlines()))
    samples=defaultdict(list)
    seen=Counter()
    fwd=[]
    cold=[]
    roots=extract(0)+extract(1)
    for entry in logs:
        op=entry['op']
        inputs=entry['inputs']
        src,body=bind((root/'native'/(op+'.obl')).read_bytes(),op,inputs)
        assert sha(body)==entry['body'] and sha(src)==entry['source']
        for u,v in zip(inputs,entry['outputs'],strict=True):
            samples[op].append((u,v))
            seen[entry['stage'],op,bool(v)]+=1
            if op=='Join' and entry['stage']=='forward' and v:
                fwd.append((u['mode'],u['left'],u['right'],v['out']))
            if op=='Split' and entry['stage']=='cold' and v:
                cold.append((u['mode'],v['left'],v['right'],u['code']))
    assert len(fwd)==117 and len(cold)==116 and Counter(fwd[:-1])==Counter(cold)
    assert [(u['mode'],u['code']) for u,_ in samples['Split'][:16]]==roots
    # Ensure exact restoration occurrence by occurrence, including duplicates.
    fixtures=json.loads((root/'native/fixtures.json').read_bytes())
    leaves=iter(samples['Load'])
    bank=[]
    for f in fixtures:
        v=[]
        for x,a in f['leaves']:
            p,c=next(leaves)
            assert p==dict(mode=f['mode'],start=x,actor=a)
            v.append(c['out'])
        bank.append(v)
    it=iter(fwd[:-1])
    for step in range(9):
        for f,b in zip(fixtures,bank,strict=True):
            if step>=len(f['joins']):
                continue
            i,j=f['joins'][step]
            m,l,r,z=next(it)
            assert (m,l,r)==(f['mode'],b[i],b[j])
            b.append(z)
    assert [(q['mode'],b[-1]) for q,b in zip(fixtures,bank)]==roots
    paths={(m,z):(l,r) for m,l,r,z in cold}
    for f,b in zip(fixtures,bank,strict=True):
        for i,(l,r) in enumerate(f['joins']):
            assert paths[f['mode'],b[len(f['leaves'])+i]]==(b[l],b[r])
    assert roots[0][1]!=roots[1][1] and roots[7][1]!=roots[-1][1]
    assert len(logs)==43 and sum(seen.values())==885
    for op,rows in samples.items():
        ins=[('mode',1)]+INPUT[op]
        outs=[('valid',1)]+OUTPUT[op]
        lines=[f'{len(rows)} {sum(n for _,n in ins)} {sum(n for _,n in outs)}']
        for key,width in ins+outs:
            def val(u,v):
                if key=='valid':
                    return int(bool(v))
                if key in u:
                    return u[key]
                return v[key] if v else 0
            for j in range(width):
                plane=sum(((val(u,v)>>j)&1)<<i for i,(u,v) in enumerate(rows))
                lines.append(f'{key}{j} {plane}')
        (work/f'{op}.txt').write_text('\n'.join(lines)+'\n')
    for row in (root/'peers/manifest.tsv').read_text().splitlines():
        path,digest,_,_=row.split('\t')
        assert hashlib.sha256((root/path).read_bytes()).hexdigest()==digest
    for (stage,op,ok),n in sorted(seen.items()):
        print(stage,op,'accepted' if ok else 'refused',n)
    print('16 roots, 116 two-operand restores, all rejoin checks and 43 source bindings matched')
