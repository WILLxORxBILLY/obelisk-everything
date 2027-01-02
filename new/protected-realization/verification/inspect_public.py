"""Reduce the public studio telemetry to field names and coverage. No execution requests."""
from pathlib import Path
from html.parser import HTMLParser
import sys,json,re
from urllib.request import urlopen
from hashlib import sha256

BASE='https://spe.hzmusic.tech'
URLS={'quantum':'/quantum','quantum-node':'/api/quantum-node','receipt':'/api/quantum/receipt','activity':'/api/quantum/activity'}
class Choices(HTMLParser):
    def __init__(self):
        super().__init__()
        self.field=None
        self.options={}
    def handle_starttag(self,tag,attrs):
        if tag=='select':
            self.field=dict(attrs).get('id')
        if tag=='option' and self.field:
            self.options.setdefault(self.field,[]).append(dict(attrs).get('value'))
    def handle_endtag(self,tag):
        if tag=='select': self.field=None

def reduce_pages(data):
    j=lambda name:json.loads(data[name])
    page=data['quantum'].decode()
    parser=Choices()
    parser.feed(page)
    node=j('quantum-node')
    rows=j('activity')
    rec=node['lastHardwareQpuReceipt']
    r=j('receipt')
    def fields(d,names):
        return {n:d.get(n) for n in names.split()}
    def summary(d):
        return dict(fields(d,'jobId backend status numQubits shots executedAt distinctStates engine'),
                    fields=sorted(d),sampleLabels=len(d.get('sampleCounts',{})),
                    sampleCountSum=sum(d.get('sampleCounts',{}).values()))
    return {'scope':'Unrelated public metadata. No submission or S4 data.',
        'sources':{name:dict(url=BASE+URLS[name],sha256=sha256(b).hexdigest()) for name,b in data.items()},
        'publishedHeartbeat':node.get('lastHeartbeat'),'selectOptions':parser.options,
        'studio':{'advertisesFallback':'co-processors ensure 100% live uptime' in page.lower(),
          'hardwareSelection':"mode: isCoProcessor ? 'emulator' : 'hardware'" in page,
          'eightQubitHint':bool(re.search(r"mode: isCoProcessor .*?\s+numQubits: 8",page))},
        'lastHardware':summary(rec),'displayReceipt':summary(r),
        'target':rows['backends'].get('ibm_marrakesh'),
        'hardwareMarked':[fields(z,'jobId created backend isHardwareQpu') for z in rows['recentJobs'] if z.get('isHardwareQpu') is True],
        'activityLength':len(rows['recentJobs'])}
if __name__=='__main__':
    # Only public read-only resources linked from the studio.
    if sys.argv[1:]==['--refresh']:
        data={name:urlopen(BASE+u,timeout=20).read() for name,u in URLS.items()}
    elif len(sys.argv)==2:
        data={name:(Path(sys.argv[1])/name).read_bytes() for name in URLS}
    else:raise SystemExit('Specify saved response directory or --refresh')
    print(json.dumps(reduce_pages(data),indent=2))
