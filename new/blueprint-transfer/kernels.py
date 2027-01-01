"""Enumerate distinct legitimate transfer frames and their denied branches."""
from compile24 import *
from trials import *
from itertools import product
from pins.eight import cross
def universe():
    seen={}
    for line in (P/'evidence/base.jsonl').read_text().splitlines():
        r=json.loads(line)
        if r['tx'] or r['w']:continue
        t=r['bank']
        for k,row in enumerate(r['forward']+[r['inverse'][0]]):
            rs=[v[:] for v in r['installed']]
            rs[7]=row[5:7]
            key=t,row[5],row[7]
            assert seen.setdefault(key,rs)==rs
    assert len(seen)==462
    for t,n,u in product('EU',N,[0,1]):
        rs=[v[:] for v in seen[t,n[1],n[2]]]
        for i in [7,9]:rs[i][1]^=u
        for a in [None,0,1,2,3,4]:yield t,n,u,a,rs
def test(job,exe,write):
    t,(i,g,c,q,lo,j,sz,parent,l,_,_),u,a,rs=job
    pop=a is None
    allowed=bool(i) if pop else str(a) in S[q]['next']
    src=stepcache[t,pop].replace('@INPUT@',pin(t,rs,c,a)).encode()
    name=f"{t}{i:03}_{u}_{'Back' if pop else chr(65+a)}"
    r,receipt=trial(exe,src,name,() if allowed else (0,))
    v=r['values'];row=v['packet']
    assert v['stepq']==q and v['stepj']==j and v['stepauthorized']==int(allowed)
    assert row[5:8]==[g,rs[7][1],c] and row[11:]==rs[9]
    if allowed:
        if pop:
            d=N[parent];a=l
        else:
            d=children[i,a]
        k=SLOT[t][a];actor,s=rs[k]
        h=B(actor,g)
        sig=rs[7][1]^(h & (s^cross(g,actor)^(cross(actor,actor) if pop else 0)))
        assert row[:5]==[a,k,actor,s,h]
        assert row[8:11]==[d[1],sig,d[2]] and v['stepdest']==d[3]
        if t=='E' and u==0 and i==PREF['01234'] and pop:
            record('native/PopE.obl',src,write)
    else:
        assert row[8:11]==row[5:8] and v['stepdest']==q and v['steppaid']==0
        if t=='E' and u==0 and i==PREF['01234'] and a==4:
            record('native/RejectRepeat.obl',src,write)
    receipt.update(q=q,packet=row)
    return receipt
stepcache={(t,b):step(t,b) for t,b in product('EU',[True,False])}
children={(r[7],r[8]):r for r in N[1:]}
def main():
    p=argparse.ArgumentParser()
    p.add_argument('exe')
    p.add_argument('--write',action='store_true')
    opt=p.parse_args()
    data=[]
    with ThreadPoolExecutor(4) as pool:
        for n,x in enumerate(pool.map(lambda job:test(job,opt.exe,opt.write),universe()),1):
            data.append(x)
    assert len(data)==5544
    record('evidence/frames.jsonl',b''.join(dump(v)+b'\n' for v in data),opt.write)
    for pop in [False,True]:
        rows=[r for r in data if r['label'].endswith('Back')==pop]
        good=[r for r in rows if not r['failed']]
        assert len(good)==920
        print('Pop' if pop else 'Push',len(rows),'frames,',len(good),'admitted,',len(rows)-len(good),'denied and stationary,',sum(not r['packet'][4] for r in good),'committed misses')
    print(len(data),'individual judgment inversions. All 231 nodes in both orientations and both banks.')
if __name__=='__main__':main()
