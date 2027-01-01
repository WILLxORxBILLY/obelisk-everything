"""Deterministic full archive of the generated sources. Controls are ordinary files."""
from verify import *
from commit import emit
import tarfile
def main():
    index={}
    for k in ('native','commit'):
        for r in (BASE/f'evidence/{k}.jsonl').read_text().splitlines():
            job=json.loads(r);index[job['label']]=job
    path=BASE/'native/bodies.tar.xz'
    def sources():
        for t in 'EU':
            for w in histories():
                for m in MODES:
                    for f in range(-1,8):
                        g=Machine(t,w,m,f)
                        yield g.label,g.run()
                for c in [0,1]:
                    yield t+w+('_bound' if c else '_pending'),emit(t,w,c)[0]
    if sys.argv[1:]==['--write']:
        with tarfile.open(path,'w:xz',format=tarfile.USTAR_FORMAT,preset=4) as a:
            for k,s in sources():
                item=tarfile.TarInfo(k+'.obl')
                item.size=len(s)
                a.addfile(item,io.BytesIO(s))
    with tarfile.open(path,'r|xz') as a:
        for entry in a:
            assert entry.isfile() and entry.name.endswith('.obl')
            job=index.pop(entry.name[:-4])
            s=a.extractfile(entry).read()
            assert digest(s)==job['src'] and len(s)==job['bytes']
    assert len(a.members)==2552 and not index
    print('Verified 2552 source bodies against individual native execution receipts')
if __name__=='__main__':main()
