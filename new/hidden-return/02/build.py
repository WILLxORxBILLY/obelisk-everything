import csv,json
from pathlib import Path
from fractions import Fraction as F
from gates import G
p={}
for name in ['laws','geometry']:
    for row in csv.DictReader(open('data/'+name+'.csv')):
        k='|'.join(row[i] for i in ('c','rho','pulse','t'))
        if name=='laws':
            p[k]=[row['TV'],row['entropy'],row['K_smooth']]
        else:p[k].append([row['d'],row['U'],row['r2']])
memory={}
for r in csv.DictReader(open('data/memory.csv')):
    if r['menu'] in ('product','switch'):
        memory.setdefault(r['rho']+'|'+r['menu'],[]).append(int(r['records']))
s=Path('atlas.template.html').read_text()
s=s.replace('MEMORY_DATA',json.dumps(memory)).replace('EXACT_DATA',json.dumps(p,separators=(',',':'))).replace('MENU_DATA',Path('data/menu.json').read_text())
Path('atlas/index.html').write_text(s)
