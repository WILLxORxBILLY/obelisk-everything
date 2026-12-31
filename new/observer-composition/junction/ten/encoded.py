"""The same total transvection on twelve bit-encoded slots and one clean slot."""
from native import head
from route import turn
from pathlib import Path
from collections import Counter
import json
template='x5x538x358y5x853y835y5y'
def circuit():
    dot=[(12,i,6+(i^1)) for i in range(6)]
    action=[(6+i,12,i) for i in range(6)]
    prog=dot+action+dot[::-1]
    return [(t, x if k=='x' else y if k=='y' else -int(k)) for t,x,y in prog for k in template]
def test(word):
    src=list(range(4096))
    inputs=[sum(((s>>i)&1)<<s for s in src) for i in range(13)]
    m=(1<<4096)-1
    z=[[m^x,x,0,0] for x in inputs]
    peak=0
    for w in (word,word[::-1]):
        for t,x in w:
            assert t>=6 and t!=x
            a=z[x] if x>=0 else [m if (-x>>i)&1 else 0 for i in range(4)]
            b=z[t]
            gate=0
            for i in range(4):gate^=a[i]&b[i^1]
            z[t]=[b[i]^(gate&a[i]) for i in range(4)]
            # Exact simultaneous active recipient range over all source rows.
            groups=[m]
            for v in z[t]:
                groups=[p for u in groups for p in (u&v,u&(v^m)) if p]
            peak=max(peak,len(groups))
        assert all(b[0]==m^b[1] and b[2:]==[0,0] for b in z)
        got=[sum(((b[1]>>s)&1)<<i for i,b in enumerate(z)) for s in src]
        assert got==([s%64+(turn(s%64,s//64)<<6) for s in src] if w is word else src)
    assert peak==4
def native(word):
    # The two sets of input alternatives are fixture equipment.
    p={'k'+str(i):i for i in (3,5,8)}
    p.update({'w'+str(i)+'v'+str(v):1+v for i in range(13) for v in [0,1]})
    p.update({'qinspect':1})
    h=head('Encoded',p)
    G=[];B=[];R=[];S=[]
    for q,(a,y) in enumerate([(4,8),(4,4)]):
        z=[f'w{i}v{((a+(y<<6))>>i)&1}' for i in range(13)]
        S.extend(z)
        for phase,w in enumerate((word,word[::-1])):
            for j,(t,x) in enumerate(w):
                name=f'r{q}p{phase}w{j}'
                u=z[x] if x>=0 else 'k'+str(-x)
                h.append(f'{name} = turn({u},{z[t]})')
                z[t]=name
            if phase==0:
                G.extend(z)
                B.extend(f'w{i}v{((a+(turn(a,y)<<6))>>i)&1}' for i in range(13))
            else:R.extend(z)
    for name,L in [('got',G),('want',B),('back',R),('start',S)]:
        h.append('case '+name+' = ['+','.join(L)+']')
    h.append('read blank = other(compare(qinspect,got),compare(qinspect,got))')
    for u,v in [('got','want'),('back','start')]:
        for k in ['qinspect','k3','k5','k8']:
            h.append(f'prove force(blank,0,other(compare({k},{u}),compare({k},{v})),0)')
    h.append('refute force(blank,0,other(compare(qinspect,got),compare(qinspect,start)),0)')
    Path('Encoded.obl').write_text('\n'.join(h)+'\n')
if __name__=='__main__':
    word=circuit()
    assert len(word)==414
    test(word)
    native(word)
    counts=Counter(x for _,x in word)
    print('Encoded T. 414 turns. Operands',dict(counts),'all 4096 input pairs both ways. Maximum active alphabet 4.')
    Path('encoded.json').write_text(json.dumps(dict(turns=len(word),operands=counts,
        schema='pairs target,source. Negative sources are fixed names by absolute value. Actor rails 0-5, target rails 6-11, clean zero 12.',
        word=word),separators=(',',':'))+'\n')
