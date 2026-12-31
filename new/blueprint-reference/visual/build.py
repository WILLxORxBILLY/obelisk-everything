"""Reproducible offline atlas. Requires the two neighboring Blueprint studies."""
from pathlib import Path
import hashlib, html, json, sys, base64, zlib
sys.dont_write_bytecode=True
HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
sys.path.insert(0,str(ROOT))
import issuer
P=ROOT/'peers/new/observer-composition/internal/mixed'
ink='#102936'
muted='#475f70'
green='#006f60'
blue='#315593'
rust='#9e411f'
mint='#e2f4ee'
sky='#e8effa'
warm='#fff0e5'
rule='#cedcdd'
white='#ffffff'
def tx(x,y,label,n=16,col=ink,w=500,align='start',mono=False):
    font='monospace' if mono else 'Arial, sans-serif'
    return f'<text x="{x}" y="{y}" fill="{col}" font-size="{n}" font-family="{font}" font-weight="{w}" text-anchor="{align}">{html.escape(str(label))}</text>'
def box(x,y,w,h,c,r=0):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>'
def line(x,y,end,v,c=rule,w=1):
    return f'<path d="M{x} {y} L{end} {v}" fill="none" stroke="{c}" stroke-width="{w}"/>'
def arrow(x,y,end,c=muted):
    a=-7 if end>x else 7
    return line(x,y,end,y,c,2)+f'<path d="M{end+a} {y-5} l{-a} 5 {a} 5" fill="none" stroke="{c}" stroke-width="2"/>'
def node(x,y,word,c=green,r=25):
    return f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>'+tx(x,y+6,word,18,white,700,'middle',True)
def plate(i,title,subtitle,body,h):
    s=f'<svg viewBox="0 0 980 {h}" width="980" height="{h}" xmlns="http://www.w3.org/2000/svg" role="img"><title>{title}</title><desc>{subtitle}</desc>'
    return s+box(0,0,980,h,white)+tx(30,39,title,25,ink,700)+tx(950,37,f'OBL / 13.{i}',15,green,700,'end',True)+tx(30,67,subtitle,16,muted)+line(30,87,950,87)+body+'</svg>\n'
def journey():
    s=''
    for i,(a,b,d,c,bg) in enumerate([
        ('INPUT','11,089','end 15',blue,sky),
        ('ROUTE','15 → 14 → 26','actors 1, 20',blue,sky),
        ('CONTACT','26 ⊕ 1','one recipient',green,mint),
        ('RETURN','26 or 90','private tag',green,mint),
        ('HANDOFF','26','same handle',blue,sky)]):
        x=30+187*i
        s+=box(x,111,168,110,bg,7)+tx(x+84,136,a,14,c,650,'middle',True)+tx(x+84,173,b,18,c,700,'middle',True)+tx(x+84,204,d,16,ink,500,'middle')
        if i<4:s+=arrow(x+168,166,x+187)
    s+=tx(31,256,'Actual inputs',16,ink,700)+tx(270,256,'Changed tag',16,muted,600,'middle')+tx(439,256,'Restored tag',16,muted,600,'middle')+tx(608,256,'Receipt',16,muted,600,'middle')+tx(777,256,'First bit',16,muted,600,'middle')+tx(942,256,'Follow-up site',16,muted,600,'end')
    for k,(name,values) in enumerate([('Reply 0 · source 0',[27,26,26,0,26]),('Reply 1 · source 0',[91,90,90,1,27]),('Reply 1 · source 1',[91,90,218,1,27])]):
        y=288+45*k
        s+=line(30,y-21,950,y-21)+tx(31,y+5,name)
        for x,v,c in zip([270,439,608,777,886],values,[green,green,rust,green,blue]):
            s+=tx(x,y+5,v,18,c,650,'middle',True)
    s+=line(30,401,950,401)+tx(30,436,'The next call is always issued. Its argument changes with the first bit. Only the receipt separates the last two rows.',16,muted)
    return plate(1,'One packet, three distinguishable executions','The calibrated packet, route and instruction sequence agree in all three rows. Site 26 has partner axis 1.',s,461)
def interface():
    s=tx(30,122,'Named line family',18,blue,700)+tx(523,122,'Generated profile',18,green,700)
    s+=node(78,194,26,blue)+node(239,194,1,blue)+node(400,194,27,blue)+arrow(103,194,214)+arrow(264,194,375)
    s+=tx(158,176,'line',14,muted,600,'middle',True)+tx(319,176,'line',14,muted,600,'middle',True)
    s+=line(78,219,78,259,blue,2)+line(400,219,400,259,blue,2)+arrow(78,259,400,blue)
    s+=tx(239,248,'compose',14,blue,600,'middle',True)+tx(30,310,'63 such pairs of lines are wired before use.',16,muted)
    s+=line(479,109,479,321)
    s+=box(523,150,115,78,mint,7)+tx(580,179,'J = 26',17,green,700,'middle',True)+tx(580,206,'011010',15,green,600,'middle',True)
    s+=arrow(638,189,682)+box(682,150,111,78,mint,7)+tx(738,179,'One-hot',17,green,700,'middle')+tx(738,206,'column 26',15,green,500,'middle')
    s+=arrow(793,189,830)+box(830,150,120,78,mint,7)+tx(890,179,'Endpoints',17,green,700,'middle')+tx(890,206,'26, 27',15,green,500,'middle',True)
    s+=tx(523,265,'The active column exposes both endpoint names.',16,muted)+tx(523,296,'The middle is absent from the composed reading.',16,muted)
    s+=box(30,343,920,63,warm,6)+tx(48,381,'Dynamic cast',17,rust,700)+tx(203,381,'line(handle, t1) is a type error, even if handle equals a particular profile.',17,ink)
    return plate(2,'Two paths to the same observation','The receiver combines a static family of actual lines with a signal extracted from its argument.',s,431)
