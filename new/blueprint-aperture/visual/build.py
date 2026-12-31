"""Render four vector plates and the offline atlas from exact examples."""
from pathlib import Path
from itertools import combinations
from html import escape
from extract import replay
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
        self.text(36,45,'OBELISK    /    BLUEPRINT 16',15,green,700)
        self.text(W-36,45,f'PLATE   16.{n}    /    04',15,green,700,'end')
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



E=(1,2,4,8,16,32,64,128)
U=(14,13,11,7,16,32,64,128)
def B(x,y):
    return sum(1 for i,j in combinations(range(8),2) if (i^j) in (1,2,4)
               for p,q in [(i,j),(j,i)] if x>>p&1 and y>>q&1)%2

def launch(f,m,x):
    z=0
    for i,v in enumerate(f):
        if m>>i&1 and B(v,x):z^=v
    return z

def compare(f,m,x,y):
    return B(y,launch(f,m,x))

def twins():
    p=Plate(1,'Two graphs, one complete response','Cube comparison joins adjacent binary indices. The upper row carries four possible aperture sites.')
    for i,f in enumerate([E,U]):
        x=36+528*i
        p.rect(x,173,500,304,haze,8)
        pin=lambda j:(x+66+123*[0,1,3,2][j%4],286 if j<4 else 398)
        edges=[(a,b) for a,b in combinations(range(8),2) if B(f[a],f[b])]
        assert len(edges)==[12,20][i]
        p.text(x+20,210,f'Frame {"EU"[i]}',22,ink,700)
        p.text(x+480,210,f'{len(edges)} contacts',17,green,700,'end')
        for a,b in edges:
            X,Y=pin(a);l,h=pin(b)
            path=f'C {X} {Y-65 if a<4 else Y+65} {l} {h-65 if a<4 else h+65} {l} {h}' if abs(X-l)>260 and Y==h else f'L {l} {h}'
            p.s.append(f'<path d="M {X} {Y} {path}" fill="none" stroke="#719197" stroke-width="2.2"/>')
        for a,v in enumerate(f):
            X,Y=pin(a)
            hot=B(v,16)
            if not a:p.s.append(f'<circle cx="{X}" cy="{Y}" r="28" stroke="{amber}" stroke-width="3" fill="white"/>')
            p.s.append(f'<circle cx="{X}" cy="{Y}" r="22" fill="{green if hot else "white"}" stroke="{green}" stroke-width="1.5"/>')
            p.text(X,Y+6,v,17,'white' if hot else ink,700,'middle')
    assert all(launch(E,255,x)==launch(U,255,x) for x in range(256))
    p.metric(36,504,242,'Launch x','16',navy,blue)
    p.metric(294,504,242,'Full XOR · E and U',launch(E,255,16))
    p.metric(564,504,242,'Site 1 · E change',launch(E,1,16),amber,'#fff0dc')
    p.metric(822,504,242,'Site 1 · U change',launch(U,1,16),amber,'#fff0dc')
    return p.end('Green sites contribute on launch 16. Only the circled site is selected. All 256 full responses agree.')

def aperture():
    p=Plate(2,'Two readings with minimum live contact','Launch 240 at every selected site. Read the XOR of all changes with 48. Every selected recipient moves.')
    for j,k in enumerate([1,2,3]):
        x=36+348*j
        p.metric(x,165,332,f'Size {k}    ·    {2 if k==1 else 6} braid calls',('1 hit' if k==1 else '3 hits')+('  /  reuse' if k%2 else '  /  relaunch'),navy if k==2 else green,blue if k==2 else water)
    p.text(36,288,'The first bit r gives the parity of membership in {1, 2}. Use it to select the next reading.',18,ink,600)
    columns=[52,173,263,487,645,812]
    p.row(310,columns,['Size','r','Second launch','Reader','Sites used','Frame bit U'],True)
    for i,(sizes,r,x,y) in enumerate([([1,3],0,240,16),([1,3],1,240,64),([2],0,80,32),([2],1,48,64)]):
        fresh=sizes==[2]
        p.row(361+51*i,columns,['2' if fresh else '1 or 3',r,x if fresh else 'Reuse XOR',y,'Smaller' if fresh else 'All', 'b' if fresh else 'b ⊕ [size = 3]'])
        for k in sizes:
            for idx in combinations(range(4),k):
                m=sum(1<<a for a in idx)
                if (m&3).bit_count()%2!=r:continue
                for u,f in enumerate([E,U]):
                    assert all(B(f[l],240) for l in idx)
                    assert compare(f,m,240,48)==r
                    if fresh:
                        assert B(f[idx[0]],x)==1 and B(f[idx[1]],x)==0
                    assert compare(f,m,x,y)^int(k==3)==u
    p.text(36,591,'b is the second reading. Each forward hit needs one return. Only one site moves on the fresh launch.',17,muted)
    return p.end('For two sites, no two-bit aggregate policy can cover both and separate the frames in two hits.')

