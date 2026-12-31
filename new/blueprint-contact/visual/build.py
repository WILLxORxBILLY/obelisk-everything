"""The four numbered interfaces and the common cost comparison."""
import csv, json, sys, html
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
sys.dont_write_bytecode=True
sys.path.insert(0,str(ROOT))
import geometry as G
OUTPUTS={}
ink='#142937'
quiet='#466375'
green='#006e61'
orange='#aa4522'
blue='#3356a6'
rule='#cbdad9'
paper='#ffffff'
def tx(x,y,s,n=16,c=ink,weight=450,anchor='start',mono=False):
    font='monospace' if mono else 'Arial, sans-serif'
    return f'<text x="{x}" y="{y}" fill="{c}" font-size="{n}" font-weight="{weight}" font-family="{font}" text-anchor="{anchor}">{html.escape(str(s))}</text>'
def box(x,y,w,h,c,r=0):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>'
def line(x,y,X,Y,c=rule,w=1):
    return f'<path d="M{x} {y} L{X} {Y}" stroke="{c}" stroke-width="{w}" fill="none"/>'
def plate(name,title,sub,h,content):
    page=f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 {h}" width="980" height="{h}" role="img"><title>{title}</title><desc>{sub}</desc>'
    page+=box(0,0,980,h,paper)+tx(30,37,title,24,ink,700)+tx(30,64,sub,16,quiet)+tx(950,35,'OBL  /  12.'+str(['pipeline','transport','memory','contact','cost','bridge'].index(name)+1),14,green,700,'end',True)+line(30,84,950,84)+content
    page+='</svg>\n'
    OUTPUTS[name+".svg"]=page
    return page

mint='#e6f4ef'
sky='#eef3ff'
warm='#fff1e8'
def point(x,y,label,c=green,r=22):
    return f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>'+tx(x,y+6,label,17,paper,700,'middle',True)
def arrow(x,y,u,c=quiet):
    return line(x,y,u,y,c,2)+f'<path d="M{u-7} {y-5} l7 5 -7 5" stroke="{c}" fill="none" stroke-width="2"/>'
def pipeline():
    s=''
    for j,(label,main,d1,d2,c,bg) in enumerate([
       ('01   PREPARE','64 names','63 literal tags','1 shared reader',green,mint),
       ('02   ACQUIRE','21 answers','15 comparisons','6 axis roles',green,mint),
       ('03   EXECUTE','45-bit packet','Join and Split','Two live branches',blue,sky),
       ('04   RESPOND','6-bit request','63 wired sites','One response',orange,warm)]):
        x=30+j*236
        s+=box(x,106,212,136,bg,7)+tx(x+15,132,label,14,c,700,'start',True)
        s+=tx(x+15,166,main,21,ink,700)+tx(x+15,197,d1)+tx(x+15,221,d2)
        if j<3:s+=arrow(x+214,172,x+234)
    s+=line(845,242,845,286,orange,2)+line(700,286,845,286,orange,2)
    s+=f'<path d="M840 252 l5 -8 5 8" stroke="{orange}" fill="none" stroke-width="2"/>'
    s+=box(30,261,670,50,'#eff3f5',7)+tx(46,292,'Parallel source',17,ink,700)+tx(204,292,'68-bit literal tree → Open → installed end address',17,quiet)
    s+=line(30,333,950,333)+tx(30,361,'Two tree languages can request the same name. A common address does not identify their histories.',16,ink,600)
    return plate('pipeline','From incident names to a reversible response','The upper path uses typed positive production. The lower path keeps actual literal endpoints.',385,s)
def transport():
    s=''
    for x,y,c,t in [(30,126,ink,'STEP'),(30,194,green,'PAYLOAD'),(30,265,blue,'READER'),(30,327,quiet,'ROLE')]:
        s+=tx(x,y,t,15,c,700,'start',True)
    for j,(title,p,r,q) in enumerate([('Start',3,128,1),('Turn tag',66,128,0),('Turn both¹',66,193,1),('Undo reader',66,128,0),('Undo tag',3,128,1)]):
        x=212+163*j
        s+=tx(x,126,title,16,ink,600,'middle')
        for y,v,c in [(187,p,green),(258,r,blue)]:
            s+=point(x,y,v,c,27)
            if j!=4:s+=arrow(x+34,y,x+130,quiet)
        s+=box(x-54,299,108,42,mint if q else warm,6)+tx(x,326,'Marked' if q else 'Fresh',17,green if q else orange,700,'middle')
    s+=line(30,360,950,360)+tx(30,389,'¹ Only the reader moves at the second step. The completed pair of turns preserves the old reading.',16,quiet)
    return plate('transport','The same actor reaches two recipients','Adjacent pairs, chart zero. Acting by the lifted tag of 1 on the marked value 3 can erase the reading mid-call.',414,s.replace('Turn both¹','Turn reader¹'))
