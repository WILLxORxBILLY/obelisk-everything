"""Materialize and validate the actual standalone native programs in a deterministic tar.xz."""
from kernels import universe,stepcache,pin,complete,P
from trials import digest,record
import argparse,io,json,re,tarfile
def programs():
    for t,n,u,a,rs in universe():
        tag='Back' if a is None else chr(65+a)
        yield f'{t}{n[0]:03}_{u}_{tag}',stepcache[t,a is None].replace('@INPUT@',pin(t,rs,n[2],a)).encode()
    for d in records('native'):
        name=d['label']
        u,x,w=map(int,name[-3:])
        yield name,complete(name[0],name[1:10],x,w,u).encode()
    for k in ('controls','channels'):
        for d in records(k):
            name=d['label']
            path={'Entropy40':'pins/Monitor.obl','Original':'native/EABCDEDABC_000.obl'}.get(name,'native/'+name+'.obl')
            yield name,(P/path).read_bytes()
def records(k):
    return map(json.loads,(P/f'evidence/{k}.jsonl').read_text().splitlines())
def verify(write):
    path=P/'native/bodies.tar.xz'
    if write:
        with tarfile.open(path,'w:xz',preset=4,format=tarfile.USTAR_FORMAT) as out:
            for label,b in programs():
                t=tarfile.TarInfo(label+'.obl')
                t.size=len(b)
                out.addfile(t,io.BytesIO(b))
    jobs={d['label']+'.obl':d for k in ('frames','native','controls','channels') for d in records(k)}
    assert len(jobs)==6264
    cnt=0
    with tarfile.open(path,'r|xz') as src:
        for item in src:
            d=jobs.pop(item.name)
            assert item.isfile()
            b=src.extractfile(item).read()
            assert d['bytes']==len(b) and digest(b)==d['src']
            ms=list(re.finditer(rb'^(prove|refute)\b',b,re.M))
            assert len(ms)==len(d['flips'])
            for m,h in zip(ms,d['flips']):
                assert digest(b[:m.start()]+(b'prove' if m[0]==b'refute' else b'refute')+b[m.end():])==h
                cnt+=1
    assert not jobs and cnt==7713
    print('6264 complete native inputs and 7713 individually inverted source hashes verified')
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--write',action='store_true')
    verify(p.parse_args().write)

