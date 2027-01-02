from pathlib import Path
from fractions import Fraction
import csv,json
def data(file):
    def value(x):
        try:return float(Fraction(x))
        except ValueError:return x
    with open('../'+file+'.csv') as h:
        return [{k:value(v) for k,v in row.items()} for row in csv.DictReader(h)]
d={k:data(file) for k,file in [('path','rigid/branch'),('reader','charged/readers'),('count','cross/curves'),('entropy','entropy/frontier'),('period','selector/period'),('slabs','boost/slabs')]}
d['pencil']=data('sharp/pencil')
d['cells']=[[]for i in range(11)]
for row in csv.DictReader(open('../rays/ledger.csv')):
    d['cells'][int(row['relation'])].append([row['path'],row['method']])
assert sum(map(len,d['cells']))==2267
d['matrix']=[int(i)/100000 for i in Path('../rays/matrices.txt').read_text().split()]
page=Path('template.html').read_text().replace('/*DATA*/',json.dumps(d,separators=(',',':'),allow_nan=False)).replace('TABSHERE',Path('tabs.js').read_text()).replace('BODYHERE',Path('body.js').read_text())
Path('Frontier.html').write_text(page)
