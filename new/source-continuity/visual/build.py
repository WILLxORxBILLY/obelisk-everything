"""Build a single completely offline atlas using the original checkpoint data."""
import json,os,subprocess
from pathlib import Path
src=Path(__file__).resolve().parent
root=src.parent
prior=root.parent/'shared-evidence'
def load(f):return json.loads(f.read_bytes())
def old(k):return load(prior/'data'/(k+'.json'))
data=dict(tariff=load(root/'data/tariff.json'),paths=load(root/'data/paths.json'),plane=dict(word=[0,0,0],trace=[dict(g=g,p=[i%2,1-i%2])for i,g in enumerate([[1,2],[3,1],[2,3],[1,2]])]),
          service=old('service')['runs'][11:13],contact=old('contacts')[1]['patterns'],
          seeds=old('seeds')['all'],old=(prior/'index.html').read_text())
assert [x['moved'] for x in data['service']]==[False,True]
v=src/'payload.json';v.write_text(json.dumps(data,separators=(',',':')))
try:
    cmd=os.environ.get('ESBUILD',str(src/'node_modules/.bin/esbuild'))
    raw=subprocess.check_output([cmd,'atlas.js','--bundle','--legal-comments=none','--minify','--charset=utf8','--target=es2020'],cwd=src).decode()
finally:v.unlink()
raw=raw.replace('</script','<\\/script')
page=(src/'page.html').read_text().replace('BRANCH','research/source-continuity-cf2eac38-7a2e').replace('APP_JS',raw)
page="\n".join(row.rstrip() for row in page.split("\n")).rstrip()+"\n"
(root/"index.html").write_text(page)
print('Offline atlas',len(page.encode()),'bytes')
