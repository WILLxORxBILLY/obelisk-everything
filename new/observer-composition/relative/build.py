from pathlib import Path
import json
data=json.loads(Path('certificate.json').read_text())
data['tour']=json.loads(Path('tour.json').read_text())
data['native']=json.loads(Path('complete.json').read_text())
Path('index.html').write_text(Path('lab.html').read_text().replace('__DATA__',json.dumps(data,separators=(',',':')).replace('<','\\u003c')).replace('__CODE__',Path('lab.js').read_text()))
