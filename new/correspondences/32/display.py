from pathlib import Path
import json,runpy
d=runpy.run_path('trace.py')
seq=d['trace'](22)[0][:132]
out=[]
def add(s):out.append(s)
navy='#102d40';ink='#19354c';white='#ffffff';gray='#526879';teal='#00796a';gold='#bc5619';lilac='#5c57ab'
def text(x,y,s,n=16,c=ink,b=400,anchor='start'):
    add(f'<text x="{x}" y="{y}" font-size="{n}" font-weight="{b}" fill="{c}" text-anchor="{anchor}">{s}</text>')
def rect(x,y,w,h,c,r=0):
    add(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
def line(x,y,a,b,c=gray,w=1):
    add(f'<path d="M{x} {y}L{a} {b}" stroke="{c}" stroke-width="{w}"/>')
add('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 815" font-family="DejaVu Sans,Arial,sans-serif" role="img" aria-label="132-write maximal first lap, captured dual rail observations and work per output">')
rect(0,0,1200,815,'#f6f6f0');rect(0,0,1200,134,navy)
text(44,38,'OBELISK   /   CORRESPONDENCES 32                                        DIRECTED CAPTURE     •     FRAME 22',16,'#98e1d0',600)
text(44,82,'One load, four reads, one release',39,white,600)
text(44,111,'A worst first lap  ·  132 productive writes  ·  3 ports  ·  9 receiving lanes  ·  no fair edge selection',18,'#e2ebed')
text(44,174,'01    Every mark represents a committed write',21,ink,600)
X=lambda t:160+7.47*t
y=[233,268,303,345,380,415,457,492,527]
colors=[lilac,teal,gold]
for j,v in enumerate(y):
    text(45,v+5,f'P{1+j//3}   /   {j%3}',15,ink)
    line(146,v,1146,v,'#ced6d5')
text(44,204,'Station',15,ink)
for i in range(0,133,12):
    text(X(i),561,i,13,gray,400,'middle')
    line(X(i),216,X(i),538,'#e0e4df')
active={};port=0
for t,c in enumerate(seq):
    if c in d['alphabet']:
        j,k=divmod(d['alphabet'].index(c),3);v=y[j]
        if k==1:
            if j not in active:active[j]=t
            else:
                left=active.pop(j)
                rect(X(left)+6,v-10,X(t)-X(left)-6,20,'#b9e7d6'if j%3==0 else '#e1e8e2')
        rect(X(t)+1,v-7,5,14,colors[k],2)
    else:
        rect(X(t)+1,191,5,14,ink,1)
        if c in 'LH':
            v=y[3*port]
            line(X(t)+3,207,X(t)+3,v-10,teal)
            text(X(t)+4,187,int(c=='H'),13,teal,700,'middle')
        if c=='E':
            port+=1
            line(X(t+1),190,X(t+1),542,navy,1.6)
for t,c in enumerate(seq):
    if c in 'LH':
        v=y[3*seq[:t].count('E')]
        rect(X(t)+1,v-4,5,8,navy,1)
for x,c,name in [(48,lilac,'Gate'),(170,teal,'Source turn'),(360,gold,'Flag'),(480,ink,'Controller'),(675,'#b9e7d6','Selected hold'),(905,'#e1e8e2','Discarded hold')]:
    rect(x,582,16,16,c,3);text(x+24,596,name)
rect(34,625,1132,158,white,12)
text(54,658,'02    Cumulative writes to publication k',20,ink,600)
for i,(k,v,c)in enumerate([('Minimum','84k − 3',teal),('Cleared laps','84k',lilac),('Maximum','84k + 48',gold)]):
    x=54+212*i;text(x,696,k,15,gray);text(x,737,v,26,c,600)
line(690,649,690,759,'#c9d2d7')
text(716,665,'The binding boundary',19,ink,600)
text(716,698,'One stable grade feeds both rail pairs.',16)
text(716,724,'A spare with the same action produces',16)
text(716,750,'the identical record.',16)
add('</svg>')
svg='\n'.join(out)+'\n'
Path('Plate.svg').write_text(svg)
data=[[d['frames'][k],d['T'][k],*[d['trace'](k,m,2,r)[0]for m in ('full','fast')for r in (False,True)]]for k in range(28)]
Path('Atlas.html').write_text(Path('atlas.in').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))).replace('__PLATE__',svg))
