from proof import *
db=dict(banks=BANKS,rows=ROWS,audit=json.loads(Path('evidence/audit.json').read_text()))
html=Path('lab.html').read_text().replace('__DATA__',json.dumps(db,separators=(',',':'))).replace('__CODE__',Path('lab.js').read_text())
out=Path('index.html')
if '--record'in sys.argv:out.write_text(html)
assert out.read_text()==html
