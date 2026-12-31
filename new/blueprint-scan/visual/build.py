"""Build the offline rank-six instrument and its self-contained SVG plates."""
from pathlib import Path
from html import escape
from hashlib import sha256
import base64, json, re

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
# Exact counts from Report 07, evidence/scaling.csv, wire.jsonl and six.jsonl.
MAX=[1,1,2,8,128,12288,5308416,327942144,13714587648,496537436160,16862860541952]
OLD=[('Rank 4 · eight stages',113907+128520,540757+602542),
     ('Rank 6 · one socket',2918+16199,6096+15777)]
# Drawing primitives from Report 07.
INK,GREEN,PALE,RED,SAND,GRAY,GRID,BLUE,BG='#183537','#096956','#eaf6ed','#ae451b','#fce9d7','#516b68','#cbdad2','#45589c','#fffefa'

def begin(title,w,h):
    return [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" role="img" aria-label="{escape(title)}">',
            f'<title>{escape(title)}</title>',box(0,0,w,h,BG,15)]

def box(x,y,w,h,fill=PALE,r=8):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{fill}"/>'

def text(x,y,s,size=15,color=INK,a='middle',bold=False,mono=False):
    font='DejaVu Sans Mono,monospace' if mono else 'Arial,sans-serif'
    return (f'<text x="{x}" y="{y}" text-anchor="{a}" font-family="{font}" '
            f'font-size="{size}" fill="{color}" font-weight="{700 if bold else 400}">{escape(str(s))}</text>')

def line(x,y,x2,y2,color=GRID,weight=1.5):
    return (f'<line x1="{x}" y1="{y}" x2="{x2}" y2="{y2}" stroke="{color}" '
            f'stroke-width="{weight}" stroke-linecap="round"/>')

def arrow(x,y,u,v,color=GRID):
    return line(x,y,u,v,color,2)+f'<path d="M{u-7},{v-5} L{u},{v} l-7,5" stroke="{color}" fill="none" stroke-width="2"/>'

def circle(x,y,r,c):
    return f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>'

def register():
    f=begin('Rank six. Required extra bits at each duration with the effect and time supplied.',560,308)
    f+=[text(23,30,'Extra bits with effect and duration given',19,INK,'start',True),
        text(23,55,'Largest number of histories in one effect, rounded up to bits.',15,GRAY,'start')]
    for k in [0,10,20,30,40]:
        y=244-k*3.4
        f+=[text(42,y+4,k,13,GRAY,'end',False,True),line(50,y,538,y)]
    for t,mx in enumerate(MAX):
        x=75+t*44
        n=(mx-1).bit_length()
        h=3.4*n
        f += [box(x-12,244-h,24,h,RED if t==10 else GREEN,3),
              text(x,235-h,n,14,RED if t==10 else GREEN,'middle',True,True),
              text(x,267,t,13,INK,'middle',False,True)]
    return ''.join(f)+text(288,292,'Effective calls',14,GRAY)+'</svg>'

def costs(g):
    f=begin('Named Boolean gates in both directions, including circuits of different scope.',560,308)
    f += [text(23,30,'Compiled gates in both directions',19,INK,'start',True),
          box(24,46,12,12,GREEN,2),text(43,57,'change  /  AND',14,GREEN,'start',True),
          box(164,46,12,12,BLUE,2),text(184,57,'other  /  XOR',14,BLUE,'start',True),
          text(536,57,'Combined',14,GRAY,'end')]
    rows=OLD+[('Rank 6 · reusable',sum(g[k]['and'] for k in ['push','pop']),sum(g[k]['xor'] for k in ['push','pop']))]
    unit=510/max(a+b for _,a,b in rows)
    for i,(name,a,b) in enumerate(rows):
        y=90+i*64
        f += [text(24,y,name,16,INK,'start',True),text(215,y,f'{a:,}',14,GREEN,'start',True,True),
              text(327,y,f'{b:,}',14,BLUE,'start',True,True),text(536,y,f'{a+b:,}',15,INK,'end',True,True),
              box(24,y+9,510,15,'#f0f3ef',0),box(24,y+9,a*unit,15,GREEN,0),box(24+a*unit,y+9,b*unit,15,BLUE,0)]
    f += [text(23,270,'Different coverage. The older rank-six circuit served one final effect.',14,GRAY,'start'),
          text(23,292,'The reusable pair handles all ten steps. Counts exclude repetition.',14,GRAY,'start')]
    return ''.join(f)+'</svg>'

