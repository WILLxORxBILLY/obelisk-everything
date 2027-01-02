"""Only the preparation and propagation process opens the key. Decoder invoked separately."""
from concurrent.futures import ThreadPoolExecutor
from decimal import Decimal as D
import hashlib,json,subprocess,sys
from pathlib import Path

here=Path(__file__).resolve().parent
key=(here/'sealed/key.json').read_bytes()
assert hashlib.sha256(key).hexdigest()==(here/'public/commitment.txt').read_text().strip()
waveform=here/'public/reference.csv'
assert hashlib.sha256(waveform.read_bytes()).hexdigest()=='2b2531505de520756473a57a5623dd6cbac80a0d200e1e70adf1f3e1580d1a0f'
rows=json.loads(key)['rows']
config={'primary':['512','16','2048'],'repeat':['640','20','2560']}
tag=sys.argv[1]
def run(row):
    return subprocess.check_output([str(here/'fem'),*config[tag],str(waveform)],
        input=' '.join(map(str,row['coeff'])),text=True).strip().split()
with ThreadPoolExecutor(4) as pool: noiseless=list(pool.map(run,rows))
(here/f'sealed/{tag}-nominal.json').write_text(json.dumps(noiseless))
powers=[[str(D(x)+D(str(z))) for x,z in zip(pair,row['noise'])] for pair,row in zip(noiseless,rows)]
(here/f'public/{tag}-powers.json').write_text(json.dumps(powers,indent=2)+'\n')
