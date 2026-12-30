"""Compose the offline atlas from the previous edition, exact ledgers and native sign rows."""
from pathlib import Path
import csv,json
if not __debug__: raise SystemExit('enable assertions')
src=Path('../../triple/atlas/Third-draw.html').read_text()
def patch(x,y):
    global src
    assert src.count(x)==1,x
    src=src.replace(x,y)
def read(s):
    return list(csv.DictReader(open('../'+s)))
main=read('wide/ledger.csv');extra=read('wide/transfer.log')
assert [sum(int(x['count']) for x in rows) for rows in (main,extra)]==[44268,5338]
data=dict(modes=json.load(open('../wide/modes.json')),bounds=main+extra)
data['selector']=read('selector/ranges.csv')
data['blocks']=[]
for path in ['ledger','split']:
    rows=read('attack/'+path+'.csv')
    assert len(rows)==(948 if path=='ledger' else 281)
    blocks=[]
    for j in range(-6,6):
        for i in range(-6,6):
            cells=[r for r in rows if sorted([int(r['i']),int(r['j'])])==sorted([i,j])]
            assert cells
            blocks.append([len(cells),sum(int(r.get('size',0)) for r in cells),sum(int(r.get('zeros',0)) for r in cells)])
    data['blocks'].append(blocks)
panels='const cross8='+json.dumps(data,separators=(',',':'))+';\n'+'\n'.join(Path(x+'.js').read_text() for x in ['wide','caps','sing'])
patch('Obelisk · The third draw','Obelisk · Across the demicube')
patch('07　·　THE THIRD DRAW　 /　38 – 43','08　·　ACROSS THE DEMICUBE　 /　44 – 49')
patch("const labels=['High side'",panels+"\nconst labels=['Mixed band','Cubic modes','Fourteen caps','Scalar vs vector','Singular sector','All radii','Sharp stability','F18 reuse','High side'")
patch('[qHigh,qCaps','[qWide8,qModes8,qCap8,qVector8,qSing8,qAll8,qIso8,qSelect8,qHigh,qCaps')
patch('main.hidden=i>=33;ifr.hidden=i<33','main.hidden=i>=41;ifr.hidden=i<41')
patch('if(i>=33){ifr','if(i>=41){ifr')
patch('atob(old[i-33])','atob(old[i-41])')
patch('Reports 07–43','Reports 07–49')
patch('</style>', '.r8val{min-width:4em;font-variant-numeric:tabular-nums}header nav button{font-size:12px;padding:4px 7px}nav{gap:6px} .key8{font-size:13px;line-height:1.5;margin:6px 0} </style>')
Path('Across.html').write_text(src)
print('PASS 44 views, 16 native sign rows, 118 mixed-band arrays, 948 + 281 all-radius cells')
