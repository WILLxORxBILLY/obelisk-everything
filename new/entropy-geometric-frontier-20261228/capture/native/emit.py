"""Emit the projected two-site experiment. The physical lifter is separate."""
from itertools import product
from pathlib import Path
import sys
def seq(ops,x):
    for p in ops:x='turn('+p+','+x+')'
    return x
def emit():
    out=['# The five pairs are (selector, error witness), (marker, centre) and three (slide, address) pairs.',
    'model Capture {',' port [a,e,m,c,u,k,v,l,t,o]',' compare = ['+','.join('['+','.join(str(int(i^j==1))for i in range(10))+']'for j in range(10))+']','}',
    'z = other(c,c)','h = other(c,e)','b = other(a,m)','d = other(a,v)','g = other(b,u)',
    'at = other(a,t)','bt = other(b,t)','dt = other(d,t)','gt = other(g,t)',
    'gate = other(k,l)','j = other(l,c)','q = other(j,e)',
    '# Projected inactive input then each attained selector, actor alias and subset of the two armed pulses.']
    cases={k:[]for k in ('start','after','reverse','leftreader','rightreader','middle','ticket','use','back')}
    reads={k:[]for k in ('alias','keptfirst','keptlast','bothleft','bothright')}
    for i,r,w in [(-1,0,0)]+list(product([0,1],[0,1],range(4))):
        x=['c','h','z'][i]
        ops=[p+('t' if r else '') for n,p in enumerate(['b','g','a','d']) if i!=n//2 or w>>(n%2)&1]
        y=seq(ops,x)
        mid=seq(ops[:1 if i==0 else 3],x) if w&1 else x
        idx=str(len(cases['after']))
        dx='dif'+idx
        t='cred'+idx
        nxt='call'+idx
        out.extend([dx+' = other('+x+','+y+')',t+' = other('+dx+',other(e,turn('+dx+',e)))',nxt+' = turn('+t+',gate)'])
        for key,v in zip(cases,(x,y,seq(ops[::-1],y),seq(ops,'k'),seq(ops,'l'),mid,t,nxt,seq([t],nxt))):
            cases[key].append(v)
        for key,v in zip(reads,(r,w&1,w>>1,int(i==0 and w==3),int(i==1 and w==3))):
            reads[key].append(str(v))
    for key,v in cases.items():out.append('case '+key+' = ['+','.join(v)+']')
    for key,v in reads.items():out.append('read '+key+' = ['+','.join(v)+']')
    for probe in 'aemcukvlto':
        out.append('read undo'+probe+' = other(compare('+probe+',start),compare('+probe+',reverse))')
    out.extend("""read site = compare(a,start)
read active = compare(m,start)
read scratch = compare(e,after)
read left = compare(k,after)
read right = compare(l,after)
read third = compare(o,after)
read internal = compare(o,middle)
read one = other(keptfirst,keptlast)
read either = other(bothleft,bothright)
read firstquery = compare(j,after)
read adaptive = other(left,change(firstquery,other(left,compare(q,after))))
read xr = compare(c,leftreader)
read xl = compare(e,leftreader)
read yr = compare(c,rightreader)
read yl = compare(e,rightreader)
read carriedone = other(left,other(change(xr,active),change(xl,site)))
read carriedtwo = other(right,other(change(yr,active),change(yl,site)))
read firstok = other(left,change(left,scratch))
read lastok = other(right,change(right,scratch))
read zero = other(site,site)
read cleanone = compare(k,ticket)
read cleantwo = compare(l,ticket)
read cleanthird = compare(o,ticket)
read cleanpulse = compare(e,ticket)
read firstaction = compare(k,use)
read lastaction = compare(l,use)
read undoneone = compare(k,back)
read undonetwo = compare(l,back)
prove force(zero,0,other(cleanone,bothleft),0)
prove force(zero,0,other(cleantwo,bothright),0)
prove force(zero,0,cleanthird,0)
prove force(zero,0,cleanpulse,0)
prove force(zero,0,other(firstaction,bothleft),0)
prove force(zero,0,other(lastaction,bothright),0)
prove force(zero,0,undoneone,0)
prove force(zero,0,undonetwo,0)
refute covers([firstaction,lastaction],alias)
refute covers([firstaction,lastaction],site)
refute covers([either],firstaction)
refute covers([site],firstaction)
prove covers([firstaction,lastaction],either)
prove force(zero,0,other(scratch,one),0)
prove force(zero,0,other(internal,change(alias,keptfirst)),0)
prove force(zero,0,other(firstok,bothleft),0)
prove force(zero,0,other(lastok,bothright),0)
prove force(zero,0,other(adaptive,either),0)
prove force(zero,0,other(change(firstquery,adaptive),bothright),0)
prove force(zero,0,carriedone,0)
prove force(zero,0,carriedtwo,0)
prove force(zero,0,other(change(either,site),bothright),0)
prove force(zero,0,other(change(either,alias),change(either,internal)),0)
prove force(either,1,third,0)
prove covers([firstquery,adaptive],bothleft)
prove covers([firstquery,adaptive],bothright)
refute covers([firstquery],bothright)
refute covers([adaptive],bothright)
refute covers([left,right],either)
refute covers([site,left,right],either)
refute covers([active,site],either)
refute covers([active,carriedone,carriedtwo],site)
refute covers([active,site,left,right,third,scratch],alias)
refute covers([left,right,scratch],site)
prove covers([left,right,scratch],bothleft)
prove covers([left,right,scratch],bothright)""".splitlines())
    out.extend('prove force(zero,0,undo'+p+',0)'for p in 'aemcukvlto')
    return '\n'.join(out)+'\n'
if __name__=='__main__':
    t=Path(__file__).with_name('Capture.obl')
    if '--build'in sys.argv:t.write_text(emit())
    assert t.read_text()==emit()
