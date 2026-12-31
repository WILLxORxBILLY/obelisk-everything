"""Reconstruct every certified tree. Open base boxes have no claims inside them."""
from pathlib import Path
import sys,os,struct,csv,io
import zstandard as zs
if not __debug__:raise RuntimeError('assertions required')
r=Path(__file__).resolve().parents[2]/'residual/proof'
sys.path.insert(0,str(r))
source,work=Path(sys.argv[2]).resolve(),Path(sys.argv[3]).resolve()
work.mkdir(exist_ok=True)
def assemble():
    import importlib.util
    spec=importlib.util.spec_from_file_location('original',r/'ledger.py')
    g=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(g)
    os.chdir(r)
    try:g.assemble(source,work,['first:0','second:1'])
    except SystemExit as e:
        assert e.code==1 and (work/'open.txt').read_text()
        raise
def prepare():
    def read(x):return zs.ZstdDecompressor().decompress((source/(x+'.zst')).read_bytes())
    p=io.BytesIO(read('trees.bin'))
    rec=list(csv.DictReader(io.StringIO(read('summary.csv').decode())))
    holes=set(map(int,(source/'open.txt').read_text().split()))
    assert holes and len(rec)+len(holes)==269745
    it=iter(rec)
    with (work/'modes').open('w') as f,(work/'trees').open('wb') as t:
        for i in range(269745):
            if i in holes:
                print(i,0,'0x1p+0',file=f);t.write(struct.pack('<II',i,0))
            else:
                a=next(it)
                assert i==int(a['id'])
                print(i,a['mode'],a['margin'],file=f)
                h=p.read(8)
                j,l=struct.unpack('<II',h)
                assert i==j and 0<l==int(a['nodes'])
                s=p.read(l)
                assert len(s)==l
                t.write(h+s)
        assert not p.read() and next(it,None)==None
    a=(r/'replay.cpp').read_text()
    assert a.count('h[1]>0 && ')==1
    a=a.replace('h[1]>0 && ','').replace('assert(fread(ledger.back()', 'if(h[1])assert(fread(ledger.back()')
    a=a.replace('int i=order[u];','int i=order[u]; if(ledger[i].empty())continue;')
    a=a.replace(' printf("PASS 269745 pairs.', ''' int gaps=0;for(auto &x:ledger)if(x.empty())gaps++;
 printf("Certified %d, open %d.",269745-gaps,gaps);
 printf("''')
    a=a[:a.rindex('}')]+' return gaps?1:0;\n}\n'
    (work/'replay.cpp').write_text(a)
    print('Grid',269745,'certified',len(rec),'open',len(holes))
if sys.argv[1]=='assemble':assemble()
elif sys.argv[1]=='prepare':prepare()
else:raise SystemExit(2)
