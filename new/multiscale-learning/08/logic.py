"""Pin compiler for fixed positive logic. No programmable element or stored table."""
import json
from collections import defaultdict
from itertools import combinations
from pathlib import Path
G,V='GND','VCC'
types={
'08':'A1 B1 Y1 A2 B2 Y2 G Y3 A3 B3 Y4 A4 B4 V',
'86':'A1 B1 Y1 A2 B2 Y2 G Y3 A3 B3 Y4 A4 B4 V',
'32':'A1 B1 Y1 A2 B2 Y2 G Y3 A3 B3 Y4 A4 B4 V',
'14':'A1 Y1 A2 Y2 A3 Y3 G Y4 A4 Y5 A5 Y6 A6 V',
'74':'CL1 D1 C1 PR1 Q1 B1 G B2 Q2 PR2 C2 D2 CL2 V',
'157':'S A1 B1 Y1 A2 B2 Y2 G Y3 B3 A3 Y4 B4 A4 EN V',
'574':'OE D0 D1 D2 D3 D4 D5 D6 D7 G C Q7 Q6 Q5 Q4 Q3 Q2 Q1 Q0 V'}
parts=[]
rc=[]
pool=defaultdict(list)
def chip(t):
    z={'type':t,'nets':{}}
    parts.append(z)
    return z['nets']
def take(t,n,group=''):
    k=t,group
    if not pool[k]:pool[k]=[(chip(t),1)]
    p,i=pool[k].pop()
    if i<n:pool[k].append((p,i+1))
    return p,str(i)
def gate(t,z,*args):
    p,i=take(t,6 if t=='14' else 4)
    for a,n in zip('AB',args):p[a+i]=n
    p['Y'+i]=z
    return z
def inv(z,a):return gate('14',z,a)
def tree(t,z,*args):
    args=list(args);i=0
    while len(args)>2:
        i+=1
        args.append(gate(t,z+'x'+str(i),args.pop(0),args.pop(0)))
    return gate(t,z,*args)
def both(z,*args):return tree('08',z,*args)
def either(z,*args):return tree('32',z,*args)
def xor(z,*args):return tree('86',z,*args)
def mux(z,s,a,b):
    p,i=take('157',4,s)
    p.update(S=s,EN=G)
    p['A'+i]=a;p['B'+i]=b;p['Y'+i]=z
    return z
def delay(name,src,k,n):
    rc.append((name,src,k,n))
    inv('B'+name,'C'+name)
    inv(name,'B'+name)
def ff(z,d,c,clr='RUN'):
    p,i=take('74',2)
    for a,b in [('Q',z),('D',d),('C',c),('CL',clr),('PR',V)]:p[a+i]=b
def hold(c,inputs,outputs):
    p=chip('574')
    p.update(C=c,OE=G)
    for i,(a,b) in enumerate(zip(inputs,outputs,strict=True)):
        p['D'+str(i)]=a;p['Q'+str(i)]=b
cols=[1,2,3,5,6,7,4]
lines=[t for t in combinations(range(7),3) if cols[t[0]]^cols[t[1]]==cols[t[2]]]
def bus(s):return [s+str(i) for i in range(7)]
W,B,L,E,M,A,Y=map(bus,['W','Z','L','E','M','A','Y'])
for j,line in enumerate(lines):xor(L[j],*(W[k] for k in line))
for i in range(7):
    both(E[i],*(L[j] for j,line in enumerate(lines) if i in line))
    xor('V'+str(i),W[i],B[i])
both('CONTACT',*bus('V'))
inv('ZERO',either('ANY',*L))
either('ONE',*E)
inv('UNIQUE',both('MANY',E[0],E[1]))
both('FIX','UNIQUE','ONE')
for i,k in enumerate([0,1,6]):xor('U'+str(i),W[k],E[k])
inv('OKCODE',both('SPARE','U0','U1',inv('NB','U2')))
both('VALIDW','CONTACT','OKCODE')
both('CLEAN','VALIDW','ZERO')
both('REPAIR','VALIDW','FIX')
both('PEND','NB',xor('NXJ','U0','U1'))
inv('OTHER','PEND')
# Automatic data use only present relationships. Service uses a four-phase handshake.
inv('NN','U0')
both('XY','X','Y')
mux('PROD','AUTO','XY','NN')
mux('ARG','AUTO','T','U0')
inv('NPROD','PROD')
inv('NJ',xor('DELTA','ARG','U0'))
mux('DN','PEND','PROD','U0')
mux('DJ','PEND','NPROD','NJ')
for z,user,repair in zip(['FN','FJ','FH'],['DN','DJ','PEND'],['U0','U1','U2']):
    mux(z,'REPAIR',user,repair)
