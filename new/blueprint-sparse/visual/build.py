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
        self.text(36,45,'OBELISK    /    BLUEPRINT 14',15,green,700)
        self.text(W-36,45,f'PLATE   14.{n}    /    04',15,green,700,'end')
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

def mul(a,b):
    r=0
    while b:
        r^=a*(b&1)
        b>>=1
        a=(a<<1)^(67 if a&32 else 0)
    return r

def capture():
    p=Plate(1,'A reply can prepare the next address','First scan on site 26 with actor 0x53. Both active profiles give y = 5 and the same receipt.')
    for k,(a,b) in enumerate([('REQUEST','26'),('REAL SLOT','03→50→03'),('TAP CODE','789'),('REPLY','1'),('READY SITE','27')]):
        x=36+211*k
        p.metric(x,168,184,a,b,navy if k<2 else green,blue if k<2 else water)
        if k<4:p.text(x+198,215,'→',21,muted,600,'middle')
    p.text(36,287,'The same final bank can result from different first interactions.',20,ink,600)
    cols=[50,324,508,669,792,926]
    for i,row in enumerate([
        ['First wiring','Real change','Code','Site read','Reply','Ready'],
        ['Live · slot 26 = 01','26','789','26','0','26'],
        ['Live · slot 26 = 03','26','789','26','1','27'],
        ['Bypass','None','0','Off','–','Off'],
        ['Swap 26 and 27','27','837','27','0','27'],
        ['Tap a copy of 03','None','789','26','1','27']]):
        p.row(300+i*50,cols,row,i==0)
    return p.end('Slot bytes are hexadecimal. A second scan needs its own issued opportunity even when the reply is known.')

def bank():
    p=Plate(2,'All 1,024 ten-bit words','Rows give y. Columns give the product i · y in F₆₄. Pack the row in the four low bits.')
    for k,(a,b) in enumerate([('ACTIVE','63 × 15 = 945'),('IDLE','1'),('UNUSED','78'),('REQUIRED','10 bits')]):
        p.metric(36+259*k,160,249,a,b,navy if k in (1,2) else green,blue if k in (1,2) else water)
    x0=92;y0=289
    p.text(50,y0-10,'y',15,muted,700)
    for m in range(64):
        if not m%4 or m==63:p.text(x0+m*15+6,y0-10,m,13,muted,400,'middle')
    paths={}
    for y in range(16):
        p.text(60,y0+y*15+11,y,13,muted,400,'end')
        for m in range(64):
            c=ink if not m and not y else '#e5ebec' if not m or not y else gold if m==49 and y==5 else navy if mul(26,y)==m else '#80c5b9'
            paths.setdefault(c,[]).append(f'M{x0+m*15} {y0+y*15}h13v13h-13z')
    for c,cmd in paths.items():p.s.append(f'<path fill="{c}" d="{"".join(cmd)}"/>')
    for i,(a,c) in enumerate([('Idle',ink),('Unused','#e5ebec'),('Other sites','#80c5b9'),('Site 26',navy),('26 · y = 5',gold)]):
        p.rect(74+205*i,557,17,17,c,3);p.text(101+205*i,572,a,16,muted)
    return p.end('The orange cell encodes 49 × 16 + 5 = 789. A code fixes the site and y, leaving eight possible positive actors.')

def moments():
    p=Plate(3,'Two equal changes can cancel','Each row uses the same four measurements. The field uses the polynomial z⁶ + z + 1.')
    cols=[50,348,468,575,678,787]
    for k,row in enumerate([
        ['Terms (site, y)','M₀','M₁','M₂','M₃','Recovered sites'],
        ['(26, 5)','5','49','39','18','26'],
        ['(27, 5)','5','52','34','1','27'],
        ['One of each','0','5','5','19','26 and 27'],
        ['(26, 5) twice','0','0','0','0','None'],
        ['No change','0','0','0','0','None']]):
        p.row(165+k*50,cols,row,k==0)
    p.text(36,507,'Distinct sites',19,green,700)
    p.text(234,507,'The locator z² + z + 17 has roots 26 and 27. Both weights are 5.',18)
    p.text(36,556,'Repeated site',19,amber,700)
    p.text(234,556,'Each field sum is linear. A second identical term erases the first.',18)
    return p.end('Four moments separate all net supports of size at most two. Neither the order nor repeats can be recovered.')

def cost(L):
    p=Plate(4,'What a fixed two-scan program costs','The 20 retained bits for two receipts are only one part of the linked register implementation.')
    for k,(a,b) in enumerate([('PROFILE SLOTS',L['width']),('DIRECTED PAIRS',L['directed']),('COMMANDS',L['gates']),('TAPE BYTES',L['wireBytes'])]):
        p.metric(36+259*k,162,249,a,f'{b:,}',navy if k>1 else green,blue if k>1 else water)
    for x,t in [(36,'Phase'),(245,'Commands relative to the inverse'),(765,'Turns'),(890,'Sums'),(995,'Total')]:p.text(x,292,t,16,muted,700)
    largest=max(t+u for _,_,t,u in L['groups'])
    for j,(name,_,t,u) in enumerate(L['groups']):
        y=312+47*j
        p.text(36,y+20,name.capitalize(),18,ink,600)
        p.rect(245,y,456,23,haze)
        n=456*t/largest
        p.rect(245,y,n,23,green)
        p.rect(245+n,y,456*u/largest,23,navy)
        for x,w,c in [(813,t,green),(935,u,navy),(1040,t+u,ink)]:p.text(x,y+19,f'{w:,}',17,c,600,'end')
    p.text(36,578,f"One capture issues 504 tap probes, 504 inverse probes and {L['writes']:,} accumulator writes.",18)
    return p.end('Costs start with a loaded installation. Initial wiring, invocation, trusted custody and outside copies are separate.')

def build(write=True):
    e=HERE.parent/'evidence'
    L=json.loads((e/'ledger.json').read_text())
    raw=(e/'tape.bin').read_bytes()
    import struct
    commands=list(struct.iter_unpack("<HHB",raw))
    for start,end,dst in [("calibrate","capture",74),("respond","follow",87)]:
        block=commands[L["cuts"][start]:L["cuts"][end]]
        assert sum(dst<=t<dst+10 for t,a,op in block)==L["writes"]==2040
    assert hashlib.sha256(raw).hexdigest()==L['sha256'] and len(raw)==L['gates']*5
    files={'capture.svg':capture(),'bank.svg':bank(),'moments.svg':moments(),'costs.svg':cost(L)}
    js=(HERE/'field.js').read_text()+'\nconst ledger='+json.dumps(L,separators=(',',':'))+';\n'
    samples={v[0]:list(map(int,v[1:9])) for v in (line.split() for line in (e/'native.log').read_text().splitlines()) if v}
    js+='const samples='+json.dumps(samples,separators=(',',':'))+';\n'
    js+='const bytes=Uint8Array.from(atob("'+base64.b64encode(raw).decode()+'"),x=>x.charCodeAt(0));\n'+(HERE/'app.js').read_text()
    s=(HERE/'atlas.in').read_text().replace('@@STYLE@@',(HERE/'style.css').read_text()).replace('@@PLATES@@','\n'.join(files.values())).replace('@@CODE@@',js)
    files['index.html']=s
    if write:
        for k,v in files.items():(HERE/k).write_text(v)
    return files
if __name__=='__main__':build()