def pipeline():
    f=begin('One rank-six register. New calls add prefix counts and undo recovers the actor by comparison and subtraction.',554,292)
    f += [text(24,30,'RANK  6   /   REUSABLE CIRCUITS',14,GRAY,'start',True,True),
          text(530,30,'01 — 10',14,GREEN,'end',True,True)]
    for i,(y,color,light,name,detail) in enumerate([(76,GREEN,PALE,'Push  +  actor','Add left counts'),(191,RED,SAND,'Pop','Compare, subtract')]):
        f += [box(180,y-9,194,70,light,9),text(277,y+17,name,18,color,'middle',True),
              text(277,y+42,detail,15,color)]
        for x in (154,382):
            u=x+18
            v=y+24
            f.append(arrow(x,v,u,v,color) if not i else
                     line(u,v,x,v,color,2)+f'<path d="M{x+6},{v-5} L{x},{v} l6,5" stroke="{color}" fill="none" stroke-width="2"/>')
    for x,title,n in [(20,'Prior','t − 1'),(404,'Target','t')]:
        f += [box(x,76,130,164,INK,10),text(x+65,105,title,18,BG,'middle',True),
              text(x+65,128,n,14,'#b3e5cb','middle',True,True),
              line(x+12,143,x+118,143,'#507270'),text(x+65,171,'48   effect',14,BG,'middle',True,True),
              text(x+65,197,'44    index',14,BG,'middle',True,True),text(x+65,223,'bits',14,'#b3e5cb')]
    f += [text(277,160,'12 route bits',14,GRAY,'middle',True,True),
          text(277,277,'Undo also returns the actor. Phase uses four external bits.',15,GRAY)]
    return ''.join(f)+'</svg>'

def route(step):
    f=begin('A native undo. At each binary decision subtract the left subtree count if the current index is at least that large.',680,466)
    f += [text(24,31,'Undo at call ten',20,INK,'start',True),
          text(655,31,'Actor '+str(step['actor']),16,RED,'end',True,True),
          text(24,56,'The residual moves right exactly when it is at least the left count.',15,GRAY,'start')]
    for x,a in [(31,'Bit'),(215,'Before'),(420,'Left count'),(480,'Take'),(650,'After')]:
        f += [text(x,86,a,14,GRAY,'end' if x>31 else 'start',True)]
    v=step['target']['j']
    for i,(c,n) in enumerate(zip(step['bits'],step['left'],strict=True)):
        b=int(c)
        w=v-b*n
        y=109+i*26
        assert b==(v>=n)
        f += [box(18,y-17,644,24,SAND if b else '#eff6f1',3)]
        for x,val in [(39,i+1),(215,v),(420,n),(474,b),(650,w)]:
            f += [text(x,y,f'{val:,}',14,RED if b else GREEN,'end',x==474,True)]
        v=w
    assert v==step['prior']['j']
    f += [text(24,442,f"Prior index {v:,}   /   {step['width']:,} spellings in the prior effect",15,INK,'start',True)]
    return ''.join(f)+'</svg>'

