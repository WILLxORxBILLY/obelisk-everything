"""Build the offline rank-six instrument and its self-contained SVG plates."""
from pathlib import Path
from html import escape
from hashlib import sha256
import base64, json, re

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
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

def network(name='joint'):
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
    assert lines[0]=='model Joint { case [z0] }'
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
    assert {k:len(v) for k,v in inputs.items()}==dict(code=56,actor=6,undo=1)
    need=dict(valid=1,outcode=56,outactor=6,depth=4,rank=3,shift=6,mu=6,basis=36,side=10,digit=60,letter=60,rest=560)
    assert all(len(taps[k])==v for k,v in need.items())
    return dict(stats=counts,inputs=inputs,taps=taps,length=len(names),sha=sha256(raw).hexdigest(),
                stream=base64.b64encode(code).decode('ascii'))

def counts():
    g=[[1]*7]
    for h in range(1,11):
        a=g[-1]
        g.append([1+(2**r//2)*a[r]+(64-2**r)*a[min(r+1,6)] for r in range(7)])
    assert g[-1][0]==70964974101017809
    return g

def pipeline():
    f=begin('A single 56-bit code. An effective call adds its offset and undo subtracts the last nonzero residual.',554,292)
    f += [text(24,30,'RANK  6   /   ONE STORED FIELD',14,GRAY,'start',True,True),
          text(530,30,'0 – 10 calls',14,GREEN,'end',True,True)]
    for i,(y,color,light,name,detail) in enumerate([(76,GREEN,PALE,'Push  +  actor','Add one offset'),(191,RED,SAND,'Pop','Subtract last offset')]):
        f += [box(180,y-9,194,70,light,9),text(277,y+17,name,18,color,'middle',True),
              text(277,y+42,detail,15,color)]
        for x in (154,382):
            u=x+18
            v=y+24
            f.append(arrow(x,v,u,v,color) if not i else
                     line(u,v,x,v,color,2)+f'<path d="M{x+6},{v-5} L{x},{v} l6,5" stroke="{color}" fill="none" stroke-width="2"/>')
    for x,title,k in [(20,'Before','z'),(404,'After','z + Δ')]:
        f += [box(x,76,130,164,INK,10),text(x+65,105,title,18,BG,'middle',True),
              text(x+65,136,k,18,'#b3e5cb','middle',True,True),
              line(x+12,150,x+118,150,'#507270'),text(x+65,183,'56 bits',17,BG,'middle',True,True),
              text(x+65,209,'one code',14,'#b3e5cb')]
    f += [text(277,160,'Same circuit',14,GRAY,'middle',True,True),
          text(277,277,'Pop returns the last actor. No duration or effect pins enter.',15,GRAY)]
    return ''.join(f)+'</svg>'

def growth(g):
    f=begin('Exact joint widths for horizons up to ten at comparison rank six.',560,310)
    f+=[text(23,30,'Smallest register by horizon',19,INK,'start',True),
        text(23,55,'Includes every effective word from the empty word up to the limit.',15,GRAY,'start')]
    for k in [0,12,24,36,48]:
        y=245-k*2.7
        f+=[text(42,y+4,k,13,GRAY,'end',False,True),line(50,y,538,y)]
    for t,row in enumerate(g):
        x=75+t*44
        n=(row[0]-1).bit_length()
        h=2.7*n
        f += [box(x-12,245-h,24,h,RED if t==10 else GREEN,3),
              text(x,236-h,n,14,RED if t==10 else GREEN,'middle',True,True),
              text(x,268,t,13,INK,'middle',False,True)]
    return ''.join(f)+text(288,292,'Maximum number of calls',14,GRAY)+'</svg>'

def formats():
    f=begin('Report 08 stored effect and ordinal separately and supplied an external phase. Report 09 uses one field.',560,310)
    f += [text(23,30,'Which fields reach the next call?',19,INK,'start',True)]
    for i,(title,fields) in enumerate([
        ('08   /   Expanded equations',[(48,GREEN,'effect'),(44,BLUE,'index'),(4,RED,'')]),
        ('08   /   Packed effect',[(19,GREEN,'key'),(44,BLUE,'index'),(4,RED,'')]),
        ('09   /   Joint code',[(56,INK,'all depths')])]):
        y=69+i*68
        f+=[text(23,y,title,15,INK,'start',True)]
        x=24
        for n,c,t in fields:
            f += [box(x,y+10,5*n-1,32,c,3),text(x+2.5*n,y+31,str(n)+' '+t if t else n,14,BG,'middle',True)]
            x+=n*5
    f+=[box(24,265,14,14,RED,2),text(46,278,'Four phase inputs in Report 08',14,GRAY,'start',True),
        text(23,300,'Excludes direction, new actor, internal wires and output readouts.',14,GRAY,'start')]
    return ''.join(f)+'</svg>'

def gates(net):
    # Prior .obl source counts are from Blueprint 08 evidence/build.log.
    rows=[('08 · Push',41793,139521),('08 · Pop',40680,138380),
          ('09 · Joint',net['stats']['and'],net['stats']['xor'])]
    f=begin('AND and XOR counts per invocation of the circuit. One joint body covers either direction.',560,310)
    f += [text(23,30,'Compiled gates per operation',19,INK,'start',True),
          box(24,46,12,12,GREEN,2),text(43,57,'change  /  AND',14,GREEN,'start',True),
          box(164,46,12,12,BLUE,2),text(184,57,'other  /  XOR',14,BLUE,'start',True),
          text(536,57,'Combined',14,GRAY,'end')]
    unit=510/max(a+b for _,a,b in rows)
    for i,(name,a,b) in enumerate(rows):
        y=90+i*64
        f += [text(24,y,name,16,INK,'start',True),text(215,y,f'{a:,}',14,GREEN,'start',True,True),
              text(327,y,f'{b:,}',14,BLUE,'start',True,True),text(536,y,f'{a+b:,}',15,INK,'end',True,True),
              box(24,y+9,510,15,'#f0f3ef',0),box(24,y+9,a*unit,15,GREEN,0),box(24+a*unit,y+9,b*unit,15,BLUE,0)]
    f += [text(23,270,'08 uses a separate body per direction, before optional storage.',14,GRAY,'start'),
          text(23,292,'09 reuses one body. Both counts include diagnostic readings.',14,GRAY,'start')]
    return ''.join(f)+'</svg>'

def tree():
    f=begin('A toy split in rank six with rank two already spanned and one call left. A stop, two inside choices and sixty outside.',560,310)
    f += [text(23,30,'When both kinds of call are possible',19,INK,'start',True),
          text(23,55,'One step remains. The current span has dimension two.',15,GRAY,'start')]
    for i,(name,n,color,bits,rank) in enumerate([
          ('Stop',1,INK,'0','Stay at rank 2'),('Inside',2,GREEN,'1, 2','Keep rank 2'),('Outside',60,RED,'3 … 62','Grow to rank 3')]):
        x=23+i*175
        f+=[box(x,85,162,116,color,8),text(x+81,112,name,16,BG,'middle',True),
            text(x+81,150,bits,22,BG,'middle',True,True),text(x+81,182,rank,14,BG)]
        f += [text(x+81,226,f'{n} code'+('s' if n!=1 else ''),15,color,'middle',True)]
    f += [text(280,265,'1 + 2 + 60 = 63',21,INK,'middle',True,True),
          text(280,292,'With more time, each actor opens its own subtree.',15,GRAY)]
    return ''.join(f)+'</svg>'

def route(step):
    f=begin('One native ten-call undo. The last nonzero residual is removed from the incoming code.',690,451)
    f += [text(24,32,'Undo from the final checkpoint',20,INK,'start',True),
          text(24,58,'Every residual describes the remaining word before that actor is read.',15,GRAY,'start')]
    for x,a in [(31,'Call'),(244,'Residual'),(350,'Class'),(427,'Digit'),(505,'Actor'),(663,'Next residual')]:
        f += [text(x,87,a,14,GRAY,'end' if x>31 else 'start',True)]
    rows=step['rest']+[0]
    for i,v in enumerate(step['rest']):
        y=111+i*28
        f += [box(18,y-18,654,25,SAND if i==9 else '#eff6f1',3)]
        for x,val in [(49,i+1),(244,v),(350,['Inside','Outside'][step['side'][i]]),(427,step['digit'][i]),
                      (505,step['letter'][i]),(663,rows[i+1])]:
            f += [text(x,y,val if isinstance(val,str) else f'{val:,}',14,RED if i==9 else GREEN,'end',x==505,True)]
    assert step['code']==rows[0]-rows[-2]
    f += [text(24,394,'Subtract the last live residual to recover the previous code.',15,INK,'start',True),
          text(24,426,f"{rows[0]:,} − {rows[-2]:,} = {step['code']:,}",17,RED,'start',True,True)]
    return ''.join(f)+'</svg>'

def data():
    names=json.loads((ROOT/'native/stimuli.json').read_text())
    result=dict(names=names)
    for mode in ['push','pop']:
        docs=[]
        for line in (ROOT/f'evidence/{mode}.jsonl').read_text().splitlines():
            d=json.loads(line)
            inp=[dict(v,code=str(v['code'])) for v in d['inputs']]
            out=[None if v is None else dict(v,code=str(v['code']),rest=[str(n) for n in v['rest']]) for v in d['outputs']]
            assert len(inp)==len(out)>=len(names)
            docs.append(dict(inputs=inp,outputs=out))
        assert len(docs)==10
        result[mode]=docs
    return result

def main():
    assert __debug__
    net=network()
    g=counts()
    records=data()
    x=records['pop'][0]['outputs'][0]
    sample=dict(x,code=int(x['code']),rest=list(map(int,x['rest'])))
    assert sample['depth']==10
    page=(HERE/'page.html.in').read_text()
    figs=dict(pipeline=pipeline(),growth=growth(g),formats=formats(),gates=gates(net),tree=tree(),route=route(sample))
    for title,fig in figs.items():
        (HERE/(title+'.svg')).write_text(fig+'\n')
        page=page.replace('@@'+title+'@@',fig)
    page=page.replace('@@script@@',(HERE/'bench.js').read_text())
    def dump(v):return json.dumps(v,separators=(',',':'),sort_keys=True).replace('<',r'\u003c')
    page=page.replace('@@net@@',dump(net)).replace('@@data@@',dump(records))
    assert '@@' not in page
    (HERE/'index.html').write_text(page)

if __name__=='__main__':
    main()
