"""Vector plate of the actual rest-frame planes, orthographically projected."""
import math as m
from pathlib import Path
from itertools import product
A=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1500 620" width="1500" height="620" role="img" aria-labelledby="title desc">','<title id="title">Five rest planes of four observers</title>','<desc id="desc">Each sphere is a unit sphere of directions seen by the first named observer. Two directions toward the other two observers define a great circle. Dotted curves are behind the visible hemisphere.</desc>']
def use(s): A.append(s)
ink='#133344'; mute='#476273'; green='#017A6B'; red='#B54816'; violet='#7050AD'
def label(x,y,t,sz=21,col=ink,anchor='start',w=400):
    use(f'<text x="{x}" y="{y}" text-anchor="{anchor}" font-family="Arial, sans-serif" font-size="{sz}" fill="{col}" font-weight="{w}">{t}</text>')
def circle(pt,r,fill,edge='none',w=1):
    use(f'<circle cx="{pt[0]}" cy="{pt[1]}" r="{r}" fill="{fill}" stroke="{edge}" stroke-width="{w}"/>')
def curve(points,color,width=1,opacity=1,dash='none'):
    pts=' '.join(f'{q[0]:.4f},{q[1]:.4f}' for q in points)
    use(f'<polyline points="{pts}" fill="none" stroke="{color}" stroke-width="{width}" opacity="{opacity}" stroke-dasharray="{dash}" stroke-linecap="round"/>')
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mix(a,b,t,s):return tuple(t*x+s*y for x,y in zip(a,b))
def vec(i,j):
    u,v=V[i],V[j]
    return tuple((y-7*x/3)/m.sqrt(24) for x,y in zip(u,v))
V=[v for v in product([1,-1],repeat=3) if m.prod(v)==1]
basis=[(1,0,0),(0,1,0),(0,0,1)]
def proj(X):
    x,y,z=X
    u,v=.59,-.26
    t=m.sin(u)*x+m.cos(u)*z
    return (cx+116*(m.cos(u)*x-m.sin(u)*z),cy-116*(m.cos(v)*y-m.sin(v)*t),m.sin(v)*y+m.cos(v)*t)
def great(a,b,col,width):
    pts=[proj(mix(a,b,m.cos(t*m.tau/1024),m.sin(t*m.tau/1024))) for t in range(1025)]
    start=0
    for i in range(1,len(pts)):
        if i==1024 or (pts[start][2]<0)!=(pts[i][2]<0):
            back=pts[start][2]<0
            curve(pts[start:i+1],col,width,.43 if back else .96,'5 6' if back else 'none')
            start=i
use('<rect width="1500" height="620" fill="#F8FAF9"/>')
label(47,50,'OBELISK     /     GRAVITY                                             01       OBSERVER GEOMETRY',17,green,w=700)
label(45,107,'The Five-Circle Theorem',43,w=700)
label(47,146,'Each sphere shows unit directions in the first observer’s rest frame. The two marked directions define the scan.',23,mute)
for r,word in enumerate(['ABC','ABD','BAC','CAD','DAB']):
    cx=151+299*r;cy=334
    i,j,k=['ABCD'.index(t) for t in word]
    x,z=vec(i,j),vec(i,k)
    y=mix(z,x,6/m.sqrt(11),-5/m.sqrt(11))
    assert abs(dot(x,z)-5/6)<1e-12 and abs(dot(x,y))<1e-12 and abs(dot(y,y)-1)<1e-12
    circle((cx,cy),116,'#E9F1F2','#92A8AD',1.2)
    for u in range(3):great(basis[u],basis[(u+1)%3],'#ACBFC3',1.2)
    great(x,y,green,4)
    for v,c,s in [(x,red,'●'),(z,violet,'◆')]:
        p=proj(v)
        curve([(cx,cy),p],c,2.7,1,'5 4' if p[2]<0 else 'none')
        if s=='●':circle(p,7,c,'white',1.7)
        else:use(f'<rect x="{p[0]-6}" y="{p[1]-6}" width="12" height="12" transform="rotate(45 {p[0]} {p[1]})" fill="{c}" stroke="white" stroke-width="1.5"/>')
    circle((cx,cy),3.2,ink)
    label(cx,197,word,23,ink,'middle',700)
    label(cx-54,498,word[0]+' → '+word[1],21,red,'middle',700)
    label(cx+54,498,word[0]+' → '+word[2],21,violet,'middle',700)
curve([(46,530),(1452,530)],'#B5C7C9',1)
label(47,566,'Solid arcs face the viewer. Dashed arcs lie behind the sphere. The axes use rotation-free boosts from a common frame.',20,mute)
label(47,596,'The direction A → B occurs twice. Ten directional readings therefore supply nine independent components.',20,ink)
use('</svg>')
Path('Five-circles.svg').write_text(''.join(A))
