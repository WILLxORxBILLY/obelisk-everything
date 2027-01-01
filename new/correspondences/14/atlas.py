import sys,os
from pathlib import Path
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from joint import *
def save(name,text):
    if '--write' in sys.argv:Path(name).write_text(text)
    assert Path(name).read_text()==text
navy='#102f44';slate='#486277';green='#007c72';red='#ad4624';mist='#e6eef0'
def text(x,y,s,size=21,c=navy,w=400):
    a.append(f'<text x="{x}" y="{y}" fill="{c}" font-family="DejaVu Sans,sans-serif" font-weight="{w}" font-size="{size}">{s}</text>')
def box(x,y,w,h,c=mist):
    a.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="9" fill="{c}"/>')
def start(n,title):
    a.clear();a.append(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1100 638" role="img" aria-label="{title}">')
    box(0,0,1100,638,'#fbfaf5')
    text(44,49,'OBELISK     /     CORRESPONDENCES 14                                         PLATE   '+n,18,green,700)
    text(42,105,title,37,navy,700)
def end(name):save(name+'.svg','\n'.join(a+['</svg>']))
a=[]
start('01','What can replace a terminal child?')
text(44,148,'Exact retained sign bits at a stop. The reverse index is independently protected.',21,slate)
for j,name in enumerate(['Extra births','Protected bits','Vulnerable bits','Occupied roles']):
    text(43,215+66*j,name,22,navy,700)
    for k,y in enumerate([range(8),*bits,range(9,17)][j]):
        x=289+96*k
        c=mist if j in (0,3) else green if y>=2 else red
        box(x,178+j*66,85,53,c)
        text(x+29,214+j*66,str(y),25,navy if c==mist else 'white',700)
text(44,480,'Keeping current actors indispensable',26,green,700)
text(44,523,'Two bits suffice with two children if protected, three if vulnerable.',22)
text(44,559,'Every red optimum admits a signed bypass for some hit, even with only X writable.',21,red)
text(44,601,'44 routes    /    59 prefixes at grade 128    /    59 × 4 = 236 protected states at two bits',19,slate)
end('front')
start('02','What a retained witness must connect')
for j,(name,words,out) in enumerate([
('01    Custody','Origin 71–73    /    joint footprint + exclusive seam','real label'),
('02    Ancestry','Pusey §12    /    fork before change + odd path count','sign contrast'),
('03    Recovery','13 → 14    /    separate every allowed fault pair','local repair'),
('04    Rollback','81b50c1b    /    grade + disjoint predecessor blocks','reverse label'),
('05    Passage','Origin 75    /    lifted columns + signed reachability','actor needed')]):
    y=138+70*j
    box(42,y,1014,60,mist);text(55,y+38,name,20,navy,700)
    text(259,y+38,words,19,slate);text(863,y+38,out,20,green,700)
text(44,533,'First A hit on the seven-child E panel',24,red,700)
text(44,575,'Slot 14 acts, then slot 4 acts. The result equals XA without touching current A.',21)
text(44,608,'A correct signed endpoint does not certify the encounter. The refusal needs a receipt too.',19,slate)
end('wires')
D=dict(p=json.load(open('panels.json')),routes=language(),code=compile0()[1])
save('atlas.html',Path('atlas.in').read_text().replace('WIRES_HERE',Path('wires.svg').read_text()).replace('FRONT_HERE',Path('front.svg').read_text()).replace('DATA_HERE',json.dumps(D,separators=(',',':'))))
print('PASS atlas data')
