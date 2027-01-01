from model import *
from version import D5,R5
base=Path('../mark/atlas.in').read_text()
style=base.split('<style>')[1].split('</style>')[0]
util=base[base.index('const $='):base.index('function partition(')]
data=json.loads(Path('plans.json').read_text())
data.update(down=D5,ref=R5)
data["signs"]=[[int(x) for x in r.split(",")[4:]] for r in Path("residuals.csv").read_text().splitlines()[1:]]
save('../live.html',Path('atlas.in').read_text().replace('@@UTIL@@',util).replace('@@STYLE@@',style).replace('@@DATA@@',json.dumps(data,separators=(',',':'))))
