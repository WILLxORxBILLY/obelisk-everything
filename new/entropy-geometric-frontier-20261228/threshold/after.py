"""The 48-visit entropy minimizer and reuse of a live parity record."""
import runpy,sys
from pathlib import Path
from fractions import Fraction as F
from collections import Counter
if not __debug__:raise RuntimeError("Use assertions")
root=Path(__file__).resolve().parent
d=runpy.run_path(str(root/'words.py'))
star,header,readings,pack,pairs,R,T=map(d.get,['star','header','readings','pack','pairs','R','T'])
def economy():
    census=runpy.run_path(str(root/'census.py'))
    table=min(census['laws'](),key=lambda rows:(-census['score'](rows),rows))
    return Counter({(s,t):F(n,6) for s,r in enumerate(table) for t,n in enumerate(r) if n})
L=economy()
rows=sorted(L)
def minimum():
    src='# 48 occurrences. Counts in order\n# '+' '.join(str(int(6*L[x])) for x in rows)+'\n'
    src+=d['build']('Threshold').split('model Star')[1].split('eastp0 =')[0]
    src=src.replace(' {','model Star {',1)
    src=src.split('case basein0')[0]
    src+='actorqr = other(qprime,rprime)\n'
    probes=['p','qprime','rprime','vprime']
    src+=readings('base',probes,rows)
    for key,actor in [('east','actorqr'),('west','vprime')]:
        keys=[f'{key}p{i}' for i in range(4)]
        for u,v in zip(keys,probes):src+=f'{u} = turn({actor},{v})\n'
        src+=readings(key,keys,rows)
    src+='''read zero = other(base12,base12)
read offset = other(base12,base14)
read early = other(east13,base12)
read late = other(west13,base13)
read mixleft = other(east14,other(offset,base13))
read mixright = other(late,other(west12,offset))
read adaptive = other(early,change(base14,other(early,late)))
'''
    src+=f'''prove perp([{R},base34,base24,base23])
refute covers([{R}],{T})
refute derive([{R}],base24)
prove force(zero,0,other(early,base23),0)
prove force(zero,0,other(late,base34),0)
prove force(zero,0,other(mixleft,other(base24,base34)),0)
prove force(zero,0,other(mixright,mixleft),0)
refute perp([{R},east12,east13,east14])
refute perp([{R},west12,west13,west14])
prove perp([{R},east12,east13,east14,west12,west13,west14])
prove perp([{R},mixleft,adaptive])
prove covers([{R},mixleft,adaptive],{T})
'''
    for t in ('base34','base24','base23'):
        src+=f'prove derive([{R},mixleft,adaptive],{t})\n'
    return src
def bank():
    src=header().split('h12 =')[0]
    states=['s']*16
    for i,l in enumerate('bcde'):
        for x in range(16):
            if x>>i&1:states[x]=f'turn({l},{states[x]})'
    return src+'case x = '+star['encode'](states)+'''
read low = compare(p,x)
read mid = compare(q,x)
read high = compare(r,x)
read depthbit = compare(v,x)
read adaptive = other(high,change(depthbit,other(low,high)))
refute covers([depthbit,mid,adaptive],[low,high])
prove reuse(x,[depthbit,mid,adaptive],[turn(b),turn(c),turn(d)])
prove compile(x,[depthbit,mid,adaptive],[turn(b),turn(c),turn(d)],8)
refute reuse(x,[depthbit,mid,adaptive],[turn(e)])
refute compile(x,[depthbit,mid,adaptive],[turn(b),turn(c),turn(d),turn(e)],8)
prove compile(x,[depthbit,mid,adaptive],[turn(b),turn(c),turn(d),turn(e)],16)
prove reuse(x,[depthbit,mid,low,high],[turn(b),turn(c),turn(d),turn(e)])
'''.replace('depthbit','zbit')
examples={'Economy':minimum,'Reused': bank}
def verify(name,values):
    assert (root/(name+'.obl')).read_text()==examples[name]()
    if name=='Reused':
        for j,a in enumerate(['low','mid','high','zbit']):
            assert values[a]==[s>>j&1 for s in range(16)]
        assert values['adaptive']==[(s>>2&1 if s<8 else s&1) for s in range(16)]
        print('16 stored expressions. Every raw bit and selection checked')
    else:
        for key,k in [('base',0),('east',6),('west',8)]:
            def turn(f):return f^(k*star['reply'](pack(5,6),k,f))
            for i,j in pairs:
                if key!='base' and i:continue
                assert values[key+str(i+1)+str(j+1)]==[star['reply'](pack(s,t),turn(1<<i),turn(1<<j)) for s,t in rows]
        print('Direct readings checked',len(rows)*12)
if __name__=='__main__':
    for k,src in examples.items():
        path=root/(k+'.obl')
        if sys.argv[1:]==['--write']:path.write_text(src())
        assert path.read_text()==src()
