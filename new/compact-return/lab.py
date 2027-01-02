from pathlib import Path
import json
def get(s):return json.loads(Path('data/'+s+'.json').read_text())
a=get('adaptive');p=get('paths');c=get('charge')
lab=dict(routes=a['paths'],source=p['source'],resume=p['resume'],form=p['form'],q=p['charge'],rows=c['rows'],qmask=c['chargeMask'],events=c['event'],cuts=c['cuts'],tree=a['joint'],local=a['raw'],panel=get('event')['resume'])
Path('Lab.html').write_text(Path('lab.template').read_text().replace('PAYLOAD_X',json.dumps(lab,separators=(',',':'))))
