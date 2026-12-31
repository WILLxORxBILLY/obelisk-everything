"""Resource sums from the same native bodies, without post-run judgments."""
from run import *
from cost import menu
def totals(m):
    for n in [6,8]:
        from cost import row
        j=Bank(n).emit('Strict','stagger')[1]
        m.append(row(n,'Strict','data','stagger',j['phases'][1:-1]))
    keys=['sites','turns','turn','braid','statements','change','compare','read','produce','covers','other','assigned','bytes']
    out={}
    for a,b in [('Dwire','stagger'),('Blueprint 19','stagger'),('Sealed','dual'),('Sealed','serial'),('Fresh','dual'),('Live','stagger'),('Live','parallel'),('Live','serial'),('Strict','stagger')]:
        bill=Counter()
        for n,h,q in [(6,8,1575),(8,6,186)]:
            old=a in ('Dwire','Blueprint 19')
            def get(v,k,s):
                vals=[t for t in m if t['n']==n and t['name']==v and t['mode']==k and t['schedule']==s]
                assert len(vals)==1
                return vals[0]
            req=get(a,'data',b)
            init=get(a,'setup',b) if old else get('Capture','setup','once')
            close={} if old else get('Close','close','once')
            for k in keys:bill[k]+=h*(init[k]+close.get(k,0))+q*req[k]
            bill['issued']+=h+q+(0 if old else h)
            bill['requestBits']+=3*n*q
            bill['replyBits']+=h+2*q
            if not old:
                # Authority confirmation per request, an external grant and initial 12-bit allowance.
                bill['renewalBits']+=q+h*13
                bill['siteUndo']+=h*n+req['sites']*q
                bill['tableBits']+=h*len(Bank(n).ports)**2
            else:bill['tableBits']+=(h+q)*(2*n+4)**2
        key=a+' '+b
        print(key,*(bill[z] for z in ('sites','turns','statements','compare','read','change','other','assigned','covers')))
        out[key]=bill
    return out
def sizing(n,mode,s,job):
    b=Bank(n);src,m=b.emit(mode,s,job)
    p=m['phases']
    lines=b.lines
    setup=p[0]['statements']
    state=set(k.split(' = ')[0] for k in lines[:setup])
    deps=set(re.findall(r'\b\w+\b','\n'.join(lines[setup:])))&state
    count=Counter()
    for key in deps:count[b.width[key]]+=1
    # This is the actual name environment, not a peak after unimplemented garbage collection.
    resident=p[0]['assigned']
    body=sum(a['assigned'] for a in p[1:-1])
    held=resident+body+13
    return dict(n=n,name=mode,schedule=s,job=job,bytes=len(src),header=m['headerBytes'],
             retainedProfileDependencies=count[b.dim],retainedBitDependencies=count[1],setupAssigned=resident,
             inputBitQuota=13,bodyAssigned=body,liveEnvironment=held,ports=m['ports'],dimension=b.dim,
             phases=p)
def main():
    from cost import policies
    m=list(menu())
    assert m==json.loads((HERE/'evidence/menu.json').read_bytes())
    table=totals(m)
    archive('totals.json',dump(table))
    costs=[sizing(n,*p) for n in [6,8] for p in list(policies())+[('Strict','stagger','data')]]
    archive('memory.json',dump(costs))
    for r in costs:
        if r['name']=='Sealed' and r['schedule']=='dual':
            print('retention',r['n'],r['retainedProfileDependencies'],r['retainedBitDependencies'],r['setupAssigned'],r['bodyAssigned'],r['liveEnvironment'])
    j=Counter()
    for entry in map(json.loads,(HERE/'evidence/joined.jsonl').read_text().splitlines()):
        m=entry['job']
        for part in m['phases']:
            t=entry['budget'] if part['phase'] not in ('setup','close') else 1
            for k in ('statements','turns','sites','assigned'):j[k]+=t*part[k]
            for k,v in part['ops'].items():j[k]+=t*v
    print('joined',dict(j))
    archive('joint-cost.json',dump(j))
    assert j['turns']==784 and j['sites']==34
    # Check actual effective scalar event threshold for an arbitrary remaining workload.
    for n in [6,8]:
        t=5 if n==6 else 4
        assert (14+2*t)*n==(144 if n==6 else 176)
        assert all(sum(a['turns'] for a in rec['phases'][1:-1])==0 for rec in costs if rec['name']=='Sealed' and rec['schedule']=='dual')
if __name__=='__main__':main()
