"""One continuing installation per distinct ordered roster. No supplied phase answer table."""
from run import *
from collections import defaultdict
def tapped():
    spec=json.loads((HERE/'entropy/input/words.json').read_bytes())
    w,=[u for u in spec['words'] if u['mode']=='alternating']
    d=w['d'];low=(1<<d)-1
    def pair(v):
        h=v>>(2*d)
        return ((v&low)<<d)^((v>>d)&low)^((h&1)*4095)^(((dot(v,4095))|((h&2)<<1)|((h&4)>>1))<<(2*d))
    acts=[(int(a,16),pair(int(a,16))) for a in w['actors']]
    for slot,seed in enumerate(w['initial']):
        y=int(seed,16);bits=[];words=[]
        for i in range(512):
            bits.append(dot(y,4095));words.append(y&4095)
            for a,m in acts:y^=a*dot(m,y)
        assert y==int(seed,16)
        for i in range(512):
            x=sum(bits[(i+j)%512]<<l for l,j in enumerate([0,4,2,8,6,10,1,3]))
            yield slot,i,words[i],x
def one(host,items,inputs):
    n=items[0]['n'];f=items[0]['frame']
    active=f in (frame(n,0),frame(n,1))
    q=sum(len(t['records']) for t in items)
    limit=q+3*len(inputs)*int(active)
    src,m=Bank(n,f,14).emit()
    # The clock length is fixed by the external workload contract for this regression.
    # It is private to the issuer. The learner has no remaining-budget channel.
    with session(host,[src],limit) as issue:
        outputs=[];prior=[]
        for t in items:
            a=matched(host,t,'Sealed','dual',shared=issue)
            prior.append(dict(name=t['session'],transcript=sha(dump(a['trace']).encode()),flips=a['flips']))
        if active:
            for j,i,w,x in inputs:
                mask=(1<<n)-1
                response=[issue(0,1,x&mask,mask,z) for z in (51,1,0)]
                assert all(s in ('10','11') for s in response)
                outputs.append(''.join(s[1] for s in response))
        assert issue(0,1,0,0,0)==issue(0,1,0,0,0)=='REFUSED'
    return dict(n=n,frame=f,budget=limit,prior=prior,q=q,issued=outputs,job=m)
def main(host):
    groups=defaultdict(list)
    for t in workloads():groups[tuple(t['frame'])].append(t)
    assert len(groups)==5
    inputs=list(tapped())
    with ThreadPoolExecutor(3) as pool:ans=list(pool.map(lambda g:one(host,g,inputs),groups.values()))
    # The source receipt and sign table enter the audit only after acquisition and execution.
    expect=list(csv.DictReader((HERE/'entropy/input/packet.csv').read_text().splitlines()))
    assert len(inputs)==4096 and len(expect)==4382
    for a in ans:
        if a['issued']:
            for (j,i,p,x),v,z in zip(inputs,a['issued'],expect[286:]):
                assert (j+286,i,p,x)==tuple(int(z[c]) for c in ('name','phase','leaves','X8'))
                assert v==str(int(z['four_slide']=='-1'))+str(int(z['original']=='-1'))+'0'
        print(a['n'],a['frame'],a['budget'],'demands',a['q'],'adaptive',len(a['issued']),'phase triples')
    assert sum(a['budget'] for a in ans)==50913
    archive('joined.jsonl',''.join(map(dump,ans)))
    print('Five captures, 1761 adaptive and 49152 ordered scalar calls, five terminal expiries.')
if __name__=='__main__':main(sys.argv[1])
