"""Build the offline rank-six instrument and its self-contained SVG plates."""
from pathlib import Path
from html import escape
from hashlib import sha256
import base64, json, re, csv

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
# Drawing primitives from Report 07.
INK,GREEN,PALE,RED,SAND,GRAY,GRID,BLUE,BG='#142f35','#006253','#eaf6ed','#a33b13','#fce9d7','#516b68','#cbdad2','#45589c','#fffefa'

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

def network(name):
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
    assert lines[0]=='model Tree { case [z0] }'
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
    ins={'Load':dict(mode=1,start=6,actor=6),'Join':dict(mode=1,left=69,right=69),'Split':dict(mode=1,code=69),'Open':dict(mode=1,code=69)}
    assert {k:len(v) for k,v in inputs.items()}==ins[name],inputs
    need=dict(valid=1,**(dict(left=69,right=69) if name=='Split' else dict(out=69)))
    if name=='Open': need=dict(valid=1,start=6,end=6,length=4,word=60)
    assert all(len(taps[k])==v for k,v in need.items())
    counts.update(pins=sum(map(len,inputs.values())),outputs=sum(map(len,taps.values())))
    return dict(stats=counts,inputs=inputs,taps=taps,length=len(names),sha=sha256(raw).hexdigest(),
                stream=base64.b64encode(code).decode('ascii'))

