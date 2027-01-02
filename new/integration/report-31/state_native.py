"""Peer checkpoint 1f868094. Model split and ordered grouping only."""
import re
from bridge import root,run,write
def fold(m):
    a,*b=m[1].split(',')
    for x in b:a=f'enact({a},{x})'
    return a
ledger={}
for f in ['StateGeometry','LocalGeometry']:
    text=(root/(f+'.obl')).read_text()
    for part in re.split(r'(?=^model )',text,flags=re.M)[1:]:
        name=part.split()[1]
        src=re.sub(r'enact\((g[0-9](?:,g[0-9])+)\)',fold,part)
        src=re.sub(r'enact\((w\d+),(w\d+),enact\(',r'enact(enact(\1,\2),enact(',src)
        src=re.sub(r"enact\((w[0-9]+(?:,w[0-9]+)+)\)",fold,src)
        _,ledger[name]=run(name,src)
assert sum(h['total']for h in ledger.values())==2426
write('peer',ledger)
