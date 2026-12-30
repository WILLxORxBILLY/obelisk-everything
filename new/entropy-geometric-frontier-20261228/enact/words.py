"""Native fixtures for the packet. Actual braid registers, including suffix
readback by pulling a desired slot to the front with inverse crossings."""
from pathlib import Path
from itertools import product
import runpy,sys
if not __debug__: raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
bypass=runpy.run_path(str(root/'bypass.py'))
incidence=runpy.run_path(str(root/'incidence.py'))
examples=['Bypass','Dispatch','Passage','Incidence']

def col(key,row):return 'read '+key+' = ['+','.join(map(str,row))+']\n'
def dispatch():
    # All 8 present/moved/required triples on a matching active name,
    # and the same on mismatches. Inert matched rows are contained.
    rows=list(product([0,1],repeat=4))
    text='# Exact one-step choice. One encodes a negative answer.\nmodel Dispatch { case 16 }\n'
    for key,r in zip(['same','before','moved','want'],zip(*rows)):text+=col(key,r)
    text+=col('one',[1]*16)
    return text+'''read call = other(before,want)
read pivot = other(before,moved)
read miss = change(call,other(one,pivot))
read after = other(before,change(call,pivot))
read success = change(same,other(one,other(after,want)))
read zero = other(one,one)
prove force(zero,0,other(miss,other(after,want)),0)
prove force(same,0,success,0)
prove force([same,pivot],3,success,1)
prove force([same,pivot],2,success,"free")
prove covers([same,call,pivot],success)
refute covers([same,call],success)
refute covers([same,pivot],success)
prove derive([same,miss],success)
refute derive([call,pivot],success)
prove perp([same,before,moved,want])
'''
rows=[(x,j) for x in (1,2) for j in range(3)]
def path(x,j):
    return {0:'1100',1:'10',2:'01'}[x*j%3]
def op(i):return 'cab'[i%3]
def passage():
    # Charge names c=0, a=1, b=2. All are NONZERO profiles.
    t='''# One charge plane of an opposite pair. Read rightmost slot as target.
model Passage {
 port [a,b]
 case [ap,aq,ar,bp,bq,br]
 compare = [[0,1],[1,0]]
}
c = other(a,b)
'''
    for i,(x,j) in enumerate(rows):
        cmd=','.join(path(x,j))
        t+=f'regp{i} = [{op(j)},{op(-j)},{op(x)}]\n'
        t+=f'regq{i} = braid(regp{i},[{cmd}])\n'
        # F19 inverse is fifth power on this alphabet.
        t+=f'regm{i} = braid(regq{i},[0,0,0,0,0])\n'
        t+=f'regn{i} = braid(regq{i},[1,1,1,1,1,0,0,0,0,0])\n'
    for k,which in enumerate([1,-1]):
        t+=col('probe'+str(k),[f'compare({op(x)},{op(which*j)})' for x,j in rows])
    for tag in 'qmn':
        for z,p in enumerate('ab'):
            t+=col(tag+str(z),[f'compare({p},reg{tag}{i})' for i in range(6)])
    t+=col('before',[x-1 for x,j in rows])
    t+=col('one',[1]*6)
    return t+'''read zero = other(one,one)
read both = change(probe0,probe1)
read pickFirst = other(one,probe0)
read pickSecond = other(one,probe1)
read pivot = other(before,n0)
prove force(zero,0,other(other(both,pickFirst),other(one,pickSecond)),0)
prove force(zero,0,pivot,1)
prove force(zero,0,other(n1,before),0)
prove force(zero,0,other(q0,m1),0)
prove force(zero,0,other(q1,m0),0)
prove force(both,1,before,"free")
prove force(pickFirst,1,before,"free")
prove force(pickSecond,1,before,"free")
refute covers([probe0,probe1],n0)
refute derive([q0,q1],before)
refute derive([q0,q1,probe0,probe1],before)
prove derive([n0,one],before)
'''
def build(name):
    return dict(Bypass=bypass['fixture'],Dispatch=dispatch,Passage=passage,Incidence=incidence['fixture'])[name]()
def verify(name,v):
    assert (root/(name+'.obl')).read_text()==build(name)
    if name=='Incidence':incidence['verify'](name,v)
    if name=='Bypass':bypass['verify'](name,v)
    if name=='Dispatch':
        for i,(s,b,m,w) in enumerate(product([0,1],repeat=4)):
            assert v['success'][i]==(s and w in (b,m))
    if name=='Passage':
        for i,(x,j) in enumerate(rows):
            z=(j+x)%3
            expected=[z,(-z)%3,3-x]
            for k,key in enumerate('qmn'):
                assert (v[key+'0'][i],v[key+'1'][i])==(expected[k]!=1,expected[k]!=2)
            a,b=(v['probe'+str(u)][i] for u in range(2))
            assert {(1,1):'1100',(0,1):'10',(1,0):'01'}[a,b]==path(x,j)
        print('All six paths and all three final slots agree.')
if __name__=='__main__':
    for key in examples:
        f=root/(key+'.obl')
        if sys.argv[1:]==['--write']:f.write_text(build(key))
        assert f.read_text()==build(key)
