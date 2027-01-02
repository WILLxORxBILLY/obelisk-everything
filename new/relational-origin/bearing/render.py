"""Reproducible vector plates and a standalone linked atlas."""
from role import *
from html import escape
from math import pi,cos,sin
D0={s:json.load(open(s+'.json'))for s in ['untyped','orbit','twins','fork']}
for t,d in D.items():
    L,A,R,x,y,*_=prepare(t)
    D0.setdefault('old',{})[t]=[dict(c,h=row(A,(abs(c['x']),0)),g=row(A,(abs(c['y']),0)),k=R.index(c['k'])) for c in d['cuts']]
    for route in ('untyped','orbit','fork'):
        a=D0[route][t]
        for u in a['open']+a['work']:
            F=[(abs(i),0)for i in u.get('actors',a['actors'])+[u['x'],u['y']]]
            h=[row(F,v)for v in F]
            if 'gram'in u:assert u['gram']==h
            u['gram']=h
            u.update(src=u['actor'],dst=u['owner']+7)
            assert hit(h[u['src']],u['dst'])
            if u['at']>=0 and route!='orbit':
                m=72 if route=='untyped'else 65
                assert not parity(u['h'],m) and parity(u['g'],m)
    for p,q in D0['twins'][t].items():
        a=D0['untyped'][t]['work']
        assert a[int(p)]['gram']==a[q]['gram']and a[int(p)]['scalar']!=a[q]['scalar']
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
    T(48,51,'OBELISK     /     RELATIONAL ORIGIN      •      92—94',15,xcol,700)
    T(1230,51,'PLATE   0'+str(i)+'    /    E BANK',15,mut,700,'end')
    T(45,104,title,39,ink,700,font='DejaVu Serif');T(48,143,sub,19,mut)
def end(name,foot):
    line(48,802,1232,802,'#b6c7c9',1)
    T(48,835,foot,15,mut);s.append('</svg>')
    save('../evidence/bearing-'+name+'.svg','\n'.join(s)+'\n')
def rowdots(h,x,y,c):
    for i in P:
        disc(x+28*i,y,10,gold if i in (3,6)else '#dae4e7')
        disc(x+28*i,y,7,c if hit(h,i)else white)
def plots():
    old=D0['old']['E'];W=D0['untyped']['E']['work']
    start(1,'Seven collisions, one transported relationship','At each equal phase the original actor replies coincide. The changed actor and its partner now distinguish them.')
    diag=[(i,c)for i,c in enumerate(old)if c['r']==c['s']]
    for j,(n,c)in enumerate(diag):
        x=51+169*j;y=218
        w=next(u for u in W if u['at']==n)
        T(x,y-28,'CUT  '+str(n).zfill(2),16,mut,700)
        for i,h in enumerate((c['h'],c['g'],w['h'],w['g'])):
            for b in P:
                a=x+20*b;d=y+22*i+(22 if i>1 else 0)
                if i>1 and b in (3,6):rect(a-2,d-2,20,20,gold,3)
                rect(a,d,16,16,([ink,ink,xcol,ycol][i]if hit(h,b)else '#e1e8e9'),2)
        T(x,356,'0  /  1',18,xcol,700)
    T(48,399,'Top pair · Original X and Y rows   /   Lower pair · X in teal and Y in rust   /   Gold · Readers 3 and 6',17,mut)
    line(48,427,1232,427,'#c3cdce',1)
    T(48,469,'The same roles can require different next hits',28,ink,700)
    for j,k in enumerate([22,24]):
        u=W[k];x=48+607*j
        rect(x,492,576,222,'#eaf0f0',12)
        T(x+23,528,'STEP  '+str(k)+'    /    CLOSURE  '+('−'if u['scalar']else'+'),17,mut,700)
        T(x+25,580,'X',18,xcol,700);T(x+25,625,'Y',18,ycol,700)
        rowdots(u['h'],x+72,574,xcol);rowdots(u['g'],x+72,619,ycol)
        T(x+292,583,'Actor '+str(u['actor'])+' → X',29,ink,700)
        T(x+292,624,'Same nine grades',19,mut)
        T(x+24,684,'Signed occupants    '+str(u['x'])+'   /   '+str(u['y']),19,ink)
    T(49,766,'88 working cuts   •   78 unsigned classes   •   0 role conflicts   •   10 split classes requiring the relative sign',19,ink,700)
    end('roles','Rows are ordered for display. The decision rule ranges over all minimizing relabelings. Indexing starts at zero.')
    start(2,'What a silent offer restores','One return from the same cut, viewed on the ordered occupied and empty sites. Each line follows a site label.')
    for j,(n,k,col,desc) in enumerate([(2,1,xcol,'X   /   occupied pair'),(5,2,ycol,'Y   /   five empty sites')]):
        x=52+j*607
        T(x,202,desc,23,ink,700)
        for l,r in enumerate([0,k]):
            y=256+216*l
            T(x,y,('Effective calls only','Restore the original map')[l],17,mut,700)
            w=400/(n-1)
            for i in range(n):
                a=x+60+w*i;b=x+60+w*((i+r)%n)
                line(a,y+45,b,y+149,col if i< n-r else ycol if j==0 else xcol,4)
            for i in range(n):
                for d in [45,149]:
                    a=x+60+w*i
                    disc(a,y+d,17,ink);T(a,y+d+6,i,16,white,700,'middle')
            if l:T(x,688,str(k*(n-k))+' silent adjacent '+('swap'if n==2 else 'swaps'),19,col,700)
    rect(48,723,1182,54,ink,7)
    T(72,758,'88 hits + 7 silent offers = 95 calls',22,white,700)
    T(580,758,'Both returns restored at all 49 bases',21,white,400)
    end('maps','The 95-call repair is a specified word on the typed path. It cannot certify delivery of its own silent offers.')
plots()
save('../bearing.html',Path('atlas.in').read_text().replace('@@DATA@@',json.dumps(D0,separators=(',',':'))))
