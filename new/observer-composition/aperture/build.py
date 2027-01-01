from pathlib import Path
import json,base64
def j(f):return json.loads(Path(f).read_text())
def b(f):return base64.b64encode(Path(f).read_bytes()).decode()
data=dict(feedback=j('feedback.json'),route=j('routing.json'),trits=j('trit.json')['cases'],proof=j('results.json'),traces=j('native/traces.json')['cases'],gate=j('../contact/gate.json'),grades=j('cad/schedule.json')['grades'])
raw=Path('shell.html').read_text()
for k,v in [('THREE',Path('vendor/three.min.js').read_text()),('DATA',json.dumps(data,separators=(',',':'))),('CAD',b('cad/Aperture.glb')),('FALL',b('vendor/fallback.jpg')),('APP','\n'.join(Path(p+'.js').read_text() for p in ['engine','apparatus','orders','modes','mixer','routes','controls']))]:
 raw=raw.replace('__'+k+'__',v)
Path('index.html').write_text(raw)
