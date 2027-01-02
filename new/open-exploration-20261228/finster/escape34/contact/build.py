from pathlib import Path
from fractions import Fraction as Q
import csv,json
assert __debug__
p=Path('../plates')
with open('../sharp/charge.csv') as f:data=[[float(Q(a)) for a in k] for k in list(csv.reader(f))[1:]]
assert len(data)==401 and max(row[2] for row in data)<1028
tpl=(p/'template.html').read_text().replace('265+i','271+i').replace(' /  270',' /  272')
js=(p/'body.js').read_text()
js=js[js.index('function graph'):js.index('if(ix===0)')]+Path('active.js').read_text()
s=tpl.replace('TABSHERE',Path('tabs.js').read_text()).replace('BODYHERE',js).replace('/*DATA*/',json.dumps(data,separators=(',',':')))
Path('Contact.html').write_text(s)
