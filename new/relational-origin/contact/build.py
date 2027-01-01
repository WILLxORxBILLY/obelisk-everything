from gate import save
from compiler import fixed
from pathlib import Path
import json
fns=[fixed([m>>i&1 for i in range(8)])for m in range(256)]
rows=json.loads(Path('cases.json').read_text())
gates={bank:[dict(v,xid=j)for j,v in enumerate(a)] for bank,a in rows.items()}
src=Path('index.in').read_text().replace('@LINE@',Path('line.json').read_text().strip()).replace('@GATES@',json.dumps(gates,separators=(',',':'))).replace('@WORDS@',json.dumps(fns,separators=(',',':')))
save('../contact.html',src)
