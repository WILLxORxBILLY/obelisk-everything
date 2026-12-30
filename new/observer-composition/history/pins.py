"""Verify the pinned text, Lean imports and executable controls, optionally against Git."""
from pathlib import Path
from hashlib import sha256
import os,subprocess
refs={'integration':('ce65596c73becb07441694f50e496d68c27c188e','new/integration/report-08/'),
      'origin':('a02af82478e3fb746d717e3e9393c76afaecf16e','new/relational-origin/')}
lines=[]
def check(f,team,source):
    rev,d=refs[team]
    content=f.read_bytes()
    if os.environ.get("CHECK_REFS")=="1":
        assert subprocess.check_output(['git','show',rev+':'+d+source])==content, str(f)
    lines.append('\t'.join([str(f),sha256(content).hexdigest(),rev,d+source]))
for team in refs:
    for f in sorted((Path('refs')/team).glob('*')):
        name=f.name
        if team=='origin' and f.suffix=='.md':
            name='REPORT-'+name
        check(f,team,name)
for name in ['Origin.lean','Motion.lean','Occurrence.lean','Guard.lean']:
    check(Path('../realize/peers/origin')/name,'origin',name)
for name in ['Operational.lean','Operational.obl']:
    check(Path('../realize/peers/policy')/name,'integration',name)
data='\n'.join(lines)+'\n'
assert len(lines)==26
manifest=Path('pins.tsv')
if not manifest.exists() and os.environ.get('CHECK_REFS')=='1':
    manifest.write_text(data)
assert manifest.read_text()==data
print('Checked',len(lines),'pinned files against hashes and paths.')
if os.environ.get('CHECK_REFS')=='1':
    print('All pinned files also matched the Git objects.')

lines=[]
refs.update({'laterOrigin':('bab659d9eab282435c4e3d589dcf68a87765f19d','new/relational-origin/exterior/'),
             'laterIntegration':('c37a97ff9fdc4661aaa5bdd29e1ae12af0a06232','new/integration/report-09/')})
for f in sorted(Path('update').glob('*')):
    if f.suffix in {'.lean','.obl'}:
        check(f,'laterIntegration' if f.stem=='Trace' else 'laterOrigin',f.name)
assert len(lines)==6
manifest=Path('update/pins.tsv')
data='\n'.join(lines)+'\n'
if not manifest.exists() and os.environ.get('CHECK_REFS')=='1':
    manifest.write_text(data)
assert manifest.read_text()==data
print('Checked six additional peer sources for the retest comparison.')
if os.environ.get('CHECK_REFS')=='1':
    print('All six updates matched their pinned Git objects.')
