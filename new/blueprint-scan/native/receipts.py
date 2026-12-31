"""Audit the two native sessions and expose only decoded native readings for the atlas."""
from pathlib import Path
import hashlib,json,sys
def lines(f):return list(map(json.loads,f.read_text().splitlines()))
def record(p,geo):
    return dict(rows=[p['row']>>(7*i)&127 for i in range(6)],
                shift=p['shift'],j=p['j'],count=geo['total'],**{k:geo[k] for k in 'rmld'})
def main(src,work):
    forward=lines(work/'push.jsonl')
    back=lines(work/'pop.jsonl')
    assert [row['t'] for row in forward]==list(range(1,11))==[row['t'] for row in back[::-1]]
    gates={}
    for op,rows in [('push',forward),('pop',back)]:
        blob=(src/(op.title()+'.obl')).read_bytes()
        body=blob[blob.index(b'read w'):]
        gates[op]={'and':body.count(b'change('),'xor':body.count(b'other('),'bytes':len(blob)}
        for row in rows:
            assert row['op']==op and row['body']==hashlib.sha256(body).hexdigest()
            assert row['outputs'][-3:]==[None]*3
            assert all(('actor' in u)==(op=='push') and u['time']==row['t'] for u in row['inputs'][:-3])
    result=[]
    for i,(name,word) in enumerate(json.loads((src/'stimuli.json').read_text())):
        lane=dict(name=name,word=word,push=[],pop=[])
        start={'row':0,'shift':0,'j':0}
        prior=record(start,dict(total=1,r=0,m=0,l=0,d=0))
        for f,b in zip(forward,reversed(back),strict=True):
            t=f['t']
            u=f['outputs'][i]
            v=b['outputs'][i]
            assert f['inputs'][i]==dict(start,time=t,actor=word[t-1])
            assert v['pins']==start and v['actor']==word[t-1]
            start=u['pins']
            assert b['inputs'][i]==dict(start,time=t)
            assert {k:z for k,z in u.items() if k!='pins'}=={k:z for k,z in v.items() if k not in ('pins','actor')}
            target=record(start,u)
            assert u['width']==prior['count']
            j,span=target['j'],target['count']
            for digit,value in zip(v['bits'],v['left'],strict=True):
                assert 0<=value<=span and 0<=j<span and int(digit)==int(j>=value)
                if digit=='1':j-=value;span-=value
                else:span=value
            assert j==prior['j']<span==u['width']
            for op,raw in [('push',u),('pop',v)]:
                lane[op].append(dict(t=t,actor=v['actor'],prior=prior,target=target,**{k:raw[k] for k in ('bits','left','width')}))
            prior=target
        lane['pop'].reverse()
        result.append(lane)
    assert [z['push'][-1]['target']['j'] for z in result[:3]]==[16862860541951,8431430270976,0]
    print(json.dumps(dict(gates=gates,lanes=result),separators=(',',':')))
if __name__=='__main__':
    assert __debug__
    main(*map(Path,sys.argv[1:]))
