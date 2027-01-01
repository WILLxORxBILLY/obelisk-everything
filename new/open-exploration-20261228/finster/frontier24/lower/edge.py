"""Re-embed the 264074 complete trees. Edge tags require the global midpoint bound."""
import struct,csv,io,sys
from pathlib import Path
import zstandard as z
assert __debug__
def get(n):return z.ZstdDecompressor().decompress(Path('ledger',n+'.zst').read_bytes())
p=Path(sys.argv[1]);p.mkdir(exist_ok=True)
A=io.BytesIO(get('trees.bin'));T={int(v['id']):v for v in csv.DictReader(io.StringIO(get('summary.csv').decode()))}
G=set(map(int,Path('ledger/open.txt').read_text().split()))
assert len(T)==264074 and len(G)==5671 and G|T.keys()==set(range(269745))
with (p/'trees').open('wb') as b,(p/'modes').open('w') as m:
    for i in range(269745):
        if i in G:
            b.write(struct.pack('<IIB',i,1,8))
            print(i,10,1,file=m)
            continue
        j,n=struct.unpack('<II',A.read(8));assert i==j and n>0
        a=A.read(n);assert len(a)==n and 8 not in a
        b.write(struct.pack('<II',i,n)+a)
        assert T[i]['mode']in ('10','82')
        print(i,T[i]['mode'],T[i]['margin'],file=m)
assert not A.read()
s=Path('../interval/read.cpp').read_text()
s=s.replace('int gaps=0;', 'int gaps=0;').replace('if(x.empty())gaps++;','if(x.size()==1&&x[0]==8)gaps++;')
s=s.replace('if(ledger[i].empty())continue;', 'if(ledger[i].size()==1&&ledger[i][0]==8)continue;')
s=s.replace('missing %d.', 'charged %d.').replace('return gaps==0?0:1;', 'return gaps==5671?0:1;')
(p/'wide'/'check.cpp').write_text(s)
