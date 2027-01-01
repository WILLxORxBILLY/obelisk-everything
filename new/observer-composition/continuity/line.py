"""Literal code at the endpoint cut. Port wiring is a model, not authentication."""
from screen import *
import sys, os, hashlib
sys.path.insert(0,'../witness/peer')
from native import run
def csv0(x):return '['+','.join(map(str,x))+']'
def issue(g,bank,x,mode):
 B,T,t,v,s,m=g.B,g.T,g.t,g.v,g.side,g.m
 ports=dict(ready=t,root=v,alternate=v,loadx=x,third=3,thirdafter=35,decoy=32^(1<<(g.n-2))^m)
 ports.update({'d'+str(i):z for i,z in enumerate(bank)})
 model='model Contact {\n port '+csv0(ports)+'\n compare = '+csv0(csv0(B(c,d)for d in ports.values())for c in ports.values())+'\n}\n'
 body=[];val=dict(ports);tip=[];reads={}
 def emit(label,expr,z):
    val[label]=z;body.append(label+' = '+expr)
    return label
 def scalar(a,b):return emit('k'+str(len(body)),'compare(['+a+'],['+b+'])',B(val[a],val[b]))
 def xor0(a,b):return emit('j'+str(len(body)),'other('+a+','+b+')',val[a]^val[b])
 def pair(a,b):
    p=emit('r'+str(len(body)),'braid('+a+','+b+')',(T(val[a],val[b]),val[a]))
    return tuple(emit('j'+str(len(body)),'read('+p+','+str(i)+')',val[p][i])for i in range(2))
 def turn(a,b):return pair(a,b)[0]
 nil=xor0('ready','ready')
 def pick(k,z):return emit('j'+str(len(body)),'read(['+nil+','+z+'],'+k+')',val[k]*val[z])
 def capture(name,a,b):
    body.extend(['case list'+name+' = '+csv0(b),'read '+name+' = compare('+a+',list'+name+')'])
    reads[name]=[B(val[a],val[w])for w in b]
 # Snapshots, acquired before contact. The same calculation works on E and U.
 def pool(d):
    z=nil
    for j in range(g.n):
        z=xor0(z,xor0(d,turn('d'+str(j),d)))
    return z
 live,orig=pair('root','ready') if mode!='noopen' else ('root','ready')
 sel=pool(orig) if g.n==8 else xor0(pool('ready'),pool('thirdafter'))
 if g.n==6 and g.v==32:sel=xor0(sel,'third')
 mark=xor0(orig,'ready')
 opened=pick(scalar('ready',orig),'ready')
 capture('opened','ready',[orig])
 def via(where):
    if mode==where+'skip':return nil
    if mode==where+'wrong':return 'alternate'
    if mode=='cross':return 'decoy'
    if mode=='replay':return xor0('alternate','ready')
    return live
 left,right,close=[via(k) for k in ['direct','back','close']]
 def observe(y,name,back):
    a=scalar(mark,y);b=scalar(sel,y)
    f=pick(a,'ready')
    ans=pick(b,f)
    if back:ans=xor0(f,ans)
    capture(name,mark,[ans])
    tip.extend([y,f,ans])
    return ans
 p=turn('ready','loadx')
 a,b=scalar(mark,p),scalar(sel,p)
 def step(p,tail):
    p=xor0(p,sel);p=xor0(p,pick(a,sel));p=xor0(p,pick(b,mark))
    if tail:p=xor0(xor0(p,mark),pick(a,mark))
    return p
 z=step(p,False)
 y=turn(left,z)
 ok1=observe(y,'outward',False)
 w=turn('ready',step(y,True))
 # No read of loadx in the inverse or postturn decoder.
 yr=step(turn('ready',w),True)
 zr=turn(right,yr)
 ok2=observe(zr,'home',True)
 u=turn('ready',step(zr,False))
 tip.extend([z,y,w,yr,zr,u])
 dst,root=pair(orig,close) if mode!='noclose' else (orig,live)
 tip.extend([dst,root])
 flag=opened
 for h in (ok1,ok2):flag=pick(scalar(mark,h),flag)
 for lhs,rhs in ((dst,'ready'),(root,orig)):
    err=xor0(lhs,rhs)
    for j in range(g.n):flag=xor0(flag,pick(scalar('d'+str(j),err),flag))
 capture('verdict',mark,[flag])
 trace=tip+list(ports)
 for j in range(g.n):capture('trail'+str(j),'d'+str(j),trace)
 actual=[reads[k][0]for k in ['opened','outward','home']]+[int(val[dst]==t and val[root]==v)]
 if mode in ('clean','replay'):
    assert actual==[1]*4 and val[u]==x and val[w]==T(v,x) and val[yr]==val[y]
    assert [val[z],val[y]]==[g.forward(x)[0],g.forward(x)[0]^m]
 else:assert min(actual)==0
 name='verdict'
 assert reads[name]==[int(all(actual))]
 trailer='read zeros = [0]\n'+('refute'if reads[name][0]else 'prove')+' force(zeros,0,'+name+',0)\n'
 program='\n'.join(body)+'\n'
 code=(model+program+trailer).encode()
 run(os.environ['B'],code,reads)
 return code,dict(checks=actual,x=x,side=[val[a],val[b]],trace=[val[w]for w in tip],
         s=val[sel],charges={f:program.count(f+'(')for f in ['other','braid','compare','read']},
         returned=sum(map(len,reads.values())),bytes=len(code),digest=hashlib.sha256(code).hexdigest())
def main():
 out={}
 for n in [6,8]:
    for i in (0,1):
        g=Gate(n,i)
        for b,bank in zip('EU',[g.E,g.U]):
            for mode in ['clean','directwrong','backwrong','directskip','backskip','cross','replay','noopen','noclose','closewrong']:
                label=str(n)+b+str(g.v)+mode
                code,data=issue(g,bank,36 if n==6 else 103,mode)
                if i==0 and b=='E' and mode in ['clean','directwrong','replay','backwrong']:
                    p=Path('line'+label+'.obl')
                    if '--record' in sys.argv:p.write_bytes(code)
                    assert p.read_bytes()==code
                data['body']=hashlib.sha256(code.split(b'}\n')[1].split(b'read zeros')[0]).hexdigest()
                if b=='U':assert data['body']==out[label.replace('U','E',1)]['body']
                out[label]=data
 Path('line.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
 print('Single-turn payload and reverse. Native model checks',len(out),'and opposite judgments.')
if __name__=='__main__':main()
