"""Independent test references. Never read by a compiler or deployed control."""
from demand import *
v=json.loads((here/'context/routes.json').read_text())
Path(os.environ['DEST'],'generated','reference.bin').write_bytes(bytes(i for tag in 'EU' for row in v[tag] for key in ['grades','local','signs'] for i in row[key]))
