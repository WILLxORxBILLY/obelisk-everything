"""Extend the frozen atlas. Preserve the historical partial coverage as a separate view."""
from pathlib import Path
import json,csv,zstandard,io
src=Path('../../bridge/atlas/Bridge.html').read_text()
def patch(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
phase=[[float(t['phase_center_approx']),int(t['order']),t['edges']] for t in csv.DictReader(open('../extension/phase.csv'))]
data=zstandard.ZstdDecompressor().decompress(Path('../bulk/ledger/summary.csv.zst').read_bytes())
boxes=[[int(t[k]) for k in ['id','left','right','mode','nodes','certified','depth']]+[float.fromhex(t['margin'])] for t in csv.DictReader(io.StringIO(data.decode()))]
assert {x[0] for x in boxes}==set(map(int,Path('../../bridge/endpoint/ledger/open.txt').read_text().split()))
assert len(boxes)==6283 and sum(t[5] for t in boxes)==4188625
panels='const data12='+json.dumps(dict(phase=phase,boxes=boxes),separators=(',',':'))+';\n'+Path('common.js').read_text()+'\n'
patch('Obelisk · The third draw','Obelisk · One population')
patch('11　·　THE THIRD DRAW　 /　61 – 66','12　·　ONE POPULATION　 /　67 – 74')
patch("const labels=['Pair price'",panels+"\nconst labels=['Seventh slot','Four signs','Retained frame','Shared load','Mixed spectra','Finite converse','Upper proof','Packing','Phase lines','Pair price'")
patch("'Endpoint audit','Population'","'65 · Prior audit','Population'")
patch('[price11,triple11','[depth12,reuse12,frame12,contact12,mixed12,compact12,proof12,pack12,phase12,price11,triple11')
patch('main.hidden=i>=59;ifr.hidden=i<59','main.hidden=i>=68;ifr.hidden=i<68')
patch('if(i>=59){ifr','if(i>=68){ifr')
patch('atob(old[i-59])','atob(old[i-68])')
patch('Reports 07–66','Reports 07–74')
patch('header nav button{padding:3px 6px}','header nav button{padding:3px 6px}nav button:nth-child(-n+9){border-color:#7fcac0;font-weight:650}nav{max-height:115px;overflow:auto}')
patch(" main.insertAdjacentHTML('beforeend','<footer>",''' if(i===14)main.insertAdjacentHTML('afterbegin',note('Historical ledger from Report 65. See Upper proof for the completed supplement.',true));
 main.insertAdjacentHTML('beforeend','<footer>''')
Path('Consistency.html').write_text(src)
print('71 offline views and 6283 complementary trees')
