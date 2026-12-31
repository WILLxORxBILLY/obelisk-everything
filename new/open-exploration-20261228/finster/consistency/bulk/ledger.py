"""Combine and check the missing subtree supplement. Missing boxes are always fatal."""
from pathlib import Path
from itertools import combinations_with_replacement
import csv,io,importlib.util,struct,sys
import zstandard as zs
if not __debug__: raise RuntimeError("assertions required")
here=Path(__file__).resolve().parent
e=here.parents[1]/'bridge/endpoint/ledger'
spec=importlib.util.spec_from_file_location('previous',here.parents[1]/'residual/proof/ledger.py')
g=importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)
holes=set(map(int,(e/'open.txt').read_text().split()))
assert len(holes)==6283 and min(holes)>=0 and max(holes)<g.N
def assemble(root,out,runs):
    out.mkdir(exist_ok=True)
    good={}
    for arg in runs:
        key,mode=arg.split(':')
        n=0
        for i,row,t in g.readpass(root,key):
            assert i in holes
            if row:
                assert i not in good
                good[i]=int(mode),row,t
                n+=1
        print(key,mode,n,len(good),flush=True)
    ledger=bytearray()
    summary=bytearray(b'id,left,right,mode,nodes,slab_calls,translations,depth,certified,margin,excluded,local,refresh\n')
    totals=[0]*7
    for i,(x,y) in enumerate(combinations_with_replacement(range(734),2)):
        if i not in good: continue
        mode,row,t=good[i]
        assert row[:2]==(x,y)
        e,k,r=g.verify(t,row)
        n,c,a,d,l,m=row[2:]
        totals=[z+v for z,v in zip(totals,[n,c,a,l,e,k,r])]
        ledger+=struct.pack('<II',i,len(t))+t
        summary+=(','.join(map(str,(i,x,y,mode,*row[2:],e,k,r)))+'\n').encode()
    print('nodes slab_calls translations certified excluded local refresh',*totals)
    missing=holes.difference(good)
    (out/'open.txt').write_text(''.join(f'{x}\n' for x in sorted(missing)))
    g.encode(ledger,out/'trees.bin.zst')
    g.encode(summary,out/'summary.csv.zst')
    print('Additional coverage',len(good),'open',len(missing))
    if missing: raise SystemExit(1)
def prepare(src,out):
    def read(x):return zs.ZstdDecompressor().decompress((src/(x+'.zst')).read_bytes())
    stream=io.BytesIO(read('trees.bin'))
    rec=list(csv.DictReader(io.StringIO(read('summary.csv').decode())))
    missing=set(map(int,(src/'open.txt').read_text().split()))
    assert missing<=holes and len(rec)+len(missing)==len(holes)
    it=iter(rec)
    with (out/'modes').open('w') as f,(out/'trees').open('wb') as t:
        for i,(x,y) in enumerate(combinations_with_replacement(range(734),2)):
            if i not in holes or i in missing:
                print(i,0,'0x1p+0',file=f);t.write(struct.pack('<II',i,0))
            else:
                a=next(it)
                assert i==int(a['id']) and (x,y)==(int(a['left']),int(a['right']))
                print(i,a['mode'],a['margin'],file=f)
                h=stream.read(8)
                j,l=struct.unpack('<II',h)
                assert i==j and 0<l==int(a['nodes'])
                s=stream.read(l)
                assert len(s)==l
                row=tuple(map(int,[a[k] for k in ['left','right','nodes','slab_calls','translations','depth','certified']]))+(a['margin'],)
                assert g.verify(s,row)==tuple(map(int,[a[k] for k in ['excluded','local','refresh']]))
                t.write(h+s)
        assert not stream.read() and next(it,None)==None
    print('Supplementary trees',len(rec),'missing',len(missing))
if sys.argv[1]=='assemble':assemble(Path(sys.argv[2]),Path(sys.argv[3]),sys.argv[4:])
elif sys.argv[1]=='prepare':prepare(Path(sys.argv[2]),Path(sys.argv[3]))
else: raise SystemExit(2)
