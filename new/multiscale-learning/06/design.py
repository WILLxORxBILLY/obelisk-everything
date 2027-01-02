"""VI: board grid 1.27 mm. All views from component side. No runtime electronics."""
from collections import defaultdict
from pathlib import Path
import csv,json
W,H=120,88
holes=[(4,4),(W-4,4),(4,H-4),(W-4,H-4)]
parts={}
legend=[]
rules={
'LOAD':[('P','X'),('X0','NC0'),('X1','Y'),('Y0','NC0'),('Y1','NC1')],
'UPDATE':[('P','T'),('T0','NI0'),('T1','NI1'),('NO0','DC0'),('NO1','DC1')],
'RETURN':[('P','NI0'),('NO0','DI0'),('NO1','DI1'),('DO0','RC0'),('DO1','RC1')],
'FIX N':[('P','DI0'),('DO0','RI0'),('DO1','RI1'),('RO0','NC0'),('RO1','NC1')],
'FIX D':[('P','RI0'),('RO0','NI0'),('RO1','NI1'),('NO0','DC0'),('NO1','DC1')],
'PARITY':[('P','NI0'),('NO0','DI0'),('NO1','DI1'),('DO0','RI0'),('DO1','RI1')],
'READ':[('P','NI0'),('P','DI0'),('P','RI0'),('SP1','SP1'),('SP2','SP2')]}
def label(x,y,s,k=1):legend.append((x,y,s,k))
def part(ref,name,model,x,y,offset,nets,role):
    assert len(offset)==len(nets)
    parts[ref]=dict(value=name,model=model,x=x,y=y,role=role,pads={i+1:(x+a,y+b,n) for i,((a,b),n) in enumerate(zip(offset,nets))})
def header(ref,name,x,y,nets,cols=2):
    part(ref,name,'H%d_%d'%(cols,len(nets)//cols),x,y,[(2*(i%cols),2*(i//cols)) for i in range(len(nets))],nets,name)
header('J1','PULSE',9,46,['P','GND'],1)
label(9,42,'J1 DC',1.1)
label(6,46,'+');label(6,48,'-')
label(11,52,'5.18V PULSE',1.05)
for i,k in enumerate('NDR'):
    x=22+38*i
    label(x,3,['N    PRODUCT','D    UPDATE','R    RETURN'][i],1.6)
    for j in range(2):
        n=i*2+j+1
        xx=x-7+14*j
        a=k+'A'+str(j)
        part('L'+str(n),'WP710A10LID','LED',xx-1,8,[(0,0),(2,0)],['GND',a],k+str(j))
        label(xx+4,8,str(j),1.5)
        part('R'+str(n),'1k8','RES',xx-4,13,[(0,0),(8,0)],[k+'O'+str(j),a],'LED limit')
        part('D'+str(n),'1N4148','DIO',xx-4,17,[(0,0),(8,0)],[a,'GND'],'LED reverse clamp')
        part('Z'+str(n),'P6KE12CA','TVS',xx-5,34,[(0,0),(10,0)],[k+('B' if j==0 else 'A'),'GND'],'Bidirectional coil clamp')
    pins=[k+'A',k+'O0',k+'I0',k+'O1','GND','GND',k+'O0',k+'I1',k+'O1',k+'B']
    part('K'+str(i+1),'TQ2-L2-5V','TQ',x-4,28,
        [(j*2,0) for j in range(5)]+[(j*2,-6) for j in reversed(range(5))],pins,'Store '+k)
    label(x-10,25,'K'+str(i+1),1.4)
    label(x-6.9,28,'1',.95)
    label(x+11,25,'ATQ229',1)
    header('J'+str(i+2),'CAL '+k,x-1,39,[k+'C0',k+'C1',k+'B',k+'A',k+'C1',k+'C0'])
    label(x-7,41,'J'+str(i+2),1)
    label(x+7,39,'A');label(x+7,43,'B')
    label(x,46,'CAL '+k,1.05)
for i,k in enumerate('XYT'):
    x=29+19*i
    header('J'+str(5+i),k,x,51,[k+'0',k,k+'1'],1)
    label(x-4,53,k,1.6);label(x+3,51,'0');label(x+3,55,'1')
    label(x,58,'J'+str(5+i))
header('J8','FORCE',83,50,[p for k in 'NDR' for j in '01' for p in ('P',k+'C'+j)])
label(84,47,'J8  FORCE',1)
for i,s in enumerate(['N0','N1','D0','D1','R0','R1']):label(89.5,50+2*i,s,.95)
label(105,50,'OBELISK',1.9)
label(105,54,'VI   /   REV A',1)
label(105,58,'DC MEMORY',1.05)
for i,(k,links) in enumerate(rules.items()):
    x=12+16*i
    header('J'+str(9+i),k,x-1,69,[p for link in links for p in link])
    label(x,65,k,1.2)
    label(x,80,'J'+str(9+i))
label(60,84,'ONE BANK ONLY     /     FIT ALL FIVE ROWS ACROSS     /     MOVE SHUNTS UNPOWERED',1.15)
def write():
    nets=defaultdict(list)
    with open('pins.csv','w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['ref','pin','net','x_mm','y_mm','part','function'])
        for ref,r in parts.items():
            for i,(x,y,n) in r['pads'].items():
                w.writerow([ref,i,n,round(x*1.27,3),round(y*1.27,3),r['value'],r['role']])
                nets[n].append([x,y])
    assert min(map(len,nets.values()))>=2
    with open('grid.txt','w') as f:
        print(W,H,len(nets),file=f)
        for n,pts in nets.items():print(n,len(pts),*(p for pt in pts for p in pt),file=f)
if __name__=='__main__':write()
