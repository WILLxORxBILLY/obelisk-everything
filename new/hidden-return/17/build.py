from pathlib import Path
import json
d={k:json.loads(Path('data',k+'.json').read_text()) for k in ('panel','signals','service','cohort','reuse','fidelity','seam','infer')}
Path('atlas/index.html').write_text(Path('atlas.html').read_text().replace('INLINE17',json.dumps(d,separators=(',',':'))))
