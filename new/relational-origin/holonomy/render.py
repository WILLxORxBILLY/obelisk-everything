"""Static argument and interactive replay. All panels use the same audited traces."""
from pentagon import *
from html import escape
from math import pi,cos,sin
def read(k):return json.load(open(k+'.json'))
names=['F'+str(i)for i in range(6)]+['M','X','Y']
d={k:read(k)for k in ['relay','pentagons','alternate','guard','unions','obstruction']}
E=d['relay']['E']
J=d['pentagons']['E']
pairs=[(z,next(w for w in J if w['step']==z['twin']))for z in J if z['bit']]
def act(z):return names[z['actor']]+' → '+names[z['destination']]
ink='#142e40';mut='#466676';xcol='#00796f';ycol='#bc421f';gold='#edaf32';paper='#fcfbf6';white='#ffffff'
s=[]
def T(x,y,t,size=18,col=ink,wt=400,anchor='start',font='DejaVu Sans'):
    s.append(f'<text x="{x}" y="{y}" fill="{col}" font-family="{font}" font-weight="{wt}" font-size="{size}" text-anchor="{anchor}">{escape(str(t))}</text>')
def rect(x,y,w,h,c,r=0):
    s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
def line(x,y,u,v,c=mut,w=2):
    s.append(f'<path d="M{x:.2f} {y:.2f}L{u:.2f} {v:.2f}" stroke="{c}" stroke-width="{w}" fill="none"/>')
