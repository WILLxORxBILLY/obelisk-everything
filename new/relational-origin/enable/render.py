from closure import *
base=Path('../mark/atlas.in').read_text()
style=base.split('<style>')[1].split('</style>')[0]
util=base[base.index('const $='):base.index('function partition(')]
data={k:json.loads(Path(k+'.json').read_text())for k in ('closure','taps','bridge','loss','enlist')}
save('../enable.html',Path('atlas.in').read_text().replace('@@UTIL@@',util).replace('@@STYLE@@',style).replace('@@DATA@@',json.dumps(data,separators=(',',':'))))