# Event capture and recovery. Global inhibit until all delay nodes have drained.
delay('RUN',V,100,1000)
inv('IDLE','BUSY')
inv('DRAIN','D9')
inv('SAFE','BAD')
both('FREE','IDLE','RUN','DRAIN','SAFE')
both('RDY','FREE','CLEAN')
both('REQXY','RDY','OTHER')
both('REQT','RDY','PEND')
either('WANT','AUTO','IN')
both('USER','WANT','CLEAN')
either('TASK','USER','REPAIR')
both('PERMIT','FREE','TASK')
delay('LAUNCH','PERMIT',47,220)
hold('LAUNCH',['FN','FJ','FH','REPAIR'],['N','J','H','REP'])
ff('BUSY',V,'LAUNCH',both('CLEAR','RUN','DRAIN'))
delay('ACQ','BUSY',22,100)
inv('LIVE','AUTO')
inv('DATA','REP')
both('ACK','ACQ','DATA','LIVE','BUSY')
inv('DROP','IN')
either('RELEASE','DROP','REP','AUTO')
both('AWAKE','ACQ','BUSY','RELEASE')
delay('START','AWAKE',47,100)
ff('GO',V,'START','BUSY')
for i,(k,n) in enumerate([(22,100),(10,470),(100,470),(100,1000),(22,100),
                           (10,470),(100,470),(100,1000),(100,1000)],1):
    delay('D'+str(i),'D'+str(i-1) if i>1 else 'GO',k,n)
both('PRA','GO','BD1')
both('PRB','GO','D4','BD5')
either('TAKE','PRA','PRB')
delay('TA','D3',22,100)
delay('TB','D7',22,100)
both('FIREA','RUN','GO','D1','BTA')
inv('AOK','FAILA')
both('FIREB','RUN','GO','D5','BTB','AOK')
# Encoded goal has no target input. Take mask before each wave.
goals=['N','J',xor('R','N','J'),xor('NH','N','H'),xor('JH','J','H'),xor('RH','R','H'),'H']
for i in range(7):
    xor('F'+str(i),W[i],goals[i])
    mux('S'+str(i),'D4',A[i],Y[i])
    xor('Q'+str(i),'S'+str(i),M[i])
hold('TAKE',bus('F'),M)
either('SAG',*bus('Q'))
for ch,first,last in [('A','D2','BD3'),('B','D6','BD7')]:
    both('TEST'+ch,'RUN','GO',first,last)
    pre=inv('PRE'+ch,both('LOSS'+ch,'SAG','TEST'+ch))
    p,i=take('74',2)
    for a,b in [('CL','RUN'),('PR',pre),('D',G),('C',G),('Q','FAIL'+ch)]:p[a+i]=b
ff('FAILW',either('NEQ',inv('OPEN','CONTACT'),*bus('F')),'D8')
either('BAD','FAILA','FAILB','FAILW')
either('KNOWN','REPAIR','CLEAN')
either('ALARM','BAD',both('STOP','FREE',inv('UNK','KNOWN')))
inv('DOUT','W1')
inv('ROUT','W2')
for k,n in enumerate(['REQXY','REQT','ACK','DONE','ALARM','BUSY','W0','DOUT','ROUT']):
    inv('LED'+str(k),n)
# Output indicators are meaningful only with RDY and a completed word.
both('DONE','RDY','U2')
for j,p in enumerate(parts):
    names=types[p['type']].split()
    for k in names:
        if k=='G':p['nets'][k]=G
        if k=='V':p['nets'][k]=V
        if k in p['nets']:continue
        unused=k.startswith(('Q','Y')) or (p['type']=='74' and k.startswith('B'))
        p['nets'][k]='NC'+str(j+1)+'_'+k if unused else V if k.startswith(('PR','CL')) else G
def netlist():
    return [{'type':p['type'],'pins':[p['nets'][n] for n in types[p['type']].split()]} for p in parts]
if __name__=='__main__':
    Path('gates.json').write_text(json.dumps(dict(packages=netlist(),rc=rc),indent=1)+'\n')
    from collections import Counter
    print(len(parts),Counter(p['type'] for p in parts))
