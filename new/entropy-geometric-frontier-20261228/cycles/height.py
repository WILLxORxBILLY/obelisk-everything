"""Native audit of computed height classes on the 512 occurrences."""
import json
from pathlib import Path
from functools import reduce
from collections import defaultdict
Y=json.load(open('data.json'));A=Y['panels'];X=Y['X']
fmt=lambda v:'['+','.join(map(str,v))+']'
xor=lambda v:reduce(lambda a,b:f'other({a},{b})',v)
src=['model Heights { case 512 }']
def col(k,v):src.append(f'read {k} = {v}');return k
def bits(name,L):
    return [col(name+str(i),fmt(x>>i&1 for x in L)) for i in range(max(L).bit_length())]
def judge(t,e):src.append(('prove 'if t else 'refute ')+e)
def force(B,i,x,r):judge(1,f'force({fmt(B)},{i},{x},{r})')
xs=bits('x',X)
def mask(a):return xor(x for i,x in enumerate(xs) if a>>i&1)
col('sign',mask(51));col('zero','other(x0,x0)')
col('step',fmt(int(x<0)for x in Y['S']))
force(['zero'],0,'other(sign,step)',0)
bs=col('sheet',fmt(int(x<0)for x in Y['B']))
col('after',fmt(int(x<0)for x in Y['B'][1:]+Y['B'][:1]))
force(['zero'],0,'other(other(sheet,sign),after)',0)
q=[col('q',mask(3)),xs[5]];r=[col('s',mask(9)),col('t',mask(36))]
def bank(k,bs,vals,allrows=False):
    groups=defaultdict(set)
    for i,v in enumerate(vals):groups[v].add((1-Y['S'][i])//2)
    determined=all(len(v)==1 for v in groups.values())
    judge(determined,'covers('+fmt(bs)+',sign)')
    judge(len(groups)==512,'perp('+fmt(bs)+')')
    if not determined or len(bs)<7:judge(determined,'derive('+fmt(bs)+',sign)')
    for i,v in enumerate(groups.values()):
        if allrows or i<2 or len(v)>1:force(bs,i,'sign','"free"'if len(v)>1 else next(iter(v)))
    force(bs,len(groups),'sign','"infeasible"')
    print(k,len(groups),sum(len(v)==2 for v in groups.values()),determined)
for k,w in [('six',q),('rim',r),('join',q+r),('undo',[xs[0],xs[1],xs[5]])]:
    bank(k,w,A[k]['F'],True)
for j,k in enumerate(['scalar','six','rim','both','four','centre','centreSix']):
    a=A[k];d={}
    L=[d.setdefault(tuple(x),len(d)) for x in a['H']]
    h=bits('h'+str(j)+'b',L)
    bank(k+' H',h,L)
    if k in ('six','rim'):
        V=q if k=='six' else r
        bank(k+' HF',h+V,list(zip(L,a['F'])),True)
        bank(k+' HFB',h+V+[bs],list(zip(L,a['F'],Y['B'])))
    if k=='centreSix':bank(k+' HB',h+[bs],list(zip(L,Y['B'])))
for i,m in enumerate(Y['protocols']['four'][0]):
    x=col('test'+str(i),mask(m))
    z=col('inc'+str(i),fmt(int(v[i]<0)for v in A['four']['delta']))
    force(['zero'],0,'other('+x+','+z+')',0)
Path("Heights.obl").write_text('\n'.join(src)+'\n')
print('judgments',sum(x.startswith(('prove','refute'))for x in src))
