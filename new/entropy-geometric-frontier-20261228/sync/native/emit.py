"""Two local dictionaries. The long words are replayed on the full profiles in physical.py."""
from pathlib import Path
from itertools import product
import sys

def begin(name,tags):
    return ['model '+name+' {',' port ['+','.join(tags)+']',
        ' compare = [[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]]','}']

def addlines(out,kw):
    for name,values in kw.items():out.append('case '+name+' = ['+','.join(values)+']')
def lift():
    # x = A u + B v + C a + D b, u and v commute.
    out=['# Three turns give the addition and its dual in the same slot.']+begin('Lift','uvab')
    out+=['z = other(u,u)','w = other(u,v)']
    points=[]
    for i,p in enumerate(product([0,1],repeat=4)):
        x='z'
        for y,on in zip('uvab',p):
            if on:x='other('+x+','+y+')'
        out.append('s'+str(i)+' = '+x)
        points.append('s'+str(i))
    post=['turn(w,turn(v,turn(u,'+x+')))' for x in points]
    undo=['turn(u,turn(v,turn(w,'+x+')))' for x in post]
    addlines(out,dict(entry=points,post=post,undo=undo))
    for letter,dual in zip('uvab','abuv'):
        for col in ['entry','post','undo']:
            out.append('read '+col+letter+' = compare('+dual+','+col+')')
    out+=['read zero = other(entryu,entryu)']
    for y in 'uvab':
        out.append('prove force(zero,0,other(entry'+y+',undo'+y+'),0)')
    out+='''prove force(zero,0,other(postu,other(entryu,entryb)),0)
prove force(zero,0,other(postv,other(entryv,entrya)),0)
prove force(zero,0,other(posta,entrya),0)
prove force(zero,0,other(postb,entryb),0)
refute covers([entryu],postu)
refute covers([entryv],postv)
refute covers([postu,postv],entryu)
prove covers([postu,postb],entryu)
prove covers([postv,posta],entryv)'''.splitlines()
    return '\n'.join(out)+'\n'

def lap():
    out=['# f and f+d give the same answer on the preparation. The difference acts on another port.']+begin('Lap','fdab')
    out+=['z = other(a,a)','ad = other(a,d)','g = other(f,d)']
    points=[];actors=[];laps=[]
    for h,c,k in product([0,1],repeat=3):
        points.append(['z','d','a','ad'][2*h+c]);actors.append(['f','g'][k]);laps.append(str(k))
    post=['turn('+p+','+x+')'for p,x in zip(actors,points)]
    control=['turn('+p+',a)'for p in actors]
    undo=['turn('+p+','+x+')'for p,x in zip(actors,post)]
    carried=['turn('+p+',b)'for p in actors]
    addlines(out,dict(entry=points,post=post,undo=undo,calib=control,drift=carried))
    out+=['read odd = ['+','.join(laps)+']']
    out+='''read signal = compare(f,entry)
read afterlap = compare(g,entry)
read silent = compare(d,entry)
read old = compare(b,entry)
read fixed = compare(b,post)
read paid = other(old,fixed)
read isolated = compare(b,calib)
read carriedf = compare(a,drift)
read carriedd = compare(b,drift)
read carried = other(fixed,change(carriedf,compare(f,post)))
read zero = other(signal,signal)
prove force(zero,0,other(signal,afterlap),0)
prove force(zero,0,silent,0)
prove force(zero,0,other(paid,change(odd,signal)),0)
prove force(zero,0,other(isolated,odd),0)
prove force(zero,0,other(carriedd,odd),0)
prove force(zero,0,other(carried,old),0)
refute covers([signal,old,afterlap,silent,carried],odd)
refute covers([signal,old,afterlap,silent,carried],fixed)
refute covers([signal,old,afterlap,silent,carried,paid],odd)
prove covers([isolated],odd)
prove covers([isolated,signal],paid)
prove covers([paid,old],fixed)'''.splitlines()
    for p in 'fdab':
        out+=['read restored'+p+' = other(compare('+p+',entry),compare('+p+',undo))',
              'prove force(zero,0,restored'+p+',0)']
    return '\n'.join(out)+'\n'
if __name__=='__main__':
    for name,fun in [('Lap',lap),('Lift',lift)]:
        path=Path(__file__).with_name(name+'.obl')
        if '--build' in sys.argv:path.write_text(fun())
        assert path.read_text()==fun()