def evidence():
    s=tx(30,120,'Possible laws',17,ink,700)+tx(945,120,'Count',16,muted,600,'end')
    for r,(label,n) in enumerate([('Before any receipt',13888),('(1, 2)',7168),('(4, 8)',3712),('(20, 32)',1936),('(8, 20)',928),('(12, 52)',424),('Also require the issuer',1)]):
        y=152+36*r;c=rust if r==6 else green
        s+=tx(30,y+5,label,16,c if r==6 else ink,650 if r in (0,6) else 500)
        s+=box(264,y-8,555,16,sky)+box(264,y-8,555*n/13888,16,c)
        s+=tx(945,y+5,f'{n:,}',17,c,700,'end',True)
    s+=line(30,394,950,394)+tx(30,426,'Linear scale from zero to 13,888. One law occupies less than a pixel. The issuer still permits seven charts here.',16,muted)
    return plate(3,'The information carried by the choice of a question','Each green bar keeps the displayed hit and all earlier hits. The final row checks the actual ordered policy.',s,452)
def routes():
    s=''
    for i,(name,sites,n,bits,note) in enumerate([('Same site',1,1056,11,'32² + 32'),('Positive to end',32,80,7,'32 + 32 + 16'),('Distinct and silent',30,16,4,'16')]):
        x=30+311*i
        s+=box(x,111,296,184,[sky,mint,warm][i],7)
        c=[blue,green,rust][i]
        s+=tx(x+19,145,name,19,c,700)+tx(x+19,189,f'{n:,} pairs / site',22,c,700,'start',True)
        s+=tx(x+19,220,f'{sites} '+('destination' if sites==1 else 'destinations')+'  ·  '+note,16,ink)
        s+=tx(x+19,269,f'{bits} bits with both labels',17,c,650)
    s+=tx(30,334,'All ordered actor pairs',16,ink,700)
    x=30
    for n,c in [(1056,blue),(2560,green),(480,rust)]:
        w=920*n/4096
        s+=box(x,348,w,36,c)+tx(x+w/2,372,f'{n:,}',17,white,700,'middle',True)
        x+=w
    s+=tx(30,421,'Exact replay without a destination needs two six-bit actor fields. Undo with the original actors reuses those fields.',16,muted)
    return plate(4,'How many routes share one destination?','Fix one nonzero end. The three classes account for all 63 sites and all 4,096 ordered inputs, including zero.',s,445)

def resources(d):
    return [
     ['Source packet','68 bits','Retained verbatim for opening, identity recovery and undo.'],
     ['Fixed installation','64 names','63 tags, one reference and 62 independent private bits subject to the seven-tag calibration.'],
     ['Routing command','12 bits + 1 ingress bit','Two six-bit actors and one actual source lane. The sender still needs an external trigger.'],
     ['Handoff','6 logical bits','One low-coordinate profile is passed. Full lift restoration also distinguishes its extra e coordinate.'],
     ['Protected receipt','8 bits','One original reply, one occurrence and the address. Protection and wiring are supplied.'],
     ['Profile storage',f"{d['width']:,} slots",f"{8*d['width']:,} coordinate bits with an eight-bit physical reservation per slot."],
     ['Additional work',f"{d['width']-d['base']:,} slots",f"Above the {d['base']:,} base. Restored on handoff, output and final reverse."],
     ['Installed couplings',f"{d['couplings']:,} pairs",f"{d['directed']:,} distinct ordered source and target links in the direct schedule."],
     ['Packed schedule',f"{d['gates']*d['wordBytes']:,} bytes",f"Five bytes per update, with a separate {d['gates'].bit_length()}-bit position through halt. The issuer is external."],
     ['Calibration',f"{d['groups'][0][1]:,} updates",'Executed once at setup. Inputs are bound separately.'],
     ['Total profile work',f"{d['gates']:,} updates",f"{d['turns']:,} turns and {d['adds']:,} sums including setup and undo. Inspect the per-stage replay in section 01."],
     ['Named operations','252 lines + 126 compositions','Two B invocations. Each also reads 63 signal bits and 3,969 nominal incidence bits. No claim of dynamic addressing.']
    ]
def build(write=False):
    files={}
    for name,fn in [('journey',journey),('interface',interface),('evidence',evidence),('routes',routes)]:
        files[name+'.svg']=fn()
    ledger=json.loads((ROOT/'evidence/ledger.json').read_text())
    plan=issuer.Plan().build()
    raw=issuer.schedule(plan)
    assert dict(**issuer.export(plan),sha256=hashlib.sha256(raw).hexdigest())==ledger
    ledger['cuts']={k:v for k,v in ledger['cuts'].items() if k in ('route','contact','cb','cc')}
    encoded=base64.b64encode(zlib.compress(raw,9)).decode()
    assets={n[:-4]:v for n,v in files.items()}
    assets.update({n:(HERE/(n+'.js')).read_text() for n in ['literal','view','model','tape']})
    assets.update(css=(HERE/'style.css').read_text(),binary=encoded,ledger=json.dumps(ledger,separators=(',',':')),
      trees=json.dumps([json.loads((P/(p+'.json')).read_bytes()) for p in ['tree','other']],separators=(',',':')),
      bill=json.dumps(resources(ledger),separators=(',',':')))
    page=(HERE/'page.html.in').read_text()
    for n,v in assets.items():
        page=page.replace('@@'+n+'@@',v)
    assert '@@' not in page
    files['index.html']=page
    if write:
        for k,v in files.items():(HERE/k).write_text(v)
    return files
if __name__=='__main__':build(True)
