"""Compare Core XXVI replay to its archived receipt, which omits expanded sign lists."""
from pathlib import Path
import json, subprocess as sp
base=Path(__file__).resolve().parents[1]/'concordance'
raw=sp.check_output(['node',base/'core26-replay.js'])
actual=json.loads(raw)
receipt=json.loads((base/'core26-receipt.json').read_text())
for f in actual['fixtures']:
    for chart in ('E','U'):
        if len(f[chart].pop('signlist'))!=f[chart]['signTerms']:
            raise SystemExit('sign length mismatch')
c=receipt['check_counts']
if (actual['fixtures']!=receipt['fixtures'] or
    actual['totals']!=dict(same=c['common_phase'],one=c['differential_one'],two=c['differential_two'],checks=c['cyclic'])):
    raise SystemExit('Core XXVI mismatch')
print('PASS',actual['totals'])
for script,number in [('core27-replay.js',27),('core28-gl4-nonsplit.js',28),('core28-triangle-and-center.js',28),('core29-replay.js',29)]:
    result=json.loads(sp.check_output(['node',base/script],input=raw))
    expected=json.loads((base/f'core{number}-receipt.json').read_text())
    if isinstance(result,list):
        result={'gl4':result}
    if not result or any(expected.get(k)!=v for k,v in result.items()):
        raise SystemExit('receipt mismatch '+script)
    print('PASS',script,list(result))
