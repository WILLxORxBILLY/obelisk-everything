import json,base64,subprocess,os
from pathlib import Path
d=json.load(open('results.json'))
d['model']=json.load(open('model.json'))
d['audit']=json.load(open('audit.json'))
d['old']=base64.b64encode(Path('../13/lab.html').read_bytes()).decode()
js=subprocess.check_output([os.environ.get("BUNDLE","node_modules/.bin/esbuild"),"view.js","--bundle","--minify","--legal-comments=inline"]).decode()
page=Path('studio.html').read_text().replace('ATLAS_JS',js.replace('</script','<\\/script')).replace('ATLAS_DATA',json.dumps(d,separators=(',',':')))
Path('Atlas.html').write_text(page+'\n<!--\n'+Path('THREE-LICENSE.txt').read_text()+'-->\n')
file=Path('Atlas.html')
file.write_bytes(b'\n'.join(t.rstrip() for t in file.read_bytes().split(b'\n')))
