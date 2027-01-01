"""Embed audited tables in a standalone page."""
from pathlib import Path
import json
data=Path('seam.json').read_text().strip()
assert {k:len(v)for k,v in json.loads(data).items()}=={'E':64,'U':64}
base=Path('lab.html').read_text().split('</style>')[0].replace('Where the reference lives','Six seams in a reversible contact word')
Path('seam.html').write_text(base+Path('seam_body.inc').read_text().replace('__DATA__',data))
