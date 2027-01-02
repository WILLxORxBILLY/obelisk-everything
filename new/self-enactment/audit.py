from orders import *
import os,subprocess
raw=''.join(' '.join(map(str,e+m))+'\n' for e,m in zip(edges,maps))
out=subprocess.check_output([os.getenv('TRACE','./trace')],input=raw.encode()).decode()
(data/'trace.txt').write_text(out)
print(out,end='')
o=json.loads((data/'orders.json').read_text())
z={int(k):v for k,v in o['symmetric'].items()if v};z[16]=o['total']-sum(z.values())
assert z=={int(r.split()[1]):int(r.split()[3])for r in out.splitlines() if 'orders' in r}
