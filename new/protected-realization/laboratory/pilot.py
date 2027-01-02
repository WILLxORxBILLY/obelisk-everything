"""Strict offline scoring for a future ordered four-bit acquisition. No network."""
import hashlib, json, sys
from pathlib import Path

def check(ok,reason):
    if not ok:raise ValueError(reason)
def score(doc):
    check(type(doc)==dict and doc.get('format')=='S4-raw-v1','format')
    check(doc.get('order')=='c3c2c1c0','read order')
    rows=doc['batches']
    check(type(rows)==list and len(rows)==16,'require 16 batches')
    seen=set()
    z=x=p=idle=0
    for i,r in enumerate(rows):
        check(r['basis']=='ZX'[i%2] and r['sequence']==i,'acquisition order')
        check(type(r['record'])==str and r['record'].strip() and r['record'] not in seen,'duplicate or missing job and batch locator')
        seen.add(r['record'])
        check(type(r['shots'])==list and len(r['shots'])==128,'batch size')
        for s in r['shots']:
            check(type(s)==str and len(s)==4 and not set(s)-set('01'),'raw shots only')
            idle+=s[:2]!='00'
            if i%2:x+=s[2]!=s[3]
            else:
                z+=s[3]=='1'
                p+=s[2]!=s[3]
    return dict(status='Unverified input. Independent job and controls audit required.',
                shots=2048,spectator_nonzero=idle,z=z,x=x,odd_Z=p,F=z+x,G=p+x,
                original_screen=z+x<=400,additional_entanglement_screen=p+x<=391)
def emit(dest):
    dest=Path(dest)
    for b,h in [('Z','00c1b01f164196b1e97a20b25dea6882da1f550598e72c40bcc94cc51542c961'),
                ('X','ab52800206545b07b0347c60683eb94bfdd45ab8d8b0b27f97697c63a3454da9')]:
        raw=Path('../device/pilot',f'S4_{b}.qasm').read_bytes()
        check(hashlib.sha256(raw).hexdigest()==h,'changed pilot')
        s=raw.decode().replace('hqslib1.inc','qelib1.inc')
        for angle,t in [('0.5','pi/2'),('3.5','-pi/2')]:
            for axis,phase in [('rx','0.0'),('ry','0.5')]:
                s=s.replace(f'U1q({angle}*pi,{phase}*pi)',f'{axis}({t})')
        s=s.replace('RZZ(0.25*pi) q[0],q[1];','cx q[0],q[1];\nrz(pi/4) q[1];\ncx q[0],q[1];')
        (dest/f'portable_{b}.qasm').write_text(s)
if __name__=='__main__':
    if sys.argv[1]=='--emit':emit(sys.argv[2])
    else:print(json.dumps(score(json.loads(Path(sys.argv[1]).read_text())),indent=2))
