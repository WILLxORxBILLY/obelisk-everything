from pathlib import Path
import json,sys
def save(path,data):
    if '--write' in sys.argv:Path(path).write_text(data)
    assert Path(path).read_text()==data
navy='#112e44';blue='#266486';green='#007568';rust='#a33e28';mist='#e2ecee'
def txt(x,y,t,size=19,c=navy,b=400):
    a.append(f'<text x="{x}" y="{y}" fill="{c}" font-size="{size}" font-weight="{b}" font-family="DejaVu Sans,sans-serif">{t}</text>')
def box(x,y,w,h,c=mist):
    a.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="9" fill="{c}"/>')
def edge(x,y,u,v,c=blue):
    a.append(f'<path d="M{x} {y}L{u} {v}" stroke="{c}" stroke-width="5"/>')
def node(x,y,name,c=navy):
    a.append(f'<circle cx="{x}" cy="{y}" r="26" fill="{c}"/>')
    txt(x-8,y+8,name,22,'white',700)
def start(n,title):
    a.clear();a.append(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1060 610" role="img" aria-label="{title}">')
    box(0,0,1060,610,'#faf9f3')
    txt(38,43,'OBELISK     /     CORRESPONDENCES 15                                         PLATE   '+n,18,green,700)
    txt(37,99,title,34,navy,700)
def end(name):save(name+'.svg','\n'.join(a+['</svg>']))
a=[]
start('01','When does a changed edge force contact?')
for j in range(3):
    x=37+333*j;box(x,132,310,279)
    txt(x+20,169,['Armed','Directed hit','Same Gram, rival'][j],21,navy,700)
    edge(x+151,217,x+75,323);edge(x+151,217,x+226,323)
    c=[navy,green,rust][j]
    if j:edge(x+75,323,x+226,323,c)
    node(x+151,217,'A');node(x+75,323,'X',c if j==1 else navy);node(x+226,323,'J',c if j==2 else navy)
    txt(x+21,390,['J has X’s grade','A writes X','A writes J'][j],19,c,700)
txt(39,460,'No hold',21,rust,700);txt(260,460,'A new incidence is visible. Its direction can still be ambiguous.')
txt(39,504,'Hold J',21,blue,700);txt(260,504,'The first change of X requires A. An earlier rewrite of A can intervene.')
txt(39,548,'Hold J and A',21,green,700);txt(260,548,'The first X write uses both entry versions. Monotonicity excludes repeats.')
txt(39,590,'Lines show positive comparisons. The six remaining roles are orthogonal to this triple.',16,blue)
end('triangle')
start('02','One decision, three different boundaries')
for j,(name,body,ans) in enumerate([
('Gram change','Elementary write, either direction','2 linear bits'),
('Occupied use','Reversible nine-role preparation','1 held role'),
('Entry versions','Same original actor and target','2 held roles'),
('Joint receipt','Four once-used legs, one bad report','9 mixed bits'),
('Physical handoff','Equal signed stranger or late release','still open')]):
    y=133+j*73;box(37,y,984,62)
    txt(56,y+39,name,20,navy,700);txt(320,y+39,body,18);txt(812,y+39,ans,20,green if j<4 else rust,700)
txt(39,543,'Core collision → minimum repair → continuation test → native expression',22,green,700)
txt(39,582,'These are conditional alternatives. No count of value observations establishes working custody.',17,blue)
end('map')
start('03','Nine reports can protect one joint answer')
txt(38,150,'Four working legs each appear once. A split is an arbitrary partition of those four uses.')
for i,name in enumerate(['Split pair','Error bit 0','Error bit 1']):
    txt(39,234+74*i,name,20,navy,700)
    for j in range(9):
        v=['01','02','03','12','13','23','–','–','–'][j] if not i else str(([0,75,385][i]>>j)&1)
        x=223+j*89
        c=green if v=='1' else navy if not i and j<6 else mist
        box(x,197+74*i,72,54,c);txt(x+23,232+74*i,v,20,navy if c==mist else 'white',700)
txt(38,448,'XOR down each column. Accept exactly when at most one reported bit is set.',21,green,700)
txt(38,497,'60 clean inputs     /     600 single-error cases including none     /     distance to rejection ≥ 3',18)
txt(38,550,'A common failed sensor upstream of several reports is outside this fault promise.',19,rust)
end('receipt')
data=Path('atlas.in').read_text().replace('WINDOWS_JSON',Path('windows.json').read_text())
for f in ['map','triangle','receipt']:data=data.replace('PLATE_'+f,Path(f+'.svg').read_text())
save('atlas.html',data)
print('PASS plates and embedded data')
