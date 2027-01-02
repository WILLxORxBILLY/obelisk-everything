from pathlib import Path
import json,runpy
d=runpy.run_path('protocol.py');sq=runpy.run_path('square.py')
navy='#102f42';teal='#087968';orange='#a43c23';dim='#446073';cream='#fcfbf6'
s=[f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1100 718" role="img" aria-label="Five-state controller with a hostile recurrent visit trace and the two exact timing bounds"><rect width="1100" height="718" fill="{cream}"/>']
def txt(x,y,t,n=17,c=navy,align="start",id=""):
    s.append(f'<text x="{x}" y="{y}" font-family="Arial,sans-serif" font-size="{n}" fill="{c}" text-anchor="{align}" id="{id or "txt"+str(len(s))}">{t}</text>')
def path(a,b,c=dim,w=1):s.append(f'<path d="M{a[0]} {a[1]} L{b[0]} {b[1]}" stroke="{c}" stroke-width="{w}"/>')
def rect(x,y,w,h,c,r=5,id=""):
    s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}" id="{id or "box"+str(len(s))}"/>')
txt(40,41,'OBELISK    /    CORRESPONDENCES 31      •      ACQUISITION',15,teal)
txt(40,88,'A decision without a visit schedule',40)
txt(40,123,'Each returning actor turns one probe. The receiver sees a miss (M) or a positive hit (L or H).',19,dim)
path((40,145),(1060,145),'#c1cfcf')
txt(40,182,'01    CONTROLLER',16,teal)
txt(615,182,'02    EXACT WORST DELAY',16,teal)
for x,t in zip([90,204,330,415,500],['State','Probes','L','H','M']):txt(x,216,t,16,dim,'middle')
for j,(a,b,nxt) in enumerate(d['pol']):
    y=229+j*46
    rect(40,y,520,40,'#dfeae7' if j%2==0 else '#edf1ef',5,'row'+str(j))
    txt(90,y+26,j,18,navy,'middle')
    txt(204,y+26,f'{a} , {b}',17,navy,'middle')
    for x,u in zip([330,415,500],nxt):
        txt(x,y+26,'wait' if u==j else 'bit '+str(u-5)if u>4 else '→ '+str(u),17,teal if u>4 else orange if u==j else navy,'middle')
for y in [0,5,10,15,20]:
    path((656,432-y*10.6),(1050,432-y*10.6),'#d4dddd')
    txt(640,437-y*10.6,y,14,dim,'end')
for w in range(3,11):
    x=664+(w-3)*54
    txt(x,455,w,14,dim,'middle')
    for a,b,c in [(1,0,teal),(2,-1,orange)]:
        y=432-10.6*(a*w+b)
        if w>3:path((x-54,y+10.6*a),(x,y),c,2.5)
        s.append(f'<circle cx="{x}" cy="{y}" r="4" fill="{c}"/>')
txt(748,247,'Untimed   2W − 1',17,orange)
txt(870,374,'Timed   W',17,teal)
txt(654,483,'W  /  sliding window containing every actor',15,dim)
path((40,504),(1060,504),'#c1cfcf')
txt(40,539,'03    A TIGHT TRACE    /    FRAME 13    •    W = 5',16,teal,id='traceTitle')
seq=[58,58,58,43,37,58,58,58,43]
j=0
for i,p in enumerate(seq):
    x=40+i*114
    a,b,v=d['pol'][j]; t=d['symbol'](a,b,p);k=v[t]
    rect(x,557,104,83,teal if k!=j else navy,6,'cell'+str(i))
    txt(x+52,588,f'{p}   {"LHM"[t]}',19,'white','middle','p'+str(i))
    txt(x+52,620,f'{j} → '+(str(k)if k<5 else 'bit 0'),15,'#fae3ae','middle','s'+str(i))
    j=k
txt(40,674,'Actor numbers are hidden. Only the three highlighted transitions reduce the live set.',17,navy,id='note')
txt(40,699,'The deterministic upper bound needs recurrence. It cannot authenticate the physical carrier.',15,dim)
svg='\n'.join(s+['</svg>'])
Path('Plate.svg').write_text(svg+'\n')
inp=[d['frames'],d['pol'],d['T'],sq['worlds'],sq['D']]
Path('Atlas.html').write_text(Path('atlas.in').read_text().replace('@@SVG@@',svg).replace('@@DATA@@',json.dumps(inp,separators=(',',':'))))
