import runpy,json
from pathlib import Path
g=runpy.run_path('frame.py')
F=g['check']()
navy='#112f42'; teal='#037468';clay='#ac432c';dim='#425e6d';ivory='#faf9f4'
s=[f'<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Turn sweep and exact frame partition" viewBox="0 0 1140 765"><rect width="1140" height="765" fill="{ivory}"/>']
def tx(x,y,msg,sz=17,c=navy,i='',a='start'):
    s.append(f'<text x="{x}" y="{y}" font-family="Arial,sans-serif" font-size="{sz}" fill="{c}" text-anchor="{a}"'+(f' id="{i}"' if i else '')+f'>{msg}</text>')
def box(x,y,w,h,c,r=6):s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{r}"/>')
def line(x,y,t,u,c='#c4d2d3',w=1):s.append(f'<path d="M{x} {y}L{t} {u}" stroke="{c}" stroke-width="{w}"/>')
tx(42,41,'OBELISK    /    CORRESPONDENCES 30                                      F8    ×    F18    ×    F9',15,teal)
tx(40,90,'One probe visits the frame and comes back',40)
tx(42,122,'Binary profile model   •   three stationary actors   •   two comparisons   •   one retained bit',19,dim)
line(42,145,1095,145)
tx(42,180,'01    ORDERED PASS',16,teal)
tx(1094,180,'Frame 00    /    order 123',17,dim,'label','end')
for i,name in enumerate(['PREPARE','TURN 1','TURN 2','TURN 3','RESTORE']):
    x=42+i*215
    if i:tx(x-16,272,'→',22,dim,a='middle')
    box(x,205,182,117,navy if i!=3 else teal)
    tx(x+14,231,name,14,'#c1e3dc','name'+str(i))
    tx(x+14,271,['13','13','13','41','13'][i],34,'white','num'+str(i))
    tx(x+14,302,['001101','001101','001101','101001','001101'][i],18,'#f0ce8c','bin'+str(i))
    tx(x,351,['fixed probe','actor 9   ·   silent','actor 18   ·   silent','actor 36   ·   add','repeat sweep'][i],16,dim,'actor'+str(i))
tx(42,399,'02    READ BEFORE RESTORING',16,teal)
for i,(label,v) in enumerate(zip(['e  =  B(13, z)','h  =  B(51, z)','tag  =  e AND h'],['1','1','1'])):
    x=42+i*252
    box(x,415,235,58,'#e1ebe8')
    tx(x+13,450,label,18)
    tx(x+208,453,v,28,teal,'bit'+str(i),'middle')
tx(813,435,'Repaired directions',16,dim)
tx(813,467,'0   1   0   →   0   1   2',23,navy,'color')
line(42,501,1095,501)
tx(42,534,'03    THE 28 UNORDERED FRAMES',16,teal)
tx(1095,534,'tile = frame index above, e h below',15,dim,a='end')
for j,r in enumerate(F):
    x=42+j%14*76;y=551+(j//14)*66
    e,h=g['echo'](r['profiles'])
    s.append(f'<g id="f{j}">')
    box(x,y,65,57,teal if e*h else clay if e else '#dae4e7')
    c='white' if e else navy
    tx(x+32,y+23,f'{j:02}',18,c,a='middle')
    tx(x+32,y+45,f'{e}  {h}',14,c,a='middle')
    s.append('</g>')
s.append('<rect id="select" x="39" y="548" width="71" height="63" rx="9" stroke="#122d40" fill="none" stroke-width="2" pointer-events="none"/>')
for x,c,msg in [(42,teal,'4 positive tags'),(259,clay,'8 harmless extra ones in e'),(578,'#dae4e7','16 silent e readings')]:
    box(x,701,18,18,c,4);tx(x+26,716,msg,16)
tx(42,745,'Output equality holds at all 84 incidences. The sweep does not authenticate the physical carrier.',16,dim)
svg='\n'.join(s+['</svg>'])
Path('Plate.svg').write_text(svg+'\n')
Path('Atlas.html').write_text(Path('atlas.in').read_text().replace('@@SVG@@',svg).replace('@@DATA@@',json.dumps(F,separators=(',',':'))))
