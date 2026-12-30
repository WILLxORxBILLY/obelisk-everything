from pathlib import Path
import io,math,sys,csv
import zstandard as zs
if not __debug__: raise SystemExit(2)
source,out=map(Path,sys.argv[1:3])
def read(name):
    return zs.ZstdDecompressor().decompress((source/(name+'.zst')).read_bytes())
(out/'trees').write_bytes(read('trees.bin'))
rows=csv.DictReader(io.StringIO(read('summary.csv').decode()))
with open(out/'modes','w') as f:
    for i,row in enumerate(rows):
        assert i==int(row['id'])
        print(i,row['mode'],row['margin'],file=f)
    assert i+1==269745
