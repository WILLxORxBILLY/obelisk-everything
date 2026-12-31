"""Render tied native lines and actor operands from the same physical port names."""
from pathlib import Path
from itertools import product
import json, subprocess, os, sys
ROOT=Path(__file__).resolve().parent
# Observer 26, section 3, execution order, both rail polarities.
W='x58x3y5x3y5y3x85x'
labels={'a':1,'b':1,'q':2,'s':2,'p':4,'r':8}
def bit(a,b):
    return ((((a&5)<<1)|((a&10)>>1))&b).bit_count()%2
def run(word,x,y,z):
    ops={'x':x,'y':y,'3':'three','5':'five','8':'r'}
    for key in word:
        z=f'turn({ops[key]},{z})'
    return z
def render():
    rows=[]
    for u,v,z in product(range(2),repeat=3):
        # Supply real endpoints, recover j by intersection before constructing joins.
        left,right=[(('a','s'),('b','s')),(('a','s'),('q','s')),
                    (('q','s'),('b','s')),(('q','a'),('q','b'))][2*u+v]
        j,=set(left)&set(right)
        x,y=left[0],right[0]
        rail=('a','q')[z]
        actual=run(W,x,y,rail)
        rows.append(dict(west=''.join(left),east=''.join(right),operand='p'+j,
            outer='join'+j,sensorX=x,sensorY=y,rail=rail,actual=actual,
            undo=run(W[::-1],x,y,actual),shorter=run(W[:-1],x,y,rail)))
    def seq(a):
        return '['+','.join(map(str,a))+']'
    L=['model Live {',' port '+seq(labels),
       ' compare = '+seq(seq(bit(i,j) for j in labels.values()) for i in labels.values()),'}',
       'three = other(a,q)','five = other(a,p)']
    L.extend(f'line {x}{y} = line({x},{y})' for x,y in ['as','bs','qs','qa','qb','pq','ps','qr','sr'])
    L.extend(f'line join{j} = compose(p{j},{j}r)' for j in 'qs')
    for name in rows[0]:
        L.append(f'case {name} = '+seq(r[name] for r in rows))
    L.extend("""read u = compare(q,west)
read v = compare(q,east)
read diff = other(u,v)
read joint = change(u,v)
read goalbit = compare(q,operand)
read blank = compare(q,outer)
read xx = compare(a,sensorX)
read yy = compare(a,sensorY)
prove force(diff,1,goalbit,0)
prove force(diff,0,goalbit,"free")
refute covers(diff,goalbit)
refute covers(blank,goalbit)
refute covers(u,goalbit)
refute covers(v,goalbit)
prove covers([u,v],goalbit)
prove force(blank,0,other(joint,goalbit),0)
prove force(blank,0,other(xx,u),0)
prove force(blank,0,other(yy,v),0)
read flipped = other(compare(a,actual),compare(a,rail))
prove force(blank,0,other(flipped,goalbit),0)
refute force(blank,0,other(other(compare(a,shorter),compare(a,rail)),goalbit),0)""".splitlines())
    for port in 'aqpr':
        # The second rail probe must change too. Neither complementary probe should.
        L.append(f'prove force(blank,0,other(compare({port},undo),compare({port},rail)),0)')
        if port!='a':
            out=f'other(compare({port},actual),compare({port},rail))'
            if port=='q':
                out=f'other({out},goalbit)'
            L.append(f'prove force(blank,0,{out},0)')
    return '\n'.join(L)+'\n'

def check():
    f=ROOT/'Live.obl'
    assert f.read_text()==render()
    r=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']
    v=r['values']
    assert r['all_satisfied'] and v['joinq']==v['joins']
    assert v['xx']==v['u'] and v['yy']==v['v']
    assert v['flipped']==v['goalbit']==v['joint']==[0]*6+[1,1]
    print('u v XOR actual-junction executor-toggle')
    for i in range(0,8,2):
        print(*(v[key][i] for key in ['u','v','diff','goalbit','flipped']))
    print('All 8 controls and recipients, 17 native turns and inverse. Outer ends',v['joinq']['ends'])
if __name__=='__main__':
    if sys.argv[1:]==['--write']:
        (ROOT/'Live.obl').write_text(render())
    else:
        check()
