import json
from pathlib import Path
data=[json.loads(Path('data/'+p+'.json').read_text()) for p in ['arms','armsWide','service']]
Path('Return.html').write_text(Path('lab.template').read_text().replace('DATA_HERE',json.dumps(data,separators=(',',':'))))
