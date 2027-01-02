"""Carrier and pluggable autonomous cell, top coordinates on 1.27 mm grid."""
from collections import defaultdict
from pathlib import Path
import csv,json
import os,logic
card=os.environ["UNIT"]=="Cell"
W,H=(76,82) if card else (206,210)
holes=[(4,4),(W-4,4),(4,H-4),(W-4,H-4)]
parts={}
legend=[]
def label(x,y,s,k=1):legend.append((x,y,s,k))
def part(ref,name,model,x,y,offset,nets,role):
    assert len(offset)==len(nets)
    parts[ref]=dict(value=name,model=model,x=x,y=y,role=role,pads={i+1:(x+a,y+b,n) for i,((a,b),n) in enumerate(zip(offset,nets))})
def header(ref,name,x,y,nets,cols=2):
    part(ref,name,'H%d_%d'%(cols,len(nets)//cols),x,y,[(2*(i%cols),2*(i//cols)) for i in range(len(nets))],nets,name)
V,G='VCC','GND'
def dip(j,x,y,name,n):
    h=len(n)//2
    part('U'+str(j),name,'DIP'+str(2*h),x,y,[(0,i*2) for i in range(h)]+[(6,i*2) for i in reversed(range(h))],n,'IC')
def two(ref,model,x,y,pitch,val,a,b):
    part(ref,val,model,x,y,[(0,0),(pitch,0)],[a,b],model)
def res(i,x,y,val,a,b):two('R'+str(i),'RES',x,y,8,val,a,b)
def cap(i,x,y,a=V):two('C'+str(i),'CAP',x,y,2,'100n',a,G)
def edge(i=''):
    return [G,'M'+i,G,'FIREA',G,'FIREB','W'+i,'Z'+i,'A'+i,'Y'+i]
if not card:
    for j,p in enumerate(logic.netlist()):
        x=10+19*(j%10); y=24+23*(j//10)
        dip(j+1,x,y,'SN74HC'+p['type']+'N',p['pins'])
        cap(j+1,x+10,y)
    for j in range(7):
        x=26+25*j
        header('J'+str(1+j),'CELL'+str(j),x,7,edge(str(j)))
        label(x+7,11,'K'+str(1+j),1.5)
    for j,(n,src,r,c) in enumerate(logic.rc):
        x=9+19*(j%10);y=164+14*(j//10)
        res(j+1,x,y,str(r)+'k',src,'C'+n)
        two('C'+str(61+j),'FILM',x+2,y+5,4,str(c)+'n','C'+n,G)
        label(x+12,y+4,n,.85)
    for j,name in enumerate(['X','Y','T','IN','AUTO']):
        res(21+j,119+15*j,177,'10k',name,V if name=='AUTO' else G)
    header('J8','DC',117,143,[V,G],1)
    label(113,143,'+');label(113,145,'-');label(118,150,'J8 DC')
    two('C80','BULK',124,144,2,'47u',V,G)
    label(121,144,'+')
    header('J9','LIVE',193,178,['AUTO',G])
    label(194,174,'J9 LIVE')
    header('J10','DATA',174,141,['X',G,'Y',G,'T',G,'IN',G])
    header('J11','READ',189,140,['REQXY',G,'REQT',G,'ACK',G,'DONE',G,'ALARM',G,'BUSY',G,'W0',G,'DOUT',G,'ROUT',G])
    label(175,137,'J10 DATA')
    label(190,136,'J11 READ')
    for j,t in enumerate(['XY','T','ACK','DONE','ALARM','BUSY','N','D','R']):
        x=14+15*j
        two('L'+str(j+1),'LED',x,195,2,'WP710A10LID','LED'+str(j),'IND'+str(j))
        res(31+j,x-3,189,'2k2',V,'IND'+str(j))
        label(x+1,200,t,1.2)
    header('J12','TEST',151,144,['RUN','LAUNCH','GO','TAKE','FIREA','FIREB','TESTA','TESTB','SAG',G])
    label(152,140,'J12 TEST')
    label(172,190,'OBELISK    VIII',2.4)
    label(172,197,'FIXED LOGIC     /     C',1.3)
    label(103,4,'MAGNETIC CELLS   /   1 THROUGH 7',1.25)
else:
    label(38,4,'VIII   /   MAGNETIC CELL',1.4)
    header('J1','LINK',10,12,edge())
    label(11,9,'J1')
    header('J2','DC',64,12,[V,G],1)
    label(60,12,'+');label(60,14,'-');label(64,9,'J2')
    two('C1','BULK',55,12,2,'47u',V,G)
    label(51,10,'+')
    # Positive winding feed after the local low-value resistor
    res(1,43,12,'0R22',V,'P')
    part('K1','TQ2-L2-5V','TQ',28,17,[(i*2,0) for i in range(5)]+[(2*i,-6) for i in reversed(range(5))],
        ['P','NC0',V,'NO0','DA','DB','NO1',V,'NC1','P'],'memory')
    label(23,17,'1');label(32,8,'K1')
    for i,name in enumerate(['NC0','NO0','NC1','NO1']):res(2+i,8+16*i,24,'10k',name,G)
    dip(1,10,31,'SN74HC08N',['NO0','NO1','W','NC0','NC1','Z',G,'GA','M','FIREA','GB','M','FIREB',V])
    dip(2,45,60,'LM393P',['A','SA','PLUS',G,'PLUS','SB','Y',V])
    cap(2,20,31);cap(3,55,60)
    part('U3','LM4040-2.5','REF',25,63,[(0,0),(2,0),(4,0)],[G,'REF',G],'reference')
    cap(4,32,63,'REF')
    res(6,10,63,'2k2',V,'REF')
    for j,a in enumerate('AB'):
        x=34+21*j
        nets=['P']+[a+'K'+str(i) for i in range(3)]+['D'+a]
        for i in range(4):
            two('D'+str(j*4+i+1),'DIO',26+13*i,28+4*j,8,'1N4148',nets[i],nets[i+1])
        part('Q'+str(j+1),'IRLZ44N','MOS',x,38,[(0,0),(2,0),(4,0)],['Q'+a,'D'+a,G],'drive')
        res(7+j,x-2,44,'4k7','G'+a,'Q'+a)
        res(9+j,x-2,49,'100k','Q'+a,G)
        res(11+j,x-2,54,'4k7',V,'AY'[j])
        for z,(val,net) in enumerate([('10k','D'+a),('5k00','REF'),('10k',G)]):
            res(13+3*j+z,9+14*z,71+5*j,val,net,'S'+a)
    res(19,55,68,'30k5','P','PLUS')
    res(20,55,73,'10k','PLUS',G)
    header('J3','PROBE',11,52,['P',G,'DA','DB','W','Z','A','Y'])
    label(12,49,'J3 TEST')
    label(24,42,'U1')
    label(42,62,'U2')
def write():
    nets=defaultdict(list)
    with open('pins.csv','w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['ref','pin','net','x_mm','y_mm','part','function'])
        for ref,r in parts.items():
            for i,(x,y,n) in r['pads'].items():
                w.writerow([ref,i,n,round(x*1.27,3),round(y*1.27,3),r['value'],r['role']])
                nets[n].append([x,y])
    assert all(len(p)>=2 or n.startswith("NC") or n in ("TA","TB") for n,p in nets.items()),[k for k,v in nets.items() if len(v)<2]
    with open('grid.txt','w') as f:
        print(W,H,len(nets),file=f)
        for n,pts in nets.items():print(n,len(pts),*(p for pt in pts for p in pt),file=f)
if __name__=='__main__':write()
