"""Independent union audit. No numeric proof by counting. Run endpoint.sh for bounds."""
from pathlib import Path
import csv,zstandard,io,struct,math
from itertools import combinations_with_replacement
from collections import Counter
if not __debug__:raise RuntimeError('assertions required')
base=Path('../bridge/endpoint/ledger')
extra=Path('bulk/ledger')
def raw(path,key):
    return zstandard.ZstdDecompressor().decompress((path/(key+'.zst')).read_bytes())
def run():
    holes=set(map(int,(base/'open.txt').read_text().split()))
    assert len(holes)==6283 and (extra/'open.txt').read_bytes()==b''
    grid=list(combinations_with_replacement(range(734),2))
    ok=set()
    counts=Counter()
    for path in (base,extra):
        data=io.BytesIO(raw(path,'trees.bin'))
        seen=set()
        for row in csv.DictReader(io.StringIO(raw(path,'summary.csv').decode())):
            i,n=struct.unpack('<II',data.read(8))
            assert 0<n==int(row['nodes']) and i==int(row['id']) and i not in seen
            assert grid[i]==(int(row['left']),int(row['right'])) and i not in ok
            seen.add(i)
            payload=data.read(n)
            assert len(payload)==n
            branches=1
            for x in payload:
                assert branches>0
                if x<6:branches+=1
                elif x==9:continue
                else:
                    assert x in (6,7) or 16<=x<=51
                    branches-=1
            assert branches==0
            b=Counter(payload)
            for k,t in [('excluded',b[6]),('local',b[7]),('refresh',b[9]),('certified',sum(b[i] for i in range(16,52)))]:
                assert t==int(row[k])
                counts[k]+=t
            assert math.isfinite(float.fromhex(row['margin'])) and float.fromhex(row['margin'])>=2**-35
        assert not data.read()
        assert seen==(holes if path==extra else set(range(len(grid)))-holes)
        ok.update(seen)
    assert len(ok)==269745 and counts['certified']==6071018
    print('Disjoint exact cover',len(ok),'unordered pairs, empty complement')
    print('Leaves',counts['certified'],'accepted',counts['excluded'],'excluded',counts['local'],'delegated')
if __name__=='__main__':run()
