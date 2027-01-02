from pathlib import Path
import json
obj={n:json.loads(Path('data',n+'.json').read_text())for n in ['swaps','tree','rings','frontFull','frames','layers']}
Path('Lab.html').write_text(Path('lab.template').read_text().replace('NATIVE_RESULTS',json.dumps(obj,separators=(',',':'))))