def memory():
    s=''
    for x,t in [(30,'Fresh leaves'),(176,'Packet values¹'),(414,'Peak three · bits'),(675,'Peak two · bits')]:
        s+=tx(x,122,t,16,quiet,700)
    for h in range(1,6):
        y=166+43*(h-1)
        total=36+28*sum(G.C[1:h+1])
        s+=tx(72,y,str(2*h),17,ink,700,'middle',True)+tx(357,y,f'{total:,}',17,ink,500,'end',True)
        for x,v,c in [(414,(total-1).bit_length(),green),(675,6*(1<<h),blue)]:
            s+=box(x,y-14,184,14,'#e7edee',4)+box(x,y-14,184*v/192,14,c,3)+tx(x+233,y,v,17,c,700,'end',True)
    s+=line(30,364,950,364)+tx(30,395,'¹ Includes every smaller positive size, 35 fresh values and a blank. Both bars use the same 192-bit scale.',16,quiet)
    s+=tx(30,426,'Peak two is sharp for successful splits. Adding a direct success flag makes that peak impossible.',16,ink,600)
    return plate('memory','Two different memory prices for typed trees','A slot may take at most two or three distinct values at a single program step across all allowed inputs.',452,s)
def contact():
    s=''
    for x,label in [(30,'Literal path'),(326,'Dense parent'),(550,'End request'),(769,'Recipient profile')]:
        s+=tx(x,126,label,16,quiet,700)
    for j,(mid,v,c) in enumerate([(11,'11,089',green),(14,'11,090',blue)]):
        y=191+92*j
        for x,u in [(82,141),(188,245),(293,329)]:
            s+=arrow(x,y,u,c)
        for x,k in [(59,10),(165,mid),(269,15)]:s+=point(x,y,k,c)
        s+=box(334,y-24,112,48,mint if not j else sky,6)+tx(390,y+6,v,20,c,700,'middle',True)
        s+=line(446,y,572,237,c,2)
    s+=point(606,237,15,orange,34)+arrow(644,237,751,orange)+tx(697,218,'axis 8',15,orange,700,'middle')
    s+=box(764,192,181,91,warm,8)+tx(854,226,'79 → 71 → 79',18,orange,700,'middle',True)+tx(854,257,'Act and undo',16,ink,500,'middle')
    s+=tx(30,355,'Requests to all 63 sites',16,ink,700)
    for i in range(1,64):
        s+=box(30+(i-1)*14.58,372,12,24,orange if i==15 else '#dce6e7',2)
    s+=tx(30,426,'The fixed wiring sends a nonzero actor only to name 15. Its original tag can test the changed recipient.',16,quiet)
    return plate('contact','Both histories engage the same endpoint','Adjacent pairs, chart zero. The literal name stays installed while its writable profile changes and returns.',453,s)
def table(name):
    with (ROOT/'evidence'/name).open() as f:
        return [{k:int(v) if v.isdigit() else v for k,v in row.items()} for row in csv.DictReader(f)]
def cost(rows):
    s=''
    for x,t in [(30,'Operation'),(186,'Packet'),(310,'Issued turns'),(663,'Installed slots')]:
        s+=tx(x,124,t,16,quiet,700)
    for i,row in enumerate(rows):
        y=170+i*41
        c=blue if row['bits']==192 else green
        s+=tx(30,y,row['operation'],16,c,700)+tx(239,y,row['bits'],17,ink,600,'end',True)
        for x,key in [(310,'turns'),(663,'slots')]:
            v=row[key];ceil=max(k[key] for k in rows)
            s+=box(x,y-14,179,15,'#e4edef',4)+box(x,y-14,179*v/ceil,15,c,1)+tx(x+274,y,f'{v:,}',17,ink,600,'end',True)
    y+=30
    s+=line(30,y,950,y)+tx(30,y+32,'The 192-bit moves assume a legal pair. The 45-bit circuit also checks legality and preserves refused inputs.',16,quiet)
    return plate('cost','A wider packet can take fewer turns','Both scales begin at zero. Costs cover each issued service with direct addressing, before external traffic.',y+58,s)
def build(write=True):
    OUTPUTS.clear()
    led=table('ledger.csv')
    costs=table('costs.csv')
    import bridge
    assets=dict(bridge=bridge.draw(globals()),pipeline=pipeline(),transport=transport(),memory=memory(),contact=contact(),cost=cost(led),
        model=(HERE/'model.js').read_text(),literal=(HERE/'literal.js').read_text(),view=(HERE/'view.js').read_text(),
        data=json.dumps(dict(ledger=led,compact=table("compact.csv"),context=table("context.csv"),costs=costs,alt=G.ALT,ten=str(G.Tree().code(G.Tree().ten()))),separators=(',',':')))
    page=(HERE/'page.html.in').read_text()
    for k,v in assets.items():page=page.replace('@@'+k+'@@',v)
    assert '@@' not in page
    OUTPUTS['index.html']=page
    if write:
        for k,v in OUTPUTS.items():(HERE/k).write_text(v)
    return OUTPUTS
if __name__=='__main__':build()

