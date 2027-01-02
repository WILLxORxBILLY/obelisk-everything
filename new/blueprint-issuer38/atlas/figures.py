from pathlib import Path
from html import escape
import sys,xml.etree.ElementTree as ET
out=Path(__file__).resolve().parent
ink='#103647';muted='#455d6a';green='#006959';rust='#9e4324';sea='#d5eee5';sand='#fae7d4'
def write(x,y,t,size=23,color=ink,w=450,a='start',f='DejaVu Sans'):
    buf.append(f'<text x="{x}" y="{y}" text-anchor="{a}" font-family="{f}, sans-serif" fill="{color}" font-weight="{w}" font-size="{size}">{escape(str(t))}</text>')
def box(x,y,w,h,c):
    buf.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="8"/>')
def frame(n,t,d):
    global buf
    buf=[f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1240 880" role="img"><title>{escape(t)}</title><desc>{escape(d)}</desc>']
    box(0,0,1240,880,'#f7f8f3')
    write(56,58,'OBELISK    /    BLUEPRINT 38      +      PLATE 0'+str(n),18,green,700)
    write(56,127,t,46,ink,500,f='DejaVu Serif')
    write(56,172,d,21,muted)
def finish(f,txt):
    box(50,763,1140,82,ink)
    for j,line in enumerate(txt):write(71,796+27*j,line,20,'#edfff5',550)
    s='\n'.join(buf+['</svg>'])+'\n';ET.fromstring(s)
    t=out/(f+'.svg')
    if '--write' in sys.argv:t.write_text(s)
    assert t.read_text()==s
frame(1,'One effective address, two live grades','After a granted opening at head 1, compare each resident against the seven held heads.')
for x,label in [(60,'E   /   U'),(305,'HEAD HITS ON THE SERVED BLOCK'),(912,'OWNER MASK')]:write(x,230,label,17,muted,700)
for j,(k,l,row,val) in enumerate([('1   /   14','Launch','1111111','0000000'),('3   /   5','Phase A','1000000','1000000'),('7   /   43','Phase B','1100000','1000000'),('3   /   5','Phase A','1000000','1000000')]):
    y=254+101*j
    write(60,y+30,k,26,ink,650);write(60,y+61,l,20,muted)
    for i,h in enumerate(row):
        x=303+i*80;box(x,y,69,73,sea if h=='1' else '#e6eaeb');write(x+34,y+48,h,31,green if h=='1' else muted,600,'middle')
    write(910,y+47,val,30,rust,650,f='DejaVu Sans Mono')
write(58,698,'Owner at i   =   hit at i   ×   (1 − hit at predecessor)',27,green,600)
write(58,734,'The held neighbour tag is 4 on E and 46 on U. A positive turn by it exchanges the two phases.',20)
finish('orbit',['The station persists even though the resident changes. The signed period is four.','No address choice remains among effective turns. Another occurrence is still a separate premise.'])
frame(2,'A wire changes what can be forced','First three names share. Name 4 is the first outsider. Each row shows one current configuration.')
for j,t in enumerate(['STATE','OWNERS','OUTPUT WIRES','EFFECTIVE','ROOT q']):write([58,339,573,875,1083][j],235,t,17,muted,700)
for j,(state,o,r,h,q) in enumerate([('Launch','0000000','000000','1',1),('After 1','1000000','100000','2',0),('After 2','0100000','010000','3',0),('After 3','0010000','001000','4',0),('After 4 • split','0011000','001000','none',0),('All share • after 7','0000001','000000','none',1)]):
    y=257+j*72;box(50,y,1140,63,[sand,sea][j-4] if j>=4 else '#e5ebec')
    for x,t in zip([68,338,574,883,1100],[state,o,r,h,q]):write(x,y+40,t,23,ink,550,f='DejaVu Sans Mono' if x in (338,574) else 'DejaVu Sans')
write(56,729,'A marked receiver with a live input blocks forwarding. Only settled states support the one-bit read.',20)
finish('path',['Static path     1 → 2 → 3 → 4 → 5 → 6 → 7      •      six binary-valued profile links','Remove inhibition and 673 of the 877 layouts admit a further positive turn after the first split.'])
frame(3,'What the compiler supplies','The two new laws start with the same seven heads. Their extra access differs.')
for x,t in [(60,'SHARED PREPARATION'),(462,'LOCAL POSITIVE CYCLE'),(850,'DIRECTED DETECTOR')]:write(x,232,t,17,muted,700)
for j,col in enumerate([[('E or U roots','8 installed profiles'),('Native closure','120 charged grades'),('Clique and turns','7 station heads'),('Core repair','p and q recover owner')],[('One extra value','next tag at each site'),('Owner test','p = 1 and q = 0'),('Turn by next tag','all others idle'),('Served record','agrees on every split')],[('Six directed links','two values per link'),('Suppress relay','owner plus live input'),('At most 7 changes','then every offer idle'),('At settlement','root q decides sharing')]]):
    for i,(h,k) in enumerate(col):
        x=52+388*j;y=258+i*122
        box(x,y,352,91,['#e4eaeb',sand,sea][j])
        write(x+16,y+35,h,22,ink,680);write(x+16,y+67,k,19,muted)
        if i<3:write(x+169,y+115,'↓',22,ink)
finish('access',['Profile terms are native. The installation must bind each name to its current resident.','An author supplies the finite experiment. No mechanism here issues its own next instruction.'])
