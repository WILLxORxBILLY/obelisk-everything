"""Build a self-contained inspector, test its controls offline, then export five plates."""
import json
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
from itertools import product
def load(path):
    return json.loads(Path(path).read_text())
trace=Path('../operational/packet/winner.txt').read_text().strip()
data=dict(limits=load('kit/capacity.json'),design=load('kit/design.json'),program=load('kit/program.json'),phys=load('physical/data.json'),
    chart=[sum(int(trace[(i+j)%512])<<j for j in range(9)) for i in range(512)])
page=Path('index.html')
page.write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))))
dest=Path('evidence')
dest.mkdir(exist_ok=True)
def choose(p,i,opts={}):
    p.evaluate('([page,opts])=>{document.activeElement.blur();s={...init,page,...opts};draw()}',[i,opts])
def inspect(p):
    p.click('#next')
    assert p.evaluate('s.root')==4
    p.press('#next','Enter')
    assert p.evaluate('s.root')==5
    p.click('#inspect')
    assert p.evaluate('s.control')==1
    for m in range(3):
        p.select_option('#mode',str(m))
        for i in range(8):
            choose(p,1,dict(mode=m,control=i//2,t=i%2))
            p.click('#undo')
            assert p.evaluate('s.t')==(i%2)^(i>=6)
            p.click('#undo')
            assert p.evaluate('s.t')==i%2
    assert p.evaluate('D.chart.every((q,i)=>simulate(q,D.program.circuit).q===D.chart[(i+1)%512])')
    assert p.evaluate('D.chart.every((q,i)=>simulate(q,D.program.circuit,1).q===D.chart[(i+511)%512])')
    choose(p,2)
    p.click('#reverse')
    assert p.evaluate('s.i')==1
    p.click('#apply')
    assert p.evaluate('s.i')==0
    choose(p,3)
    p.click('#loop')
    assert p.evaluate('s.x')==6
    for a in range(8):
        choose(p,4,dict(graph=a))
        assert ('fails' in p.text_content('.line'))==(a in [1,2,4])
    p.mouse.move(2,2)
    print('All 512 phases both directions, 3 words × 8 nonlinear inputs, 8 graphs, inverse and keyboard actions passed.')
with sync_playwright() as pl:
    b=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e: errors.append(str(e)))
    p.set_content(page.read_text())
    assert not errors,errors
    inspect(p)
    for w in [320,390,780,825,960,1240]:
        p.set_viewport_size(dict(width=w,height=930))
        for i,opts in [(j,{}) for j in range(5)]+[(1,{'mode':2,'gate':22}),(2,{'step':134}),(3,{'p':2}),(4,{'graph':7})]:
            choose(p,i,opts)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w,opts)
            if w==390 and not opts:
                p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1190,height=1000))
    p.add_style_tag(content="""nav,.go,#reset{display:none}main{padding:23px 30px}section{padding:19px}
        h1{font-size:37px;margin-top:13px}svg{max-height:218px}header{padding-bottom:9px}
        .controls{margin:10px 0}.note{margin-top:13px}footer{margin-top:11px}
        *{-webkit-print-color-adjust:exact}""")
    pdf=PdfWriter()
    for i in range(5):
        choose(p,i)
        height=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        print('Plate',i+1,'height',height)
        assert height<1000
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1190,height=height))
        doc=PdfReader(BytesIO(p.pdf(width='1190px',height=str(height+6)+'px',print_background=True)))
        assert len(doc.pages)==1
        assert 'OBELISK' in doc.pages[0].extract_text().upper()
        pdf.add_page(doc.pages[0])
    pdf.add_metadata({'/Title':'Obelisk | Inside a live turn'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==5
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Five plates and one PDF.')
    b.close()
