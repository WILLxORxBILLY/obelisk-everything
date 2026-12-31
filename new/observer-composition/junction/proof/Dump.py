"""Emit the compiler's actual tuples unmodified for independent Lean checking."""
import hashlib
import json
from pathlib import Path
import struct
import sys

here = Path(__file__).resolve().parent
sys.path.insert(0, str(here.parent / 'machine'))
import lower

root = Path(sys.argv[1])
(root/'words').write_text('\n'.join((*lower.T, *lower.FAST))+'\n')
ledger = json.loads((here.parent/'machine'/'ledger.json').read_text())
for mode in ['taps', 'raw', 'edge']:
    path = root/mode
    with path.open('wb') as out:
        for op in lower.schedule(mode):
            out.write(struct.pack('<iHH', *op, *([65535]*(3-len(op)))))
    assert hashlib.sha256(path.read_bytes()).hexdigest() == ledger[mode]['sha']
    lower.build.cache_clear()
