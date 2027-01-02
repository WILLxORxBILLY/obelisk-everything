from fibres import *
data={k:json.loads(Path(k+'.json').read_text())for k in ('twins','frames','wires','controls','refine')}
for d in data['twins'].values():del d['deck']
save('../mark.html',Path('atlas.in').read_text().replace('@@DATA@@',json.dumps(data,separators=(',',':'))))
