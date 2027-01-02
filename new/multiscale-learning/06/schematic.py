"""Custom KiCad symbols with pin pairs aligned to the physical jig, A3."""
from design import *
from board import xy,uid
root=uid('VI')
def fx(height=1.15,hide=False,where=''):
    return f'(effects(font(size {height} {height}))'+ ('(hide yes)' if hide else '')+where+')'
def prop(n,v,x,y,h=False):
    return f'(property "{n}" "{v}" (at {xy(x,y)} 0){fx(1.17,h)})'
def rel(m):
    # pin number, side, Y offset in screen coordinates, function
    if m=='TQ':
        return [(i,dir,4*(j-2),t) for dir,col in [(-1,[(1,'A+'),(10,'B+'),(2,'NC'),(3,'COM'),(4,'NO')]),(1,[(5,'A-'),(6,'B-'),(9,'NC'),(8,'COM'),(7,'NO')])] for j,(i,t) in enumerate(col)]
    if m.startswith('H'):
        a,b=map(int,m[1:].split('_'))
        return [(a*j+i+1,2*i-1,4*j-2*(b-1),'~') for j in range(b) for i in range(a)]
    return [(1,-1,0,'K' if m in ('LED','DIO') else '~'),(2,1,0,'A' if m in ('LED','DIO') else '~')]
def width(m):return 8 if m=='TQ' else 4 if m.startswith('H') else 3
def lib(m,name):
    pins=rel(m)
    a=width(m);b=max(p[2] for p in pins)+1.5
    s=f'(symbol "{name}"(pin_names(offset 0.8))(exclude_from_sim no)(in_bom yes)(on_board yes)'
    ref='J' if m.startswith('H') else {'TQ':'K','DIO':'D','RES':'R','LED':'L','TVS':'Z'}[m]
    s+=prop('Reference',ref,0,b+1.5)+prop('Value',m,0,-b-1.5)
    s+=f'(symbol "{m}_0_1"(rectangle(start {xy(-a,b)})(end {xy(a,-b)})(stroke(width 0.254)(type default))(fill(type background))))'
    s+=f'(symbol "{m}_1_1"'
    for num,d,y,t in pins:
        s+=f'(pin passive line(at {xy(d*(a+3),-y)} {180 if d>0 else 0})(length 3.81)(name "{t}" {fx()})(number "{num}" {fx(1)}))'
    return s+'))'
mods=sorted({p['model'] for p in parts.values()})
Path('Obelisk.kicad_sym').write_text('(kicad_symbol_lib(version 20241209)(generator "kicad_symbol_editor")\n'+'\n'.join(lib(m,m) for m in mods)+')\n')
Path('sym-lib-table').write_text('(sym_lib_table (version 7)(lib (name "Obelisk")(type "KiCad")(uri "$'+'{KIPRJMOD}/Obelisk.kicad_sym")(options "")(descr "")))\n')
s=[f'''(kicad_sch(version 20250114)(generator "eeschema")(uuid "{root}")(paper "A3")
(title_block(title "OBELISK VI   /   Magnetic comparison memory")(rev "A")(company "DC   /   TQ2-L2-5V   /   through hole"))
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
        s.append(f'(global_label "{n}"(shape bidirectional)(at {xy(a+2*d,y+j)} {180 if d<0 else 0}){fx(1.05,False,side)}(uuid "{uid("label",ref,i)}"))')
    s.append(z+f'(instances(project "VI"(path "/{root}"(reference "{ref}")(unit 1)))))')
for j,t in enumerate(['N   /   CONTROL PRODUCT','D   /   UPDATED TARGET','R   /   RETURNED TARGET']):
    x=60+105*j
    text(x,14,t,2.3)
    item('K'+str(j+1),x,32)
    item('J'+str(j+2),x,55)
    for m in range(2):
        a=x+(-25 if m==0 else 25)
        for y,p in [(55,'Z'),(68,'R'),(79,'L'),(90,'D')]:
            item(p+str(2*j+m+1),a,y)
    text(x,100,'Contact 0 routes straight. Contact 1 crosses the two lines.',1.2)
text(165,109,'INPUTS     /     J1 pin 1 positive     •     J5, J6, J7 select 0 on pins 1–2 or 1 on pins 2–3     •     J8 forces one winding for test',1.75)
for i,x in [(1,28),(5,80),(6,132),(7,184),(8,255)]:item('J'+str(i),x,127)
text(165,147,'COMMAND BANKS     /     Fit exactly five horizontal shunts on one bank. Remove J8 shunts first. Never patch under power.',1.75)
for i in range(7):item('J'+str(9+i),27+46*i,165)
for j,t in enumerate([
    'Each bank bridges 1–2, 3–4, 5–6, 7–8 and 9–10. SP1 and SP2 are isolated parks.',
    'J2 to J4 select winding order. A links 1–3 and 2–4. B links 3–5 and 4–6.',
    'Relay coils are 1+ to 5− and 10+ to 6−. Verify the actual relay orientation and calibrate before use.',
    'Z1–Z6 are bidirectional TVS parts. K denotes the cathode on each LED and protection diode.',
    'LOAD stores x AND y. UPDATE writes n XOR t. RETURN writes n XOR d. PARITY reads n XOR d XOR r.',
    'Use only an isolated, current-limited low-voltage pulse source. See BUILD.md for ratings and tests.']):
    text(101,187+j*6,t,1.4)
s.append('(sheet_instances(path "/"(page "1"))))')
Path('VI.kicad_sch').write_text('\n'.join(s)+'\n')
