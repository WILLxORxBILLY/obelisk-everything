"""No command changes. Read out the prior dispatch and actual F19 paths."""
from pathlib import Path
from itertools import product
import sys
if not __debug__:raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
examples=['Feedback','Witness']
def col(k,r):return 'read '+k+' = ['+','.join(map(str,r))+']\n'
def feedback():
    rows=list(product(range(2),repeat=5))
    s='# Two live ticks. First address only. Diagonal Return on the second reply.\nmodel Feedback { case 32 }\n'
    for k,v in zip(['past','same','before','moved','want'],zip(*rows)):s+=col(k,v)
    s+=col('one',[1]*32)
    f=(root.parent/'enact/Dispatch.obl').read_text()
    s+=f[f.index('read call'):f.index('prove force')]
    g=(root.parent/'fork/ReturnRead.obl').read_text()
    for k,v in zip('abcduv',['after','want','after','want','one','one']):
        s+='read '+k+' = other('+v+',zero)\n'
    s+=g[g.index('read ab ='):g.index('read zero =')]
    return s+'''read served = change(same,answer)
read blocked = other(same,served)
read stop = other(served,change(past,blocked))
read overlap = change(past,stop)
read returned = other(other(zero,stop),stop)
read again = other(returned,stop)
prove force(zero,0,other(served,success),0)
prove force(zero,0,other(overlap,change(past,same)),0)
prove force(zero,0,returned,0)
prove force(past,0,other(stop,success),0)
prove force(past,1,other(stop,same),0)
prove force(blocked,1,stop,"free")
prove covers([past,same,success],again)
refute covers([same,success],again)
refute covers([past,success],again)
refute covers([past,same],again)
prove derive([past,blocked,served],stop)
refute derive([returned],again)
refute derive([stop],overlap)
prove derive([past,stop],overlap)
'''
def witness():
    f=(root.parent/'enact/Passage.obl').read_text()
    return f[:f.index('prove force')].replace('model Passage','model Witness')+'''read phase0 = [compare(a,c),compare(a,a),compare(a,b),compare(a,c),compare(a,a),compare(a,b)]
read phase1 = [compare(b,c),compare(b,a),compare(b,b),compare(b,c),compare(b,a),compare(b,b)]
prove force(zero,0,pivot,1)
refute covers([phase0,phase1],before)
refute covers([q0,q1],before)
refute covers([probe0,probe1],before)
prove covers([phase0,phase1,q0,q1],before)
prove derive([phase0,phase1,q0,q1,one],before)
prove perp([phase0,phase1,q0,q1])
refute perp([probe0,probe1])
prove force(pickSecond,1,before,"free")
'''
def build(name):return (feedback if name=='Feedback' else witness)()
def verify(name,v):
    assert (root/(name+'.obl')).read_text()==build(name)
    if name=='Feedback':
        for i,(past,same,x,y,z) in enumerate(product(range(2),repeat=5)):
            assert v['served'][i]==(same and z in (x,y))
            assert v['stop'][i]==(same and (past or z in (x,y)))
            assert v['overlap'][i]==(past and same)
        print('All 32 diagonal return inputs and flags agree.')
    else:
        for i,(s,j) in enumerate(product((1,2),range(3))):
            for u,k in enumerate(('phase','q')):
                t=(j+u*s)%3
                assert (v[k+'0'][i],v[k+'1'][i])==(t!=1,t!=2)
        print('Both private phases checked on all six actual paths.')
if __name__=='__main__':
    for k in examples:
        f=root/(k+'.obl')
        if sys.argv[1:]==['--write']:f.write_text(build(k))
        assert f.read_text()==build(k)
