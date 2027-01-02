from pair import *
db=dict(banks=BANKS,rows=ROWS,menu=MENU,route=ROUTE,panels=P)
for name in ('pair','drive','paths','native','engine'):
    db[name]=json.loads(Path('evidence/'+name+'.json').read_text())
db['origins']={}
for n,g in BANKS.items():
    db['origins'][n]=[list(p)for p in automorphisms(g)]
html=Path('lab.html').read_text().replace('__DATA__',json.dumps(db,separators=(',',':'))).replace('__CODE__',Path('lab.js').read_text())
out=Path('index.html')
if '--record'in sys.argv:out.write_text(html)
assert out.read_text()==html