def capture():
    p=Plate(3,'A receipt can outlive the turn','Full-set control on U, sites 1 and 2. Both probes run at both sites, including silent turns.')
    for i,(x,y) in enumerate([(240,48),(16,64)]):
        x0=36+528*i
        p.rect(x0,158,500,141,haze,8)
        p.text(x0+18,194,f'Launch {x}   ·   reader {y}',20,green,700)
        p.text(x0+18,232,'Changes   '+('14  ⊕  13  =  3' if not i else '0  ⊕  13  =  13'),18)
        p.text(x0+18,273,f'Reading  {compare(U,3,x,y)}     ·     Changed sites  '+('{1, 2}' if not i else '{2}'),17,navy,600)
    q=[(240,48),(16,64)]
    assert all([compare(U,m,x,y) for x,y in q]==[0,1] for m in [3,12])
    data=[['Actual operation','Bits','ID match','Outcome'],
          ['Intended, then restored','01','Yes','Accept'],
          ['Site 1 replaced by an equal copy','01','No','Refuse'],
          ['Sites 3 and 4','01','No','Refuse'],
          ['Capture only after return','01','Yes','Refuse · no hits'],
          ['Intended label, copied actor','01','Yes','False acceptance']]
    for i,row in enumerate(data):
        y=315+46*i
        p.rect(36,y,1028,42,water if i==0 else haze,5)
        for j,(t,x) in enumerate(zip(row,[53,471,638,843],strict=True)):
            p.text(x,y+28,t,17,green if not i else amber if j==3 and i==5 else ink,600 if i==0 or j==3 else 400)
    return p.end('A trusted route binds the named actor and its contribution. A copied actor can reproduce every value.')

def feedback():
    p=Plate(4,'The command survives a stopped prefix','Pairing I, frame E, private bit zero. The first tick delivers 12 at cut 2, setting go to one.')
    p.metric(36,167,239,'Admission','Accepted')
    p.metric(296,167,239,'First cut 2','12 / 96',navy,blue)
    p.metric(556,167,239,'Frame and reply','0 ⊕ 0',navy,blue)
    p.metric(816,167,248,'Go','1')
    T={(1,2):12,(2,3):12}
    columns=[50,229,401,594,774,940]
    p.row(274,columns,['Program','Tick','Cut 1','Cut 2','Cut 3','Turns¹'],True)
    for t in range(1,5):
        nxt={}
        for (a,b),v in T.items():
            for i,j in [(a-1,b),(a+1,b),(a,b-1),(a,b+1)]:
                k=tuple(sorted(max(0,min(5,x)) for x in [i,j]))
                nxt[k]=nxt.get(k,0)+v
        T=nxt
        assert sum(T.values())==24*4**t
        nums=[sum(v for (a,b),v in T.items() if b<k) for k in (1,2,3)]
        if t%2==0:nums[2]='—'
        p.row(274+51*t,columns,['Shared cut' if t==1 else 'Issued only',t,*nums,(5+2*t)*(2+t%2)])
    p.text(36,559,'Prefix stops   ·   3 readings',19,amber,700)
    p.text(434,559,'Suffix issued   ·   10 readings across 4 ticks',19,green,700)
    p.text(36,588,'¹ Effective data pulses, excluding restoration, arithmetic, admissions and control. Each bit has a return turn.',16,muted)
    return p.end('The returned bit steers a supplied operation. Both programs have the same go value at their shared cut.')

def build(write=True):
    files={'twins.svg':twins(),'aperture.svg':aperture(),'capture.svg':capture(),'feedback.svg':feedback()}
    def read(path):return (HERE/path).read_text()
    src=read('frame.in')
    for name,s in [('STYLE',read('style.css')),('FEEDBACK',read('fold.in')),('PLATES','\n'.join(files.values())),
                   ('SCRIPT','\n'.join(read(x+'.js') for x in ['bank','capture','fold','replay','minimal','main']))]:
        src=src.replace('@@'+name+'@@',s)
    src=src.replace('@@WORDS@@',replay())
    assert '@@' not in src
    files['index.html']=src
    if write:
        for f,v in files.items():(HERE/f).write_bytes(v.encode())
    return files
if __name__=='__main__':build()
