"""Render four vector plates and the offline atlas from the released tape."""
from pathlib import Path
import base64,json,hashlib
from html import escape
HERE=Path(__file__).resolve().parent
W,H=1100,680
ink='#142f41'
muted='#496274'
navy='#1c4881'
green='#006a5c'
water='#e3f6ee'
amber='#b3521e'
gold='#e97224'
haze='#f2f6f7'
blue='#edf2ff'

class Plate:
    def __init__(self,n,title,subtitle):
        self.s=[f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" role="img" aria-label="{escape(title)}">']
        self.rect(0,0,W,H,'white')
        self.rect(0,0,W,8,green)
        self.text(36,45,'OBELISK    /    BLUEPRINT 15',15,green,700)
        self.text(W-36,45,f'PLATE   15.{n}    /    04',15,green,700,'end')
        self.text(36,98,title,39,ink,400,face="Georgia, serif")
        self.text(36,137,subtitle,18,muted)
    def text(self,x,y,t,size=18,c=ink,weight=400,align='start',face="DejaVu Sans, sans-serif"):
        self.s.append(f'<text x="{x}" y="{y}" text-anchor="{align}" font-family="{face}" font-size="{size}" font-weight="{weight}" fill="{c}">{escape(str(t))}</text>')
    def rect(self,x,y,w,h,c,r=0):
        self.s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
    def metric(self,x,y,w,a,b,c=green,bg=water):
        self.rect(x,y,w,82,bg,8)
        self.text(x+15,y+28,a,15,c,600)
        self.text(x+15,y+62,b,25,c,700)
    def row(self,y,columns,entries,heading=False):
        self.rect(36,y,1028,48,water if heading else haze,4)
        for j,(x,t) in enumerate(zip(columns,entries,strict=True)):
            self.text(x,y+31,t,16 if heading else 18,green if heading else (navy if j else ink),600 if heading or not j else 400)
    def end(self,t):
        self.rect(36,607,1028,2,'#d8e2e2')
        self.text(36,646,t,17,muted)
        return ''.join(self.s)+'</svg>'


def triangle(p,x,y,m):
    for i in range(6):
        p.text(x+38*i+17,y-10,i,14,muted,600,'middle')
        p.text(x-15,y+38*i+23,i,14,muted,600,'middle')
        for j in range(i,6):
            v=m.get((i,j),0)
            p.rect(x+38*j,y+38*i,35,35,green if v else haze,5)
            p.text(x+38*j+17,y+38*i+23,v,16,'white' if v else muted,600,'middle')

def walk():
    p=Plate(1,'Two pairings, identical initial margins',
            'The tables contain 24 units each. Move one coordinate one step, reflect at the ends and sort the pair.')
    for i,(title,T) in enumerate([('I    /    incoming',{(1,2):12,(2,3):12}),
                                 ('II    /    reference',{(1,3):12,(2,2):12})]):
        x=66+310*i
        p.text(x,197,title,20,ink,600)
        triangle(p,x,242,T)
    p.rect(670,166,394,320,haze,8)
    p.text(693,201,'After one tick',22,ink,700)
    p.text(693,233,'Count all pairs with column < cut.',18,muted)
    for i,row in enumerate([['Cut','I','II','Δ'],[1,0,0,0],[2,12,0,'+12'],[3,48,36,'+12']]):
        for j,v in enumerate(row):
            p.text(724+j*88,278+39*i,v,18,green if j==3 else ink,600 if not i or j==3 else 400,'middle')
    p.text(693,460,'Each difference is in units of 1/96.',17,muted)
    for i,r in enumerate(['0   12   12','0   0','36   108   108','0   0']):
        p.metric(36+261*i,508,245,'Tick '+str(i+1)+'   /   Δ',r,green if i%2==0 else navy,water if i%2==0 else blue)
    return p.end('Ticks 1 and 3 use all three taps. Even ticks omit tap 3. The final vertical margins alone miss the pairing.')

def history(L):
    p=Plate(2,'Ten measurements for ten unknowns',
            'Columns index cut pairs in U = 48 H at input. Rows give differences of vertical numerators by tick and cut.')
    p.text(40,191,'t · k',15,muted,700)
    for j,(a,b) in enumerate(L['prefixes']):
        p.text(120+50*j,191,f'{a}{b}',16,green if j in [3,9] else ink,700,'middle')
    for i,((t,k),row) in enumerate(zip(L['schedule'],L['matrix'],strict=True)):
        y=201+39*i
        p.text(40,y+23,f'{t} · {k}',16,muted,600)
        for j,v in enumerate(row):
            bg=green if j in [3,9] and v else '#abdcca' if v else haze
            p.rect(96+50*j,y,46,35,bg,4)
            p.text(119+50*j,y+24,v or '·',17,'white' if bg==green else ink if v else muted,600,'middle')
    p.metric(635,174,428,'Acquisition matrix M','det M = −12')
    for i,(title,line1,line2) in enumerate([('Far edge   /   U45','Only tick 3, tap 3 detects it.','The signal is three times U45.'),
                                           ('Late arrival   /   U15','The first three ticks miss it.','Both taps at tick 4 detect it.'),
                                           ('Exact recovery','Apply the inverse to all ten Δ values.','Then take mixed finite differences.')]):
        y=299+i*110
        p.text(637,y,title,20,green,700)
        p.text(637,y+29,line1,18)
        p.text(637,y+54,line2,18)
    return p.end('The rows are independent over the rationals. Removing any one scalar leaves a free direction in this space.')

def contacts():
    p=Plate(3,'A zero reading cannot certify a contact',
            'At tick 1 on preparation II, both left taps return zero. The private bit at tap 2 is one. Only tap 2 is requested.')
    col=[55,245,354,440,543,655,788]
    rows=[['Window','Value','ID','Hits','Reply','Guard','Physical event'],
          ['Live',0,33,1,1,'Pass','Tap 2'],
          ['Omit',0,0,0,0,'Fail','No event'],
          ['Bypass',0,0,0,0,'Fail','Value only'],
          ['Substitute',0,17,1,0,'Fail','Tap 1'],
          ['Duplicate',0,0,2,0,'Fail','Tap 2 twice'],
          ['Shadow',0,33,1,1,'Pass','Copy of tap 2']]
    for i,row in enumerate(rows):p.row(160+i*50,col,row,i==0)
    p.metric(36,520,330,'Live slot   /   0x11 pulse','3  →  18  →  3')
    p.metric(382,520,330,'Ten-bit change receipt','0000100001',navy,blue)
    p.metric(728,520,336,'Valid continuation on II','Tap 2   /   reply 1')
    return p.end('The monitor must observe the installed slot. A copied change can reproduce every field of the record.')

def restore(L,B):
    p=Plate(4,'The full walk can merge distinct inputs',
            'These tables have different initial margins. A single tick sends them to exactly the same full table at right.')
    left={(0,0):1,(5,5):19,(1,2):2,(3,4):2}
    right={(0,1):2,(2,3):2,(4,5):2,(5,5):18}
    def step(T):
        out={}
        for (i,j),v in T.items():
            for d in [-1,1]:
                for a,b in [(i+d,j),(i,j+d)]:
                    x=tuple(sorted(max(0,min(5,u)) for u in [a,b]))
                    out[x]=out.get(x,0)+v
        return out
    assert step(left)==step(right)
    for i,(txt,T) in enumerate([('K+    /    24 units',left),('K−    /    24 units',right),('Common    /    96 units',step(left))]):
        x=76+355*i
        p.text(x,194,txt,19,ink,600)
        triangle(p,x,238,T)
    p.rect(741,168,3,302,'#abdcca')
    t=sum(B[4::5])
    for i,(name,v) in enumerate([('Load and unload',2*len(B)//5),('Core and undo',L['gates']),('Total turns',L['turns']+2*t),('Installed slots',L['width'])]):
        p.metric(36+261*i,509,245,name,f'{v:,}',green if i<2 else navy,water if i<2 else blue)
    return p.end('The reversible fixture supplies a known reference and retains a measured history. K± fall outside that promise.')

def build(write=True):
    e=HERE.parent/'evidence'
    L=json.loads((e/'ledger.json').read_text())
    T=(e/'tape.bin').read_bytes()
    B=(e/'load.bin').read_bytes()
    assert hashlib.sha256(T).hexdigest()==L['sha256']
    files={'walk.svg':walk(),'history.svg':history(L),'contacts.svg':contacts(),'restore.svg':restore(L,B)}
    import sys
    sys.path.insert(0,str(HERE.parent))
    from guard import Guard,CASES
    from machine import tape
    subset={}
    for name,(_,_,_,mode) in CASES.items():
        p=Guard().build(mode)
        cut=p.report()
        prefix=tape(p.cmd[:cut['cuts']['continue']])
        if name=='Guarded':assert tape(p.cmd)==(e/'guard.bin').read_bytes()
        subset[name]={k:cut[k] for k in ['cuts','events','windows','values','width']}
        subset[name]['data']=base64.b64encode(prefix).decode()
    html=(HERE/'atlas.in').read_text()
    js='\n'.join((HERE/(f+'.js')).read_text() for f in ['walk','app','tape','controls','watch'])
    for key,data in [('STYLE',(HERE/'style.css').read_text()),('PLATES','\n'.join(files.values())),('PROGRAM',js),
                     ('WATCH',json.dumps(subset,separators=(',',':'))),('LEDGER',json.dumps(L,separators=(',',':'))),('TAPE',base64.b64encode(T).decode()),('LOAD',base64.b64encode(B).decode())]:
        html=html.replace('@@'+key+'@@',data)
    assert '@@' not in html
    files['index.html']=html
    if write:
        for f,s in files.items():(HERE/f).write_bytes(s.encode())
    return files

if __name__=='__main__':build()
