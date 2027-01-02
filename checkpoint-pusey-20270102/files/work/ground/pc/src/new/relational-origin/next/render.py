from guards import *
base=Path('../mark/atlas.in').read_text()
style=base.split('<style>')[1].split('</style>')[0]
util=base[base.index('const $='):base.index('function partition(')]
data={k:json.loads(Path(k+'.json').read_text())for k in ('guards','ability','sections','future')}
for q in data['guards']['Q']:del q['paths']
save('../next.html',Path('atlas.in').read_text().replace('@@UTIL@@',util).replace('@@STYLE@@',style).replace('@@DATA@@',json.dumps(data,separators=(',',':'))))