def disc(x,y,r,c):s.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>')
def start(i,title,sub):
    s.clear();s.append(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1280 860" width="1280" height="860" role="img"><title>{escape(title)}</title>')
    rect(0,0,1280,860,paper);rect(0,0,1280,9,ink)
    T(48,51,'OBELISK     /     RELATIONAL ORIGIN      •      95—97',15,xcol,700)
    T(1230,51,'PLATE   0'+str(i)+'    /    E BANK',15,mut,700,'end')
    T(45,104,title,39,ink,700,font='DejaVu Serif');T(48,143,sub,19,mut)
def end(name,foot):
    line(48,802,1232,802,'#b6c7c9',1)
    T(48,835,foot,15,mut);s.append('</svg>')
    save('../evidence/holonomy-'+name+'.svg','\n'.join(s)+'\n')
grey='#d8e4e4'
def center(x,y,t,c=ink,fs=16):T(x,y,t,fs,c,700,'middle')
def pent(x,y,z):
    loop=z['loop']
    pts=[(x+88*sin(2*i*pi/5),y-88*cos(2*i*pi/5))for i in range(5)]
    for i,(a,b)in enumerate(pts):
        c,e=pts[(i+1)%5];line(a,b,c,e,ink,3)
        u,v=(a+c)/2,(b+e)/2
        for h in [-1,1]:line(u,v,u+(a-c)*.082+(e-b)*.055*h,v+(b-e)*.082+(a-c)*.055*h,ink,3)
    for i,(a,b)in enumerate(pts):
        j=loop[i]
        disc(a,b,21,ycol if j==6 else xcol if j==7 else ink);center(a,b+5,names[j],white)
    center(x,y+8,'h = '+('38'if loop[1]==2 else'89'))
start(1,'The sign can move onto a visible edge','Ten pairs agree on all comparisons. Each pair needs two different next acts. The strip follows the old 88-call order.')
rect(46,175,555,382,white,14)
T(70,213,'01    Orient the five factors',20,ink,700)
for i,x in enumerate([185,465]):pent(x,357,pairs[i][0])
center(322,502,'Negative product     ⇔     previous actor sees M',ink,17)
center(322,532,'Both readers M and F3 give that answer.',mut,16)
rect(619,175,612,382,white,14)
T(643,213,'02    Match the two occurrences',20,ink,700)
for x,t in zip([679,818,1002,1147],['− index','next hit','+ index','next hit']):center(x,250,t,mut,15)
for i,(a,b)in enumerate(pairs):
    y=280+28*i
    if i%2==0:rect(637,y-20,573,27,'#f1f5f4')
    for j,z in enumerate([a,b]):
        c=[ycol,xcol][j]
        center(679+323*j,y,z['step'],c);center(818+329*j,y,act(z),ink)
T(48,604,'03    Write the opposite bit on F3 — M using the existing marker',21,ink,700)
for n in range(88):
    f=next(f for f in E if f['stage']=='move'and f['n']==n)
    x=60+13.35*n
    rect(x-5,656,11,35,xcol if f['reply']else grey,2)
    if 'phase'in f:center(x,644,'−'if f['phase']else'+',ycol if f['phase']else xcol,14)
    if n%8==0:center(x,716,n,mut,14)
for x,c,t in [(54,xcol,'Positive edge'),(258,grey,'Silent edge')]:
    rect(x,751,19,19,c,3);T(x+29,767,t,17,ink,700)
T(483,767,'Signs above the strip mark only the twenty tests. Twelve extra hits close the lap.',17,mut)
end('sign','E   /   Reference indices omit marker writes. The signed marker returns after six excursions. Path labels are proof coordinates.')
start(2,'One extra cut defeats every fixed binary test','At E41 a single charged neighbor and an interacting pair have identical charge. The marker M and F3 both see X.')
rect(47,174,560,466,white,12);rect(625,174,605,466,white,12)
T(72,211,'01    The hidden exchange at E41',20,ink,700)
positions=[(92,460),(92,324),(164,299),(276,317),(460,317),(460,475),(276,475),(177,519),(538,406)]
for i,j in combinations(P,2):
    if hit(E[41]['H'][i],j):
        c=ink if i in (3,4,5,6)and j in (3,4,5,6)else '#9cb5bd'
        if j==8 and i in (0,1):
            x,y=positions[i];v=599 if i==0 else 199
            s.append(f'<path d="M{x} {y} C{x} {v} 535 {v} 538 406" stroke="{c}" stroke-width="1.7" fill="none"/>')
        else:line(*positions[i],*positions[j],c,3 if c==ink else 1.7)
for i,(x,y)in enumerate(positions):
    c=xcol if i in (3,6)else ycol if i in (4,5)else ink
    disc(x,y,20,c);center(x,y+5,names[i],white)
center(328,601,'F3 → X required      /      M → X also legal',ink,17)
T(651,211,'02    Group F4 and F5 together',20,ink,700)
for x,t in zip([699,851,1010,1154],['Root','Neighbors','Parity p','Charge q']):center(x,264,t,mut)
for y,r,n,p in [(317,'F3','F4',1),(368,'M','F4 + F5',0)]:
    rect(647,y-31,561,45,'#f0f6f5')
    for x,b,c in zip([699,851,1010,1154],[r,n,p,1],[xcol,ycol,ink,mut]):center(x,y,b,c,19)
T(651,423,'All 128 unions agree on charge for both tied pairs.',17,mut)
T(651,476,'03    Four layers suffice for every hit',20,ink,700)
for i,(t,w)in enumerate(zip('qpqp',[5,21,480,1051])):
    x=705+i*140
    if i<3:line(x,540,x+140,540,grey,4)
    disc(x,540,27,xcol if t=='q'else ink);center(x,548,t,white,24)
    center(x,599,str(w)+' labels',mut,15)
T(48,693,'Stable conflicts across the full two-bank experiment',20,ink,700)
for j,m in enumerate([m for m in d['unions']if max(m)=='1']):
    x=126+j*167;z=d['unions'][m]['stats'][-1][1]
    center(x,735,m,mut);center(x,777,z,ycol,25)
end('diamond','E41 counts the nine entry hits. Each reporter lists its answers on (p,q) = 00, 10, 01, 11. Bottom numbers count mixed ordered label pairs.')
d['incidence']={t:setup(t)[1]for t in 'EU'}
save('../holonomy.html',Path('atlas.in').read_text().replace('@@DATA@@',json.dumps(d,separators=(',',':'))))
