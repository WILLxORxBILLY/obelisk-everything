"""Readout in a spare expression slot and a reversible word on a joined carrier."""
from pathlib import Path
from itertools import product
import sys
if not __debug__: raise RuntimeError('enable assertions')

def build():
    out=['# f,a system. d,e writable flag. r,h untouched shadow of f,a.',
         'model Shadow {',' port [f,a,d,e,r,h]',
         ' compare = [[0,1,0,0,0,0],[1,0,0,0,0,0],[0,0,0,1,0,0],[0,0,1,0,0,0],'+
         '[0,0,0,0,0,1],[0,0,0,0,1,0]]','}','z = other(f,f)','g = other(f,d)']
    points=[]
    for i,(u,w,y,b) in enumerate(product(range(2),repeat=4)):
        x='z'
        for name,on in zip('faderh',[u,w,y,b,u,w]):
            if on:x='other('+x+','+name+')'
        x0='s'+str(i)
        out.append(x0+' = '+x)
        points.append(x0)
    def case(key,template):
        out.append('case '+key+' = ['+','.join(template.replace('$',x) for x in points)+']')
    case('init','$')
    case('value','other($,turn(f,$))')
    case('answer','turn(other($,turn(f,$)),a)')
    case('mid','turn(f,$)')
    case('after','turn(g,turn(f,$))')
    case('again','turn(f,turn(g,turn(g,turn(f,$))))')
    for col in ('init','after','again'):
        for tag,dual in zip('faderh','afedhr'):
            out.append('read '+col+tag+' = compare('+dual+','+col+')')
    out+=['read zero = other(initf,initf)','read flag = compare(a,value)',
          'read effect = compare(a,answer)','read path = other(compare(a,mid),initf)',
          'read fixed = other(afterd,initd)','read shift = other(afterf,initf)',
          'read mismatch = other(afterf,afterr)','read blind = other(fixed,inita)']
    for x,y in [('flag','inita'),('effect','inita'),('path','inita'),('initf','initr'),('inita','inith'),
                ('shift','inite'),('mismatch','inite'),('blind','inite')]+[
                ('after'+k,'init'+k)for k in 'aerh']+[('again'+k,'init'+k)for k in 'faderh']:
        out.append('prove force(zero,0,other('+x+','+y+'),0)')
    for dual in 'fderh':
        out.append('prove force(zero,0,compare('+dual+',value),0)')
    out+='''prove force(inite,0,shift,0)
prove force(inite,0,blind,0)
prove force(inite,1,shift,1)
prove covers([fixed,inite],inita)
prove covers([afterf,afterr],inite)
prove covers([flag],effect)
refute covers([fixed],inita)
refute covers([afterd,inite],inita)
refute covers([initf,initd,inite],effect)
refute covers([inita,initf,initd],afterf)
refute covers([inita,initf,initd],afterd)
refute covers([aftera,afterf],mismatch)'''.splitlines()
    return '\n'.join(out)+'\n'
if __name__=='__main__':
    dst=Path(__file__).with_name('Shadow.obl')
    if '--build' in sys.argv:dst.write_text(build())
    assert dst.read_text()==build()