def structure(step):
    f=begin('The rank-six geometric scan. Four geometry inputs alternate with four route bits in each group.',598,355)
    e=step['target']
    assert e['r']==e['m']==6
    f += [text(24,34,'How the scan reads a complete effect',20,INK,'start',True),
          text(24,58,'Call ten on the largest saved index. Read left to right, top to bottom.',15,GRAY,'start'),
          text(55,96,'Slot',15,GRAY,'middle',True),text(200,96,'Given geometry',16,GREEN,'middle',True),
          text(455,96,'Route decisions',16,RED,'middle',True)]
    for k in range(3):
        i=k*2
        y=106+64*k
        values=[e['l']>>(i+1)&1,e['l']>>i&1,e['d']>>(i+1)&1,e['d']>>i&1,*step['bits'][k*4:k*4+4]]
        f+=[text(55,y+34,f'0{k+1}',16,GRAY,'middle',True,True),arrow(317,y+28,333,y+28,GRAY)]
        for j,b in enumerate(values):
            x=90+56*j+(31 if j>3 else 0)
            tag=['λ','d','a','ν'][j//2]+str(i+1-j%2)
            f+=[box(x,y,50,54,PALE if j<4 else SAND,6),
                text(x+25,y+18,tag,14,GREEN if j<4 else RED,'middle',True,True),
                text(x+25,y+43,b,18,INK,'middle',True,True)]
    f += [text(24,319,'To count remaining paths, follow the given branch on green inputs.',15,INK,'start'),
          text(24,340,'Add both counts on orange decisions, even if both paths rejoin.',15,INK,'start')]
    return ''.join(f)+'</svg>'


def network(name,stats=None):
    raw=(ROOT/'native'/(name.capitalize()+'.obl')).read_bytes()
    names={}
    inputs={}
    taps={}
    code=bytearray()
    def vint(v):
        assert 0<=v<2**31
        while v>=128:
            code.append(128|(v&127))
            v>>=7
        code.append(v)
    def wire(table,key,pos):
        stem,b=re.fullmatch(r'([a-z]+)([0-9]+)',key).groups()
        col=table.setdefault(stem,[])
        assert int(b)==len(col),key
        col.append(pos)
    lines=raw.decode().splitlines()
    assert lines[0]=='model Scan { case [z0] }'
    counts={'and':0,'xor':0,'bytes':len(raw)}
    for line in lines[1:]:
        key,val=re.fullmatch(r'read (\w+) = (\S+)',line).groups()
        assert key not in names
        k=len(names)
        if val.startswith('['):
            assert not code and val in ('[0]','[1]')
            if k<2:
                assert key==['zero','unit'][k] and val==f'[{k}]'
            else:
                wire(inputs,key,k)
        elif '(' in val:
            assert key==f'w{k}' and not taps
            op,x,y=re.fullmatch(r'(other|change)\((\w+),(\w+)\)',val).groups()
            counts['and' if op=='change' else 'xor']+=1
            vint((k-names[x])*2+int(op=='change'))
            vint(k-names[y])
        else:
            wire(taps,key,names[val])
            continue
        names[key]=k
    if stats is not None:
        assert all(v==stats[k] for k,v in counts.items()),(counts,stats)
    if name=='store':
        given=dict(row=42,shift=6)
        needed=dict(valid=1,outkey=19)
    elif name=='load':
        given=dict(key=19)
        needed=dict(valid=1,outrow=42,outshift=6)
    else:
        given=dict(row=42,shift=6,j=44,time=4,**({'actor':6} if name=='push' else {}))
        needed=dict(outrow=42,outshift=6,outj=44,valid=1,route=12,left=528,total=44,width=44,rank=3,m=3,l=6,d=6)
        if name=='pop':needed['outactor']=6
    assert {k:len(v) for k,v in inputs.items()}==given
    for k,v in needed.items():
        assert len(taps[k])==v,k
    return dict(stats=counts,inputs=inputs,taps=taps,length=len(names),sha=sha256(raw).hexdigest(),
                stream=base64.b64encode(code).decode('ascii'))

def main():
    assert __debug__
    data=json.loads((ROOT/'evidence/live.json').read_text())
    nets={mode:network(mode,data['gates'].get(mode)) for mode in ['push','pop','store','load']}
    sample=max(data['lanes'],key=lambda lane:lane['pop'][0]['target']['j'])['pop'][0]
    assert sample['target']['count']==MAX[-1]
    page=(HERE/'page.html.in').read_text()
    figs={'pipeline':pipeline(),'register':register(),'costs':costs(data['gates']),'route':route(sample),'structure':structure(sample)}
    for title,fig in figs.items():
        (HERE/(title+'.svg')).write_text(fig+'\n')
        page=page.replace('@@'+title+'@@',fig)
    page=page.replace('@@script@@',(HERE/'bench.js').read_text())
    def dump(v):return json.dumps(v,separators=(',',':'),sort_keys=True).replace('<',r'\u003c')
    page=page.replace('@@nets@@',dump(nets)).replace('@@data@@',dump(data))
    assert '@@' not in page
    (HERE/'index.html').write_text(page)

if __name__=='__main__':
    main()
