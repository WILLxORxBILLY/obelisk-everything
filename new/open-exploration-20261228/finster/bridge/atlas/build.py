"""Extend the full earlier atlas. Decode the actual directed margins."""
from pathlib import Path
from itertools import combinations_with_replacement
import base64,json,io,csv,math,zstandard
if not __debug__:raise RuntimeError('assertions required')
src=Path('../../closure/atlas/Closure.html').read_text()
def patch(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
p=Path('../endpoint/ledger')
holes=set(map(int,(p/'open.txt').read_text().split()))
grid=[list(map(int,r[1:])) for r in list(csv.reader((p/'boxes1024.csv').open()))[1:]]
debit=[list(map(int,r[1:])) for r in list(csv.reader(open('../endpoint/debit.csv')))[1:]]
full=zstandard.ZstdDecompressor().decompress((p/'summary.csv.zst').read_bytes()).decode()
rows=iter(csv.DictReader(io.StringIO(full)))
mask=bytearray()
count=[0]*734
worst=(math.inf,)
for k,(i,j) in enumerate(combinations_with_replacement(range(734),2)):
    if k in holes:
        mask.append(0)
        for r in {i,j}:count[r]+=1
    else:
        r=next(rows)
        assert (k,i,j)==tuple(int(r[name]) for name in ['id','left','right'])
        a=float.fromhex(r['margin'])
        if not int(r['certified']):mask.append(1)
        else:
            assert a>0
            worst=min(worst,(a,k,i,j))
            v=2-math.floor(math.log2(a))
            assert 2<=v<256
            mask.append(v)
assert next(rows,None)==None and len(holes)==6283 and count==[d[0] for d in debit]
assert worst[1]==267754
controls=list(csv.DictReader(open('../slice/controls.csv')))
data=dict(grid=grid,debit=debit,mask=base64.b64encode(mask).decode(),weak=worst,controls=controls)
panels='const ledger11='+json.dumps(data,separators=(',',':'))+';\n'+Path('bridge.js').read_text()+'\n'
patch('Obelisk · Forced contacts','Obelisk · The third draw')
patch('10　·　FORCED CONTACTS　 /　56 – 60','11　·　THE THIRD DRAW　 /　61 – 66')
patch("const labels=['Sharp cost'",panels+"\nconst labels=['Pair price','Triple test','Unequal cells','Matrix witnesses','Global floor','Endpoint audit','Population','Sharp cost'")
patch('[qSharp10,qGraph10','[price11,triple11,slice11,tree11,barrier11,audit11,pop11,qSharp10,qGraph10')
patch('main.hidden=i>=52;ifr.hidden=i<52','main.hidden=i>=59;ifr.hidden=i<59')
patch('if(i>=52){ifr','if(i>=59){ifr')
patch('atob(old[i-52])','atob(old[i-59])')
patch('Reports 07–60','Reports 07–66')
Path('Bridge.html').write_text(src)
print('62 offline views. 734 boxes, 6283 explicit gaps, weakest accepted base record',worst)
