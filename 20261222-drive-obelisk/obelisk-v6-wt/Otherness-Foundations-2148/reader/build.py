from pathlib import Path
import json,os,re,html
os.chdir(Path(__file__).resolve().parent.parent)
d=json.loads(Path('witness/polar.json').read_text())
template=Path('reader/template.html').read_text()
def vis(m):
 i,label,buttons=m[1],m[2],m[3]
 return '<div class="vis"><div class="bar">'+buttons+'<div class="actions"></div></div><svg class="plot" role="img" aria-label="'+label+'. Drag or use arrow keys to rotate." id="'+i+'"></svg><div class="status" id="'+i+'Info" aria-live="polite"></div></div>'
template=re.sub(r'<figure id="(\w+)" title="(.*?)">(.*?)</figure>',vis,template)
assert '<figure' not in template
Path('Read.html').write_text(template.replace('REPLACE_DATA',json.dumps(d,separators=(',',':'))).replace('REPLACE_JS',Path('reader/atlas.js').read_text()))
