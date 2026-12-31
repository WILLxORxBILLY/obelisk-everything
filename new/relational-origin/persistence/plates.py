"""Two offline teaching plates. All examples checked against the live relation."""
from pathlib import Path
from html import escape
import shutil
from playwright.sync_api import sync_playwright
from join import make,split,column
from histogram import retest
from control import act,inc

ink='#142f3c';teal='#00685c';muted='#49616a';line='#c5d2ce';paper='#fffefa'
bg='#f4f2eb';red='#9d3d24';mint='#dff0e8';peach='#fae5d5'
g=[]
def label(x,y,s,font=20,c=ink,face='Sans',center=False,bold=False):
    g.append(f'<text x="{x}" y="{y}" fill="{c}" font-family="DejaVu {face}" font-weight="{700 if bold else 400}" font-size="{font}" text-anchor="{"middle" if center else "start"}">{escape(str(s))}</text>')
def rect(x,y,w,h,c):
    g.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="14" fill="{c}"/>')
def node(x,y,r,c,s):
    g.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>')
    label(x,y+7,s,22,paper if c in [teal,red,ink] else ink,'Sans',True,True)
def seg(x,y,X,Y):
    g.append(f'<path d="M{x} {y}L{X} {Y}" stroke="#91aaa5" stroke-width="3" fill="none"/>')
def start(n,t,subtitle):
    g.clear()
    g.append(f'<svg xmlns="http://www.w3.org/2000/svg" width="1320" height="830" viewBox="0 0 1320 830" role="img"><title>{escape(t)}</title><desc>{escape(subtitle)}</desc><rect width="1320" height="830" fill="{bg}"/>')
    label(54,46,'O B E L I S K     /     E X T E R I O R   R E C O R D S',15,teal,bold=True)
    label(1140,46,'PLATE   0'+str(n),16,muted,'Sans Mono')
    label(50,109,t,44,ink,'Serif')
    label(54,155,subtitle,21,muted)
def finish(n,b):
    page=b.new_page(viewport={'width':1320,'height':830},offline=True)
    svg='\n'.join(g+['</svg>'])+'\n'
    Path(f'evidence/plate-{n}.svg').write_text(svg)
    page.set_content('<style>body{margin:0}</style>'+svg)
    assert page.evaluate("Array.from(document.querySelectorAll('text')).every(t=>t.getBBox().x>=0 && t.getBBox().x+t.getBBox().width<=1320)")
    page.screenshot(path=f'evidence/plate-{n}.png')
    page.close()

def draw(b):
    start(5,'One return test can reveal a lost distinction','Start at 1. Runs 2 and 211 end at 3 with identical quadratic links. Move the test to another preparation.')
    assert inc(2,1,(2,))==inc(2,1,(2,1,1))
    for j,(w,c) in enumerate([((2,),teal),((2,1,1),red)]):
        x=54+616*j
        rect(x,190,596,274,paper)
        label(x+29,232,'RUN '+('A' if j==0 else 'B')+'    /    ACTORS '+''.join(map(str,w)),17,c,'Sans Mono',bold=True)
        for i in range(len(w)):
            seg(x+78+144*i,320,x+222+144*i,320)
            label(x+150+144*i,294,'hit '+str(w[i]),17,muted,'Sans',True)
        for i in range(len(w)+1):
            node(x+78+144*i,320,27,c,act(2,1,w[:i]))
        label(x+29,419,'Quadratic column    '+str(inc(2,1,w)),19,ink,'Sans Mono')
    rect(54,484,1212,300,ink)
    label(84,525,'COMMON EXPERIMENT     /     INSTALL AT z, REACH 1, RUN THE CHUNK, UNDO A THEN THE PREFIX',16,mint,'Sans Mono',bold=True)
    label(84,574,'Reference',18,mint);label(340,574,'Prefix actor',18,mint)
    label(585,574,'A · both shifts',18,mint);label(851,574,'B · incidence',18,mint);label(1072,574,'B · quadratic',18,mint)
    for j,z in enumerate([1,2]):
        v=retest(2,z,1,(2,),(2,1,1))
        for pos,txt in zip([84,340,585,851,1072],[z,'none' if j==0 else 3,'0, 0',v[0],v[1]]):
            label(pos,618+44*j,txt,23,paper,'Sans Mono')
    label(84,719,'The second probe separates the two paths with one yes/no answer.',24,paper,'Serif')
    label(84,756,'The common inverse is an authorized challenge in this experiment. The original target alone cannot supply it.',17,mint)
    finish(5,b)

    start(6,'Same chronology, different operands','Three hits by actor 1 from target 2. Both histories visit 2 → 3 → 2 → 3, with different final joins.')
    for j,(t,c) in enumerate([(((1,1),1),teal),((1,(1,1)),red)]):
        x=54+616*j
        rect(x,190,596,390,paper)
        label(x+25,233,'(AA)A' if j==0 else 'A(AA)',30,c,'Serif')
        a=x+298;e=-1 if j==0 else 1
        for u,v in [((a,251),(a+95*e,329)),((a,251),(a-95*e,329)),((a+95*e,329),(a+154*e,411)),((a+95*e,329),(a+36*e,411))]:
            seg(*u,*v)
        for u,y in [(a,251),(a+95*e,329)]:node(u,y,24,mint,'⋈')
        for u,y in [(a-95*e,329),(a+154*e,411),(a+36*e,411)]:node(u,y,24,c,1)
        X=make(2,2,t)
        L,R=split(2,X)
        assert L[0]==2 and R[0]==(2 if not j else 3)
        label(x+29,489,'FINAL COLUMN AT t = 3',16,c,'Sans Mono',bold=True)
        label(x+29,537,str(column(X[1],2)),24,ink,'Sans Mono')
    rect(54,599,1212,181,ink)
    label(84,642,'ROOT INVERSE   /   ONLY THE FINAL LINKS ARE GIVEN',16,mint,'Sans Mono',bold=True)
    label(84,693,'Remove the even minimum, then inspect the next pivot.',28,paper,'Serif')
    label(84,744,'Left diagram · odd, so the right child is A.',19,mint)
    label(686,744,'Right diagram · even, so the right child is AA.',19,mint)
    finish(6,b)

if __name__=='__main__':
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        draw(b)
        b.close()
