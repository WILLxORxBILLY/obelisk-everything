"""Custom KiCad symbols with pin pairs aligned to the physical jig, A2."""
from design import *
from board import xy,uid
root=uid('VII')
def fx(height=1.15,hide=False,where=''):
    return f'(effects(font(size {height} {height}))'+ ('(hide yes)' if hide else '')+where+')'
def prop(n,v,x,y,h=False):
    return f'(property "{n}" "{v}" (at {xy(x,y)} 0){fx(1.17,h)})'
def rel(m):
    # pin number, side, Y offset in screen coordinates, function
    if m in ('DIP16','DIP40','MOS','REF'):
        names={'DIP16':'A B C G0- G1- G2 Y7 GND Y6 Y5 Y4 Y3 Y2 Y1 Y0 VCC',
               'DIP40':'PB0 PB1 PB2 PB3 PB4 PB5 PB6 PB7 RST VCC GND XT2 XT1 PD0 PD1 PD2 PD3 PD4 PD5 PD6 PD7 PC0 PC1 PC2 PC3 PC4 PC5 PC6 PC7 AVCC GND REF PA7 PA6 PA5 PA4 PA3 PA2 PA1 PA0',
               'MOS':'G D S','REF':'NC K A'}[m].split()
        h=(len(names)+1)//2
        return [(i+1,-1 if i<h else 1,4*(i if i<h else len(names)-1-i)-2*(h-1),name) for i,name in enumerate(names)]
    if m=='BULK':return [(1,-1,0,'+'),(2,1,0,'-')]
    if m=='TQ':
        return [(i,dir,4*(j-2),t) for dir,col in [(-1,[(1,'A+'),(10,'B+'),(2,'NC'),(3,'COM'),(4,'NO')]),(1,[(5,'A-'),(6,'B-'),(9,'NC'),(8,'COM'),(7,'NO')])] for j,(i,t) in enumerate(col)]
    if m.startswith('H'):
        a,b=map(int,m[1:].split('_'))
        return [(a*j+i+1,2*i-1,4*j-2*(b-1),'~') for j in range(b) for i in range(a)]
    return [(1,-1,0,'K' if m in ('LED','DIO') else '~'),(2,1,0,'A' if m in ('LED','DIO') else '~')]
def width(m):return 8 if m in ('TQ','DIP16','DIP40') else 4 if m in ('MOS','REF') else 4 if m.startswith('H') else 3
def lib(m,name):
    pins=rel(m)
    a=width(m);b=max(p[2] for p in pins)+1.5
    s=f'(symbol "{name}"(pin_names(offset 0.8))(exclude_from_sim no)(in_bom yes)(on_board yes)'
    ref='J' if m.startswith('H') else {'TQ':'K','DIO':'D','RES':'R','LED':'L','TVS':'Z','MOS':'Q','CAP':'C','BULK':'C','DIP40':'U','DIP16':'U','REF':'U','XTAL':'X'}[m]
    s+=prop('Reference',ref,0,b+1.5)+prop('Value',m,0,-b-1.5)
    s+=f'(symbol "{m}_0_1"(rectangle(start {xy(-a,b)})(end {xy(a,-b)})(stroke(width 0.254)(type default))(fill(type background))))'
    s+=f'(symbol "{m}_1_1"'
    for num,d,y,t in pins:
        s+=f'(pin passive line(at {xy(d*(a+3),-y)} {180 if d>0 else 0})(length 3.81)(name "{t}" {fx()})(number "{num}" {fx(1)}))'
    return s+'))'
mods=sorted({p['model'] for p in parts.values()})
Path('Obelisk.kicad_sym').write_text('(kicad_symbol_lib(version 20241209)(generator "kicad_symbol_editor")\n'+'\n'.join(lib(m,m) for m in mods)+')\n')
Path('sym-lib-table').write_text('(sym_lib_table (version 7)(lib (name "Obelisk")(type "KiCad")(uri "$'+'{KIPRJMOD}/Obelisk.kicad_sym")(options "")(descr "")))\n')
s=[f'''(kicad_sch(version 20250114)(generator "eeschema")(uuid "{root}")(paper "A2")
(title_block(title "OBELISK VII   /   Magnetic comparison memory")(rev "B")(company "DC   /   TQ2-L2-5V   /   through hole"))
(lib_symbols''',*(lib(m,'Obelisk:'+m) for m in mods),')']
def text(x,y,t,h=1.5):
    s.append(f'(text "{t}"(exclude_from_sim no)(at {xy(x,y)} 0){fx(h)}(uuid "{uid("text",x,y)}"))')
def item(ref,x,y):
    r=parts[ref]
    m=r['model']
    pins=rel(m)
    b=max(p[2] for p in pins)+3
    z=f'(symbol(lib_id "Obelisk:{m}")(at {xy(x,y)} 0)(unit 1)(exclude_from_sim no)(in_bom yes)(on_board yes)(dnp no)(uuid "{uid("sch",ref)}")'
    z+=prop("Reference",ref,x,y-b)+prop("Value",r['value'],x,y+b)+prop("Footprint",'Obelisk:'+m,x,y,True)
    for i,d,j,t in pins:
        z+=f'(pin "{i}"(uuid "{uid(ref,i)}"))'
        n=r['pads'][i][2]
        a=x+d*(width(m)+3)
        s.append(f'(wire(pts(xy {xy(a,y+j)})(xy {xy(a+2*d,y+j)}))(stroke(width 0)(type default))(uuid "{uid("wire",ref,i)}"))')
        side='(justify right)' if d<0 else '(justify left)'
        s.append(f'(global_label "{n}"(shape bidirectional)(at {xy(a+2*d,y+j)} {180 if d<0 else 0}){fx(.92,False,side)}(uuid "{uid("label",ref,i)}"))')
    s.append(z+f'(instances(project "VII"(path "/{root}"(reference "{ref}")(unit 1)))))')
text(230,14,'OBELISK VII     /     AUTONOMOUS MAGNETIC SEQUENCER     /     B',2.8)
for i in range(7):
    x=42+64*i
    text(x,19,['N','D','R','N XOR H','D XOR H','R XOR H','H'][i],1.9)
    item('K'+str(i+1),x,35)
    for j in range(2):
        xx=x-16+32*j
        q=2*i+j+1
        for pre,dy,k in [('R',52,0),('Z',64,0),('Q',80,0),('R',97,14),('R',110,28)]:
            item(pre+str(k+q),xx,dy)
text(230,123,'Seven contact permutations     /     Alternate I0 and I1 with a dark check. Two independent terminal inputs guard the final tap.',1.7)
item('U1',59,180)
item('U2',122,161)
item('U3',183,161)
item('U4',232,158)
item('X1',232,183)
for i in range(9):item('C'+str(1+i),280+43*(i%4),150+24*(i//4))
for i in range(23):item('R'+str(i+43),107+42*(i%8),214+19*(i//8))
for i,x in enumerate([27,79,133,189,240,284,326]):item('J'+str(i+1),x,283)
for i in range(2):item('L'+str(i+1),365+i*40,283)
text(190,307,'J1   5.18 V DC   /   J2   AVR ISP   /   J3   data, handshake and telemetry   /   J4   test   /   J5–J6   tap pairs   /   J7   spare outputs',1.45)
text(189,315,'OC1A inhibits both high-active decoders. Shunt R60 senses all sources. Z1–14 must be bidirectional. See BUILD.md before powering.',1.35)
s.append('(sheet_instances(path "/"(page "1"))))')
Path('VII.kicad_sch').write_text('\n'.join(s)+'\n')
