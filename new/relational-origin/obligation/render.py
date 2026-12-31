"""Embed the actual input tables, the three-link dart order and the native receipts."""
from pathlib import Path
from fold import buttons,reps
from net import local
import json,sys
def data():
    return dict(darts=local(3),trials={k:[W[b] for b in buttons] for k,W in reps()},
                trace=json.loads(Path('run.json').read_text()))
if __name__=='__main__':
    output=Path('explorer.in').read_text().replace('@@DATA@@',json.dumps(data(),separators=(',',':')))
    path=Path('../service.html')
    if '--write' in sys.argv:path.write_text(output)
    assert path.read_text()==output
