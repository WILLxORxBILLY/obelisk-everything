"""VII pin plan, component view. Grid unit 1.27 mm."""
from collections import defaultdict
from pathlib import Path
import csv,json
W,H=204,120
holes=[(4,4),(W-4,4),(4,H-4),(W-4,H-4)]
parts={}
legend=[]
def label(x,y,s,k=1):legend.append((x,y,s,k))
def part(ref,name,model,x,y,offset,nets,role):
    assert len(offset)==len(nets)
    parts[ref]=dict(value=name,model=model,x=x,y=y,role=role,pads={i+1:(x+a,y+b,n) for i,((a,b),n) in enumerate(zip(offset,nets))})
def header(ref,name,x,y,nets,cols=2):
    part(ref,name,'H%d_%d'%(cols,len(nets)//cols),x,y,[(2*(i%cols),2*(i//cols)) for i in range(len(nets))],nets,name)
P,G='VCC','GND'
def r(i,x,y,n,m=G,val='10k'):
    part('R'+str(i),val,'RES',x,y,[(0,0),(8,0)],[n,m],'resistor')
def cap(i,x,y,n=P,val='100n'):
    part('C'+str(i),val,'CAP',x,y,[(0,0),(2,0)],[n,G],'bypass or crystal load')
def dip(i,x,y,nets):
    h=len(nets)//2; w=6 if h==8 else 12
    part('U'+str(i),'CD74HC238E' if h==8 else 'ATmega1284P-PU','DIP'+str(2*h),x,y,
         [(0,j*2) for j in range(h)]+[(w,j*2) for j in reversed(range(h))],nets,'driver select' if h==8 else 'controller')
def tap(j):return 'T'+str(j)
for j in range(7):
    x=18+28*j
    label(x,5,'K%d   /   '%(j+1)+['N','D','R','N + H','D + H','R + H','H'][j],1.3)
    a,b=2*j,2*j+1
    o,p=tap(a),tap(b)
    part('K'+str(j+1),'TQ2-L2-5V','TQ',x-4,18,[(2*i,0) for i in range(5)]+[(2*i,-6) for i in reversed(range(5))],
         [P,o,tap(a-2) if j else 'I0',p,'W'+str(a),'W'+str(b),o,tap(b-2) if j else 'I1',p,P],'state')
    label(x-9,18,'1')
    for k in (a,b):
        c=x-7+14*(k%2)
        w='W'+str(k);g='G'+str(k)
        r(1+k,c-4,25,tap(k),G,'22k')
        part('Z'+str(k+1),'P6KE12CA','TVS',c-5,31,[(0,0),(10,0)],[P,w],'bidirectional clamp')
        part('Q'+str(k+1),'IRLZ44N','MOS',c-2,38,[(0,0),(2,0),(4,0)],[g,w,'SENSE'],'sink')
        r(15+k,c-4,45,'Y'+str(k),g,'330')
        r(29+k,c-4,50,g,'SENSE','100k')
        label(c,9,tap(k),.92)
label(102,55,'OBELISK    /    VII     +     MAGNETIC SEQUENCER     •     REV B',1.5)
for j,x in enumerate([39,160]):
    dip(2+j,x,68,['A0','A1','A2','OFF',G,'EN'+str(j),'Y'+str(8*j+7),G]+['Y'+str(8*j+i) for i in reversed(range(7))]+[P])
    cap(3+j,x+10,68)
    header('J'+str(5+j),'TAP',x+16,74,[tap(i) for i in range(j*8,min(j*8+8,14))])
    label(x+17,71,'J%d'%(5+j))
    label(x+3,65,'U%d'%(j+2))
header('J7','SPARE',185,75,['Y14','Y15'],1)
label(185,71,'J7')
dip(1,96,62,['A0','A1','A2','EN0','EN1','MOSI','MISO','SCK','RST',P,G,'XT2','XT1',
             'E1','TX','D0','D1','VALID','OFF','XY','TGT']+list(map(tap,range(8)))+[P,G,'REF']+
             ['T11','T10','T9','T8','SRC1','SRC0','DIV','IS'])
label(102,59,'U1')
cap(1,90,80);cap(2,112,82)
cap(5,112,78,'REF')
cap(6,84,81,'XT2','18p')
cap(7,85,91,'XT1','18p')
part('X1','8MHz','XTAL',87,87,[(0,0),(4,0)],['XT2','XT1'],'timebase')
for i,name in enumerate(['A0','A1','A2','EN0','EN1','OFF','RST']):
    r(43+i,70,62+5*i,name,P if i>=5 else G)
for i,name in enumerate(['MOSI','MISO','SCK','E1']):
    r(50+i,125,60+5*i,tap(12+i%2),name)
for i in range(2):r(54+i,125,81+5*i,'SRC'+str(i),'I'+str(i),'330')
r(56,114,59,'SENSE','IS','1k')
r(57,113,64,P,'DIV','12k')
r(58,113,69,'DIV',G,'10k')
r(59,113,74,P,'REF','2k2')
part('U4','LM4040-2.5','REF',116,82+6,[(0,0),(2,0),(4,0)],[G,'REF',G],'ADC reference')
r(60,97,106,'SENSE',G,'2R00')
cap(8,109,58,'IS','10n')
for i,k in enumerate(['D0','D1','VALID']):r(61+i,62,98+5*i,k)
for i,k in enumerate(['XY','TGT']):
    r(64+i,134,97+6*i,k,'ALED'+str(i),'2k2')
    part('L'+str(i+1),'RED','LED',148,97+6*i,[(0,0),(2,0)],[G,'ALED'+str(i)],'request')
    label(155,97+6*i,k)
header('J1','DC',115,108,[P,G],1)
label(115,104,'J1');label(119,108,'+');label(119,110,'-')
label(114,115,'5.18 V DC',1.1)
header('J2','ISP',81,102,['MISO',P,'SCK','MOSI','RST',G])
label(82,99,'J2 ISP')
header('J3','DATA',46,99,['D0','D1','VALID','XY','TGT','TX',G],1)
label(46,95,'J3')
for i,t in enumerate(['Y / T','X','VALID','XY','TGT','TX','GND']):label(52,99+2*i,t,.87)
header('J4','TEST',172,97,[P,G,'REF',G,'SENSE',G,'OFF',G,'TX',G])
label(173,93,'J4')
for i,t in enumerate(['VCC','REF','SHUNT','OFF','TX']):label(181,97+i*2,t,.9)
part('C9','47u','BULK',108,110,[(0,0),(2,0)],[P,G],'bulk')
label(105,110,'+')
label(23,74,'U2   /   K1 - K4',1.15)
label(147,74,'U3   /   K5 - K7',1.15)
label(20,98,'OBELISK',2)
label(20,103,'VII    /    B',1.2)
label(20,108,'AUTONOMOUS',1.1)
label(155,114,'BOTH LIGHTS   =   FAULT',1.1)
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