def growth_rows():
    from math import comb
    g=[1]*7
    u,p=1,63
    rows=[[0,1,'1','63',0,6]]
    for n in range(1,11):
        g=[(2**r//2)*g[r]+(64-2**r)*g[min(r+1,6)] for r in range(7)]
        c=comb(2*n-2,n-1)//n
        u+=g[0]*c
        p+=63*32**n*c
        rows.append([n,c,str(u),str(p),(u-1).bit_length(),(p-1).bit_length()])
    assert (u,p)==(337591329071490261685,348069662054218204191)
    return rows

def pipeline():
    f=begin('Two 69-bit operands form one 69-bit parent. Split uses only the parent and the declared mode.',582,355)
    f+=[text(24,34,'JOIN   /   SPLIT',15,GRAY,'start',True,True),
        text(558,34,'TWO  WAY  REGISTER',13,GREEN,'end',True,True)]
    for x,side,c,bits,words in [(26,'Left',GREEN,69,'1   4'),(320,'Right',RED,69,'16   1   4')]:
        f += [box(x,57,236,79,c),text(x+16,83,f'{side} operand',16,BG,'start',True),
              text(x+220,83,f'{bits} bits',14,BG,'end',False,True),text(x+118,116,words,21,BG,'middle',True,True)]
    f+=[f'<path d="M142 142v15q0 7 7 7h135q7 0 7 7v18M441 142v15q0 7-7 7H291" fill="none" stroke="{GRAY}" stroke-width="2"/>',
        text(125,186,'Join ↓',16,GREEN,'middle',True),text(450,186,'↑ Split',16,RED,'middle',True),
        box(80,195,422,94,INK),text(291,225,'Parent   ·   69 bits',18,BG,'middle',True),
        text(291,267,'((1 4) (16 (1 4)))',23,'#beefce','middle',True,True),
        text(291,316,'Split reads the parent and the mode bit.',16,INK),
        text(291,338,'No child length or call history is supplied.',15,GRAY)]
    return ''.join(f)+'</svg>'

def collision():
    f=begin('Distinct tree shapes share one spelling and start, but have different root splits.',616,349)
    f+=[text(24,33,'Three calls with actor 1',20,INK,'start',True),
        text(591,32,'START   2',14,GRAY,'end',True,True)]
    for k in range(2):
        x=17+k*299
        c,b=(GREEN,PALE) if k==0 else (RED,SAND)
        f+=[box(x,52,283,222,b),text(x+142,80,['(AA)A','A(AA)'][k],20,c,'middle',True,True)]
        for a,t,aa,tt in [(142,104,98,149),(142,104,227,204),(98,149,54,204),(98,149,142,204)]:
            if k:a,aa=284-a,284-aa
            f+=[line(x+a,t,x+aa,tt,c,2)]
        for a,t in [(142,104),(98,149)]:
            if k:a=284-a
            f+=[circle(x+a,t,8,c)]
        for a in [54,142,230]:
            f+=[circle(x+a,204,17,c),text(x+a,210,'A',17,BG,'middle',True)]
        f+=[text(x+142,254,['tag 4   ·   2 + 1','tag 3   ·   1 + 2'][k],17,c,'middle',True,True)]
    f+=[text(308,304,'Both run 2 → 3 → 2 → 3. The root cut differs.',17,INK,'middle',True),
        text(308,330,'A complete chronological replay cannot distinguish them.',15,GRAY)]
    return ''.join(f)+'</svg>'

def junction():
    f=begin('The same exposed line has two possible intermediate labels.',616,349)
    f+=[text(24,33,'Four distinct boundary ports',20,INK,'start',True),text(591,32,'F16',14,GRAY,'end',True,True)]
    for j,c,x,y in [('q',GREEN,307,81),('s',RED,307,243)]:
        f += [line(100,162,x,y,c,2.5),line(x,y,515,162,c,2.5),circle(x,y,22,c),text(x,y+7,j,21,BG,'middle',True,True)]
    f += [line(100,162,515,162,GRAY,1.3),box(224,142,166,39,PALE),text(307,168,'Same result',17,INK,'middle',True)]
    for j,x in [('p',100),('r',515)]:
        f += [circle(x,162,23,INK),text(x,169,j,21,BG,'middle',True,True)]
    f += [text(307,300,'Both joins expose the line p → r.',17,INK,'middle',True),
          text(307,327,'Reading the junction restores the two original lines.',15,GRAY)]
    return ''.join(f)+'</svg>'

def growth(rows):
    f=begin('Minimum joint bits for all ordered bracketings from length zero to the selected horizon.',720,400)
    f+=[text(24,33,'How many bits must survive?',20,INK,'start',True),
        text(25,61,'Every horizon includes all shorter histories and the empty load.',15,GRAY,'start')]
    top=85; bottom=303
    for v in (0,20,40,60):
        y=bottom-v*3
        f+=[line(57,y,685,y),text(47,y+5,v,13,GRAY,'end',False,True)]
    for i,row in enumerate(rows):
        x=81+i*58
        f += [text(x+1,bottom+24,i,13,GRAY,'middle',False,True)]
        for val,j,c in [(row[4],-10,GREEN),(row[5],10,RED)]:
            y=bottom-val*3
            f+=[box(x+j-8,y,16,val*3,c,2),text(x+j,y-6,val,12,c,'middle',True,True)]
    f+=[text(370,350,'Maximum number of calls',14,INK),box(119,368,15,15,GREEN,3),
        text(143,381,'Spelling and tree',14,GREEN,'start',True),box(351,368,15,15,RED,3),text(375,381,'Also require the initial profile',14,RED,'start',True)]
    return ''.join(f)+'</svg>'

def gates(nets):
    f=begin('Input pins and straight-line gate counts for the actual four .obl programs.',720,400)
    f += [text(24,33,'What the four programs cost',20,INK,'start',True),
          text(24,61,'Each width includes one mode bit. Bars count named Boolean gates.',15,GRAY,'start')]
    stats={k:v['stats'] for k,v in nets.items()}
    total=max(x['and']+x['xor'] for x in stats.values())
    for i,(key,v) in enumerate(stats.items()):
        y=88+i*59
        a=v['and']*506/total
        b=v['xor']*506/total
        f+=[text(24,y+14,key,18,INK,'start',True),text(24,y+37,f"{v['pins']} pins",14,GRAY,'start',False,True),
            box(148,y,506,16,PALE,2),box(148,y,a,16,GREEN,2),box(148+a,y,b,16,RED,2),
            text(148,y+40,f"{v['and']:,} AND   +   {v['xor']:,} XOR   =   {v['and']+v['xor']:,}",15,INK,'start',True,True)]
    f+=[line(24,321,696,321),text(24,350,'One live 69-bit value persists between operations.',16,INK,'start',True),
        text(24,376,'Both operands and temporary evaluation wires cost additional space.',15,GRAY,'start')]
    return ''.join(f)+'</svg>'

TOGGLE='x5x538x358y5x853y835y5y'
def turn_rows():
    out=[]
    for x in (1,2):
        for y in (1,2):
            for z in (1,2):
                row=[z]
                for m in TOGGLE:
                    q=x if m=='x' else y if m=='y' else int(m)
                    if (((q&5)<<1|(q&10)>>1)&z).bit_count()%2:
                        z^=q
                    row.append(z)
                assert row[-1]==(3-row[0] if x==y==2 else row[0])
                out.append(row)
    return out

def turns():
    traces=turn_rows()
    f=begin('Twenty-three rank-four turns implement an AND-controlled flip, with four recipient values at peak.',790,384)
    f += [text(23,33,'A rank-four recipient during one controlled flip',20,INK,'start',True),
          text(23,60,'Count distinct target profiles across all eight settings at each turn boundary.',15,GRAY,'start')]
    for v in range(2,5):
        y=277-41*v
        f += [line(62,y,760,y),text(50,y+6,str(v),16,GRAY,'end',True,True)]
    for i,vals in enumerate(zip(*traces)):
        x=82+28.6*i
        n=len(set(vals))
        c=RED if n==4 else GREEN if n==3 else INK
        f += [box(x-10,277-n*41,20,n*41-50,c,2),text(x,249,i,12,GRAY,'middle',False,True),
              text(x,272,('-'+TOGGLE)[i],14,c,'middle',True,True)]
    f += [text(398,295,'Turn index and issued actor',14,INK),line(23,313,767,313),
          text(23,340,'The controls x and y must be available as actual reusable actors.',16,INK,'start',True),
          text(23,365,'Temporary profiles stay inside the executor. They supply no new external ports.',15,GRAY,'start')]
    return ''.join(f)+'</svg>'

def native_rows():
    with (ROOT/'evidence/native.jsonl').open() as f:
        return [{k:row[k] for k in ('op','inputs','outputs')} for row in map(lambda x:json.loads(x,parse_int=str),f) if row['op'] in ('Load','Join','Split','Open')]

def main():
    assert __debug__
    nets={k:network(k) for k in ('Load','Join','Split','Open')}
    with (ROOT/'evidence/costs.csv').open() as f:
        for row in csv.DictReader(f):
            stats=nets[row['module']]['stats']
            stats['peak']=int(row['peak'])
            for k,name in [('bytes','bytes'),('and','products'),('xor','xors'),('pins','pins'),('outputs','taps')]:
                assert int(row[name])==stats[k]
    rows=growth_rows()
    figs=dict(pipeline=pipeline(),collision=collision(),junction=junction(),growth=growth(rows),gates=gates(nets),turns=turns())
    page=(HERE/'page.html.in').read_text()
    for key,svg in figs.items():
        (HERE/(key+'.svg')).write_text(svg+'\n')
        assert '@'+key+'@' in page
        page=page.replace('@'+key+'@',svg)
    data=dict(nets=nets,growth=rows,receipts=native_rows())
    compact=json.dumps(data,separators=(',',':')).replace('</','<\\/')
    page=page.replace('@data@',compact).replace('@bench@',(HERE/'bench.js').read_text())
    (HERE/'index.html').write_text(page)
    print('Offline atlas regenerated with six SVG plates')

if __name__=='__main__':
    main()
