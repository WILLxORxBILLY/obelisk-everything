import struct,csv,sys,io
from pathlib import Path
import zstandard as zs
assert __debug__
s=io.BytesIO(zs.ZstdDecompressor().decompress(Path('ledger.zst').read_bytes()))
t={int(v['id']):v for v in csv.DictReader(open('roots.csv'))}
assert len(t)==5668
p=Path(sys.argv[1])
with (p/'trees').open('wb') as b,(p/'modes').open('w') as m:
    for i in range(269745):
        if i not in t:
            b.write(struct.pack('<II',i,0));print(i,92,1,file=m);continue
        j,n=struct.unpack('<II',s.read(8))
        assert j==i and n==int(t[i]['nodes']) and n
        b.write(struct.pack('<II',i,n)+s.read(n))
        print(i,t[i]['mode'],t[i]['margin'],file=m)
assert not s.read()
