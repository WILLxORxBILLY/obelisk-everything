from works import *
import sys
r={x['id']:x for x in read('works.csv')}
for n in sys.argv[2:]:
 x=r['W'+n.zfill(5)];p=Path(x['source']);print(n,p.name,p.parent.name,x['title'][:64])
 if sys.argv[1]=='s':print(x['statement'][:316])
 if sys.argv[1]=='h':print(' '.join(l[:82] for l in p.read_text(errors='replace').splitlines() if l.startswith(('## ','### ')))[:445])
