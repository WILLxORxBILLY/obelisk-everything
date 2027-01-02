from pathlib import Path
from fractions import Fraction
import csv,json
def data(file):
    def value(x):
        try:return float(Fraction(x))
        except ValueError:return x
    with open('../'+file+'.csv') as h:
        return [{k:value(v) for k,v in row.items()} for row in csv.DictReader(h)]
d={"redraw":data("redraw/trajectory"),"levels":data("fisher/levels")}
d["bank"]=[22,41,73,134,97,146,148,104]
d["lifts"]=[sorted(int(v["mask"]) for v in data("../resolve26/charged/readers") if v["sensitive"] and not v["parity"] and int(v["signBits"])%16==i) for i in range(16)]
assert all(len(pair)==2 for pair in d["lifts"])
d["checks"]=json.loads(Path("../lifts/check.log").read_text().split("Four-label test basis ")[1].split(" offset")[0])
d["good"]=[i for i in range(65536) if all((i&j).bit_count()%2==0 for j in d["checks"])]
assert len(d["good"])==64
d['cells']=[[]for i in range(11)]
for row in csv.DictReader(open('../balanced/ledger.csv')):
    d['cells'][int(row['relation'])].append([row['path'],row['method']])
assert sum(map(len,d['cells']))==3704
page=Path('template.html').read_text().replace('/*DATA*/',json.dumps(d,separators=(',',':'),allow_nan=False)).replace('TABSHERE',Path('tabs.js').read_text()).replace('BODYHERE',Path('body.js').read_text())
Path('Frontier.html').write_text(page)
