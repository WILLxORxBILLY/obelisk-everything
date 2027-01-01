from gates import *
base=Path('../mark/atlas.in').read_text()
style=base.split('<style>')[1].split('</style>')[0]
util=base[base.index('const $='):base.index('function partition(')]
# Restore each chosen demand from the pinned operations. The atlas recomputes products and
# independent masks. The run list in the verification script is never fed to the page.
data=dict(J=J,P=P,H=H,R=ROSTER,path={t:pin(t)[1]for t in ROSTER},words=json.loads(Path('words.json').read_text()))
save('../succession.html',Path('atlas.in').read_text().replace('@@UTIL@@',util).replace('@@STYLE@@',style).replace('@@DATA@@',json.dumps(data,separators=(',',':'))))
