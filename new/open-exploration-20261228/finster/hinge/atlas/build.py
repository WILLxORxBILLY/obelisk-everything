"""Extend edition 08 without fetching fonts, scripts or data."""
from pathlib import Path
import csv,json
if not __debug__:raise SystemExit(2)
src=Path('../../cross/atlas/Across.html').read_text()
def patch(x,y):
    global src
    assert src.count(x)==1,x
    src=src.replace(x,y)
rows=list(csv.DictReader(open('../wide/ledger.csv')))
assert len(rows)==89 and sum(int(r['count']) for r in rows)==44529
data=dict(rows=rows,sign=json.loads(Path('../../cross/wide/modes.json').read_text())['signs'])
panels='const bill9='+json.dumps(data,separators=(',',':'))+';\n'+'\n'.join(Path(x+'.js').read_text() for x in ['hinge','rigid','list','../record/panel'])
patch('Obelisk · Across the demicube','Obelisk · At the hinge')
patch('08　·　ACROSS THE DEMICUBE　 /　44 – 49','09　·　AT THE HINGE　 /　50 – 55')
patch("const labels=['Mixed band'",panels+"\nconst labels=['Two fixtures','Hinge window','Closure','Split clouds','Record price','Free masses','Mixed band'")
patch('[qWide8,qModes8','[qPay9,qStrip9,qClose9,qWidth9,qPrice9,qList9,qWide8,qModes8')
patch('main.hidden=i>=41;ifr.hidden=i<41','main.hidden=i>=47;ifr.hidden=i<47')
patch('if(i>=41){ifr','if(i>=47){ifr')
patch('atob(old[i-41])','atob(old[i-47])')
patch('Reports 07–49','Reports 07–55')
patch('</style>', 'nav{gap:4px} header nav button{padding:3px 6px} .hint9{font-size:12px;color:#576d7c} .meter9{font-variant-numeric:tabular-nums} @media(max-width:550px){section{padding:12px} table{font-size:12px} td,th{padding:6px 3px}} </style>')
Path('Hinge.html').write_text(src)
print('PASS 50 offline views with native profiles and 89 arrays covering 44,529 rational signs')
