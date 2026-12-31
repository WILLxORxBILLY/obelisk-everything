"""Rebuild the offline teaching atlas and static plates from pinned evidence."""
from pathlib import Path
import csv, json, sys, html
HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
sys.dont_write_bytecode=True
from frontier import frontier
sys.path.insert(0,str(ROOT/'peers'))
import literal as L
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
    page+=box(0,0,980,h,paper)+tx(30,37,title,24,ink,700)+tx(30,64,sub,16,quiet)+tx(950,35,'OBL  /  11.'+str(['geometry','growth','machine','frontier'].index(name)+1),14,green,700,'end',True)+line(30,84,950,84)+content
    page+='</svg>\n'
    OUTPUTS[name+".svg"]=page
    return page
def geometry():
    s=''
    for y,mid,a,b,color in [(148,11,1,4,green),(334,14,4,1,orange)]:
        rank=L.path(10,[a,b])
        left,right=L.split(rank)
        s+=line(81,241,255,y,color,3)+line(255,y,429,241,color,3)
        for u,v in [(173,a),(337,b)]:
            s+=tx(u,y+(16 if y<200 else -7),f'a = {v}',16,color,600,'middle',True)
        s+=box(530,y-43,420,86,'#edf7f2' if y<200 else '#fff2ec',8)
        s+=tx(548,y-9,f'Join({left}, {right})',18,color,600,'start',True)+tx(930,y-9,rank,22,color,700,'end',True)
        s+=tx(548,y+20,f'Split returns both lines through p{mid}.',16,ink)
    s+=f'<path d="M81 241 H429" stroke="{quiet}" stroke-width="2" stroke-dasharray="6 5"/>'
    s+=tx(255,230,'same exterior',15,quiet,500,'middle')+tx(255,267,'10 → 15',18,ink,700,'middle',True)
    for x,y,k,col in [(81,241,10,ink),(255,148,11,green),(255,334,14,orange),(429,241,15,ink)]:
        s+=f'<circle cx="{x}" cy="{y}" r="29" fill="{col}"/>'+tx(x,y+7,k,21,paper,700,'middle',True)
    s+=tx(530,235,'Only the left arm ending at p11 accepts',16,ink,600)+tx(530,257,'the same test line p11 → p15.',16,ink,600)
    s+=line(30,401,950,401)+tx(30,431,'All two-leaf junctions for 10 → 15',17,ink,700)+tx(950,431,'four free coordinates  /  16 choices',15,quiet,500,'end')
    for d in range(16):
        k=L.middle(10,1,15,1).read(d)
        col=green if k==11 else orange if k==14 else ink
        s+=box(30+d*58,446,50,40,col,5)+tx(55+d*58,472,k,18,paper,700,'middle',True)+tx(55+d*58,508,format(d,'04b'),14,quiet,400,'middle',True)
    return plate('geometry','Two junctions, one visible line','All 63 names are installed. Both two-step paths have the same guarded action and duration.',530,s)
def growth():
    s=''
    rows=[]
    for i in range(11):
        a,b=L.C[i]
        total=L.base[i+1]
        rows.append([i,a,b,total-L.base[i],total,(total-1).bit_length()])
    for x,h in [(53,'n'),(301,'non-hit'),(538,'hit'),(818,'total through n'),(938,'bits')]:
        s+=tx(x,122,h,16,quiet,700,'end')
    for i,a,b,m,v,bits in rows:
        y=158+i*36
        if i%2==0:s+=box(30,y-24,920,33,'#eff5f4')
        for k,(x,val) in enumerate(zip([53,301,538,818,938],[i,f'{a:,}',f'{b:,}',f'{v:,}',bits])):
            s+=tx(x,y,val,16,ink if k!=4 else green,600 if k==4 else 400,'end',True)
    v=rows[-1][-2];k=920*(v/(1<<68))
    s+=box(30,549,920,15,'#f5d6cb')+box(30,549,k,15,green)+line(490,541,490,569,ink,2)
    s+=tx(30,593,'0',15,quiet)+tx(490,593,'2⁶⁷',16,ink,600,'middle')+tx(950,593,'2⁶⁸',16,ink,600,'end')
    s+=tx(30,631,f'{v/(1<<68):.3%} occupied',17,green,700)+tx(950,631,f'{(1<<68)-v:,} unused addresses',16,orange,600,'end')
    return plate('growth','Capacity across legal trees','First two counts are per distinct endpoint pair. The cumulative column includes all 63 empty starts.',654,s)
def table(file):
    with (ROOT/'evidence'/file).open() as f:
        return [{k:(int(v) if v.isdecimal() else v) for k,v in row.items()} for row in csv.DictReader(f)]
def machine(rows):
    s=''
    j=[v for v in rows if v['operation']=='Join']
    colors={'Dense':green,'Stride':blue,'Wide':orange}
    for i,(field,title) in enumerate([('turns','Direct turns'),('slots','Installed slots'),('live','Live actor uses'),('rom','Flat program bits')]):
        x=30+(i%2)*471;y=125+(i//2)*209
        s+=tx(x,y,title,18,ink,700)
        ceiling=max(v[field] for v in j)
        for k,v in enumerate(j):
            name=v['scheme']
            yy=y+37+k*47
            s+=tx(x,yy,f"{name} · {v['bits']}b",15,colors[name],600)
            s+=box(x+98,yy-13,207,14,'#e7efee',2)+box(x+98,yy-13,round(207*v[field]/ceiling,3),14,colors[name],2)
            s+=tx(x+438,yy,f'{v[field]:,}',15,ink,500,'end',True)
    s+=line(30,498,950,498)+tx(30,531,'Each panel starts at zero. The longest bar sets its own scale.',16,ink,600)
    s+=tx(30,561,'Wide codes the same legal trees using explicit endpoint fields. All three require prepared work and addressed access.',16,quiet)
    return plate('machine','A clean Join on three layouts','The same literal population in all three layouts. Turn counts include operand erasure and workspace restoration.',589,s)
OUTPUTS={}
def build(write=True):
    ledger=table('ledger.csv')
    cost=table('costs.csv')
    savings=table('space.csv')
    savings += [dict({k:r[k] for k in ledger[0]},block=-1) for r in table('optimal.csv') if r['operation']=='Join']
    schedules=[q for row in ledger if row['operation']=='Join'
               for q in [row]+[s for s in savings if s['scheme']==row['scheme']]]
    assert len(schedules)==15
    assets={'frontier':frontier(schedules,plate,tx,box,line,ink,quiet,green,blue,orange),'geometry':geometry(),'growth':growth(),'machine':machine(ledger),
            'code':(HERE/'codec.js').read_text(),'view':(HERE/'view.js').read_text(),
            'data':json.dumps({'ledger':ledger,'cost':cost,'schedules':schedules},separators=(',',':'))}
    page=(HERE/'page.html.in').read_text()
    for k,v in assets.items():page=page.replace('@@'+k+'@@',v)
    assert '@@' not in page
    OUTPUTS["index.html"]=page
    if write:
        for k,s in OUTPUTS.items():(HERE/k).write_text(s)
    return OUTPUTS
if __name__=='__main__':build()
