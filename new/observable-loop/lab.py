from pathlib import Path
import json
def load(name):return json.load(open('data/'+name+'.json'))
d=load('combined')
d['logs']=load('tour')['logs'];d['charged']=load('contrast')['charged']
Path('Loop.html').write_text(Path('layout.html').read_text().replace('__DATA__',json.dumps(d,separators=(',',':'))))
