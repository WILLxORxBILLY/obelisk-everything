"""Custom KiCad symbols with pin pairs aligned to the physical jig, A2."""
from design import *
from board import xy,uid
root=uid('VIII')
def fx(height=1.15,hide=False,where=''):
    return f'(effects(font(size {height} {height}))'+ ('(hide yes)' if hide else '')+where+')'
def prop(n,v,x,y,h=False):
    return f'(property "{n}" "{v}" (at {xy(x,y)} 0){fx(1.17,h)})'
def rel(m):
    # pin number, side, Y offset in screen coordinates, function
    if m.startswith('DIP'):
        names=['~']*int(m[3:])
        h=len(names)//2
        return [(i+1,-1 if i<h else 1,4*(i if i<h else len(names)-1-i)-2*(h-1),name) for i,name in enumerate(names)]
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
def width(m):return 8 if m=='TQ' else 5 if m.startswith('DIP') else 4 if m in ('MOS','REF') else 4 if m.startswith('H') else 3
def lib(m,name):
    pins=rel(m)
    a=width(m);b=max(p[2] for p in pins)+1.5
    s=f'(symbol "{name}"(pin_names(offset 0.8))(exclude_from_sim no)(in_bom yes)(on_board yes)'
    ref='J' if m.startswith('H') else {'TQ':'K','DIO':'D','RES':'R','LED':'L','TVS':'Z','MOS':'Q','DIP8':'U','DIP14':'U','DIP20':'U','FILM':'C','CAP':'C','BULK':'C','DIP40':'U','DIP16':'U','REF':'U','XTAL':'X'}[m]
    s+=prop('Reference',ref,0,b+1.5)+prop('Value',m,0,-b-1.5)
    s+=f'(symbol "{m}_0_1"(rectangle(start {xy(-a,b)})(end {xy(a,-b)})(stroke(width 0.254)(type default))(fill(type background))))'
    s+=f'(symbol "{m}_1_1"'
    for num,d,y,t in pins:
        s+=f'(pin passive line(at {xy(d*(a+3),-y)} {180 if d>0 else 0})(length 3.81)(name "{t}" {fx()})(number "{num}" {fx(1)}))'
    return s+'))'
mods=sorted({p['model'] for p in parts.values()})
Path('Obelisk.kicad_sym').write_text('(kicad_symbol_lib(version 20241209)(generator "kicad_symbol_editor")\n'+'\n'.join(lib(m,m) for m in mods)+')\n')
Path('sym-lib-table').write_text('(sym_lib_table (version 7)(lib (name "Obelisk")(type "KiCad")(uri "$'+'{KIPRJMOD}/Obelisk.kicad_sym")(options "")(descr "")))\n')
s=[f'''(kicad_sch(version 20250114)(generator "eeschema")(uuid "{root}")(paper "{"A3" if card else "A0"}")
(title_block(title "OBELISK VIII   /   Magnetic comparison memory")(rev "C")(company "DC   /   TQ2-L2-5V   /   through hole"))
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
        if not card and (n.startswith('NC') or n in ('TA','TB')):
            s.pop()
            s.append(f'(no_connect(at {xy(a,y+j)})(uuid "{uid("nc",ref,i)}"))')
            continue
        side='(justify right)' if d<0 else '(justify left)'
        s.append(f'(global_label "{n}"(shape bidirectional)(at {xy(a+2*d,y+j)} {180 if d<0 else 0}){fx(.92,False,side)}(uuid "{uid("label",ref,i)}"))')
    s.append(z+f'(instances(project "VIII"(path "/{root}"(reference "{ref}")(unit 1)))))')
if card:
    text(162,15,'VIII   /   ONE MAGNETIC CELL    •    POPULATE SEVEN IDENTICAL CARDS',2.2)
    for ref,x,y in [('K1',80,43),('U1',164,45),('U2',242,43),('U3',295,43),('J1',26,48),('J2',25,89),('J3',25,136),
                     ('Q1',75,84),('Q2',130,84)]:
        item(ref,x,y)
    for j in range(8):item("D"+str(1+j),171+39*(j%4),76+14*(j//4))
    for j in range(20):item('R'+str(j+1),65+54*(j%5),107+16*(j//5))
    for j in range(4):item('C'+str(j+1),65+54*j,174)
    text(145,194,'U1 gate pairs read both poles. U2 compares the two winding drops with the U3 reference.',1.6)
    text(145,205,'J1 data cable     /     J2 local star power     /     J3 differential probe access',1.5)
else:
    text(463,20,'VIII     /     NATIVE COMPARISON NETWORK     •     FIXED WIRING     •     REV C',3.2)
    for j in range(56):
        x=50+113*(j%8);y=62+55*(j//8)
        item('U'+str(j+1),x,y)
        item('C'+str(j+1),x+43,y)
    for j in range(12):item('J'+str(j+1),52+73*j,449)
    for j in range(15):
        x=42+60*j
        item('R'+str(j+1),x,492)
        item('C'+str(j+61),x,511)
    for j in range(5):item('R'+str(21+j),42+59*j,550)
    for j in range(9):
        item('R'+str(31+j),340+62*j,550)
        item('L'+str(j+1),340+62*j,575)
    item('C80',42,576)
    text(376,606,'J1–7   cell links    /    J8   logic power    /    J9   live mode strap    /    J10   data    /    J11   status    /    J12   probe',2.3)
    text(376,624,'See BUILD.md for pin directions, qualification conditions and reset. All unused logic inputs are tied.',2.1)
s.append('(sheet_instances(path "/"(page "1"))))')
Path('VIII.kicad_sch').write_text('\n'.join(s)+'\n')
