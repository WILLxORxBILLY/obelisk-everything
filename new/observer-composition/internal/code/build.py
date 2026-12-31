"""Emit actual addressed rank-four turn words with live data and fixed endpoint order."""
import json
from compile import *
def stream(n,mode):
    l,w,f=program(n,mode)
    seq=[]
    for op in w:
        t,*a,k=op
        seq.append([target(t),*a,*([-1]*(2-len(a))),spell(op)])
    return seq
if __name__=='__main__':
    modes=('pack','unpack','install','serve')
    costs_by={n:{m:costs(n,m) for m in modes} for n in (4,6,8,10)}
    for n in costs_by:print('code',n,{k:(v['turns'],v['slots']) for k,v in costs_by[n].items()})
    streams={n:{m:stream(n,m) for m in modes} for n in (4,6)}
    Path('ledger.json').write_text(json.dumps(costs_by,indent=2)+'\n')
    Path('streams.json').write_text(json.dumps(streams,separators=(',',':'))+'\n')
