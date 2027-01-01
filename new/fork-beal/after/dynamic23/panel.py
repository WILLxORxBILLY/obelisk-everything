"""Full-domain sign products, panel output costs and charged decoders."""
import sys,pathlib,subprocess,hashlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from stream import *
def price(t,w):
    assert t>=1 and w>=1
    return 0 if w>=2*t else t-(w-1)//2
def direct(t,w):
    # Cost of the cheapest split into one computed parity and surviving pairs.
    return next(k for k in range(t+1)if int(k!=0)+2*(t-k)<=w)
def test(t):
    pairs=list(product(range(1<<t),repeat=2))
    lines=['model Joint { case %d }'%len(pairs)]
    def read(k,v):
        lines.append('read '+k+' = '+(v if type(v)==str else array(v)))
        return k
    # x from the first A comparison in legally supplied blocks.
    x=[read('s'+str(i),[lane(W[u>>i&1])[0][1]for u,_ in pairs])for i in range(t)]
    witnesses=[next(w for w in words if data['terms'][w]==b) for b in (0,1)]
    # q1+q3, with the third sign held positive to realize each y freely.
    y=[read('q'+str(i),[data['terms'][witnesses[v>>i&1]]for _,v in pairs])for i in range(t)]
    gs=[read('g'+str(i),'change('+a+','+b+')')for i,(a,b) in enumerate(zip(x,y))]
    read('zero','other(s0,s0)')
    read('value',plus(gs))
    read('truth',[dot(u,v)for u,v in pairs])
    read('error','other(truth,value)')
    lines+=['prove force(zero,0,error,0)','prove force(zero,0,value,"free")','prove force(zero,1,value,"infeasible")']
    for w in range(1,2*t+1):
        k=price(t,w)
        signals=([read('head'+str(w),plus(gs[:k]))] if k else [])+x[k:]+y[k:]
        assert len(signals)<=w
        lines+=['prove covers('+array(signals)+',value)']
        if len(signals)>1:lines+=['refute covers('+array(signals[:-1])+',value)']
        for u,v in pairs:
            r=dot(u&((1<<k)-1),v)
            assert r^dot(u>>k,v>>k)==dot(u,v)
    lines+=['refute build('+array(x+y)+',[value],1)']
    v,R=run(pathlib.Path(sys.argv[1]).resolve(),'Joint', '\n'.join(lines)+'\n')
    assert v['truth']==v['value']and R['cost']['checker']==t
    return R
if __name__=='__main__':
    key='f7c6fc1923667eb9f6220ed490b0656221150e32:4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean'
    body=subprocess.check_output(['git','-C',sys.argv[2],'show',key])
    assert hashlib.sha256(body).hexdigest()=='37c17fafe0d8f14e6963315f356f0cca99962454ea16f1a088b248f4524aae6c'
    assert all(price(t,w)==direct(t,w) for t in range(1,65) for w in range(1,2*t+3))
    G=[(w,price(3,w),3-price(3,w)) for w in range(1,7)]
    print('width / encoder / decoder',G)
    save('panel.json',dict(archive=key,tariff=G,native=test(3)))
