"""Build the fixtures and check native columns against the underlying cases."""
import sys,runpy
from pathlib import Path
from itertools import product
root=Path(__file__).resolve().parent
if not __debug__: raise RuntimeError("Enable assertions")
examples=['Choice','Endpoint','Trial']
def choice():
    text=(root.parent/'fork'/'Glide.obl').read_text().split('# a is inert')[0]
    text+='# Only the first three leaves are used. Inert case, then hidden words 0..7.\n'
    bank=['a']
    for w in range(8):
        x='s'
        for j,actor in enumerate('bcd'):
            if w>>j&1:x=f'turn({actor},{x})'
        bank.append(x)
    text+='case x = ['+','.join(bank)+']\n'
    return text+'''read live = compare(a,x)
read g = compare(p,x)
read h = compare(q,x)
read i = compare(r,x)
read low = other(other(g,h),i)
read high = other(g,change(other(g,h),other(g,i)))
read ng = other(g,live)
read nh = other(h,live)
read ni = other(i,live)
read two = other(other(ng,nh),i)
read three = other(other(ng,nh),ni)
read nextHigh = other(ng,change(other(ng,nh),other(ng,ni)))
read zero = other(g,g)
prove force(live,0,low,0)
prove force(live,1,low,"free")
prove force(zero,0,other(two,low),0)
prove force(zero,0,other(other(three,low),live),0)
prove force(zero,0,other(other(nextHigh,high),live),0)
refute covers([low],three)
prove derive([live,low],three)
refute derive([live,low],high)
prove derive([g,h,i],high)
refute reuse(x,[low],[turn(b)])
prove reuse(x,[live,low],[turn(b),turn(c),turn(d)])
refute reuse(x,[live,low,high],[turn(b)])
prove compile(x,[live,low],[turn(b),turn(c),turn(d)],3)
refute compile(x,[live,low,high],[turn(b),turn(c),turn(d)],8)
prove compile(x,[live,low,high],[turn(b),turn(c),turn(d)],9)
prove perp([live,g,h,i])
'''

def table(name,fields,rows):
    t=f'model {name} {{ case {len(rows)} }}\n'
    for k,col in zip(fields,zip(*rows),strict=True):
        t+=f'read {k} = ['+','.join(map(str,col))+']\n'
    return t

def bits(x,n=4):return tuple((x>>i)&1 for i in range(n))
# Subtract the number of odd visible triples from each minus count.
pairs=list(product(range(4),range(8)))
fields='g h i w0 w1 w2 w3 y0 y1 y2 y3 one'.split()
def endpoint():
    t='# Every attained combination of visible excess pairs and hidden signs.\n'
    t+=table('Endpoint',fields,[bits(c,3)+bits(2*j+c.bit_count())+
             bits(2*j+3-c.bit_count())+(1,) for j,c in pairs])
    return t+'''read low = other(other(g,h),i)
read high = other(g,change(other(g,h),other(g,i)))
read zero = other(g,g)
prove force(zero,0,other(low,w0),0)
prove force(zero,0,other(other(low,y0),one),0)
prove force([w0,w1,w2,w3],2,high,"free")
refute covers([w0,w1,w2,w3],[y0,y1,y2,y3])
refute derive([w0,w1,w2,w3],y2)
prove covers([w0,w1,w2,w3,high],[y0,y1,y2,y3])
prove covers([y0,y1,y2,y3,high],[w0,w1,w2,w3])
prove derive([w0,w1,w2,w3,high],y1)
prove derive([w0,w1,w2,w3,high],y2)
prove derive([w0,w1,w2,w3,high],y3)
refute covers([w0,w1,w2,w3,g],high)
prove covers([w0,w1,w2,w3,g,h],high)
'''

trials=list(product((0,1),repeat=5))
def trial():
    t='# Sign before, after, fresh. Equal records on (root,fresh) and (fresh,third).\n'
    t+=table('Trial','before after fresh here there one'.split(),[r+(1,) for r in trials])
    return t+'''read zero = other(one,one)
read pivot = other(before,after)
read tied = change(there,other(one,pivot))
read plusA = change(tied,other(one,before))
read minusA = change(tied,before)
read plusB = change(here,other(one,fresh))
read minusB = change(here,fresh)
read odd = other(tied,here)
read twice = change(change(tied,here),other(before,fresh))
read nonzero = other(odd,twice)
prove force(pivot,1,tied,0)
prove force([here,there],0,nonzero,0)
prove force([here,there],3,nonzero,"free")
refute covers([before,after,here,there],twice)
refute covers([before,fresh,here,there],nonzero)
refute covers([before,after,fresh,here],nonzero)
refute covers([before,after,fresh,there],nonzero)
prove covers([plusA,minusA,plusB,minusB],[odd,twice])
prove derive([pivot,here,there,other(before,fresh)],nonzero)
prove force(twice,1,pivot,0)
'''

def build(name):
    return dict(zip(examples,(choice,endpoint,trial)))[name]()

def verify(name,v):
    assert (root/(name+'.obl')).read_text()==build(name)
    if name=='Choice':
        assert v['live']==[0]+[1]*8
        for col,mask in [('low',0),('two',3),('three',7)]:
            assert v[col]==[0]+[(x^mask).bit_count()%2 for x in range(8)]
        for col,mask in [('high',0),('nextHigh',7)]:
            assert v[col]==[0]+[(x^mask).bit_count()//2 for x in range(8)]
    if name=='Endpoint':
        view=runpy.run_path(str(root/'cap.py'))['view']
        seen=set()
        for x in range(4096):
            n=sum(view(x))
            j=((x&511).bit_count()-n)//2
            c=x>>9
            k=pairs.index((j,c))
            seen.add(k)
            assert v['high'][k]==c.bit_count()//2
            for col,mask in [('w',0),('y',3584)]:
                assert sum(v[col+str(i)][k]<<i for i in range(4))==(x^mask).bit_count()-n
        assert len(seen)==32
        print('Endpoint check on 4096 packet words')
    if name=='Trial':
        for k,(x,y,f,a,b) in enumerate(trials):
            z=b*((-1)**x+(-1)**y)//2-a*(-1)**f
            assert v['plusA'][k]-v['minusA'][k]-v['plusB'][k]+v['minusB'][k]==z
            assert v['odd'][k]+2*v['twice'][k]==abs(z)
            assert v['nonzero'][k]==int(z!=0)
        print('Five-draw factors checked on all 32 inputs')

if __name__=='__main__':
    for name in examples:
        file=root/(name+'.obl')
        if sys.argv[1:]==['--write']:file.write_text(build(name))
        assert file.read_text()==build(name)
