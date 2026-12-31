"""Build a self-contained inspector, test its controls offline, then export six plates."""
import json
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
from itertools import product
def load(path):
    return json.loads(Path(path).read_text())
data={k:load(f+'.json') for k,f in zip(['pointed','archive','bank','force','closure','packet','affine'],
        ['pointed','archive','bank/data','force/data','closure','packet/data','network/affine'])}
page=Path('index.html')
page.write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))))
dest=Path('evidence')
dest.mkdir(exist_ok=True)
def choose(p,i,opts={}):
    p.evaluate('([page,opts])=>{document.activeElement.blur();s={...init,page,...opts};draw()}',[i,opts])
def inspect(p):
    p.click('#turn')
    assert p.evaluate('s.x')==13
    p.press('#turn','Enter')
    assert p.evaluate('s.x')==5
    p.select_option('#load','0')
    assert 'Conflict' in p.inner_text('.cards')
    p.select_option('#g','0')
    assert 'Compatible' in p.inner_text('.cards')
    p.click('#tab1')
    p.click('#next')
    assert 'rank D = 0' in p.text_content('.line')
    tests=p.evaluate("""()=>{
        let n=0
        D.bank.cases.forEach((B,bank)=>B.actors.forEach((u,a)=>[0,1].forEach(g=>{
            const R=B[g?'guarded':'total']
            range(16).forEach(x=>{
                s={...init,bank,a,g,x}
                guard()
                act.turn()
                if(R.commands[a].after[R.syndrome[x]]!==R.syndrome[s.x])throw Error('syndrome')
                guard()
                act.turn()
                if(s.x!==x) throw Error('guard')
                v=''; c=''; n++
            })
        })))
        return n
    }""")
    for model,e in enumerate(data['closure']['examples']):
        for i,step in enumerate(e['steps']):
            choose(p,1,dict(model=model,round=i))
            assert f"{len(set(step))} →" in p.text_content('.line')
    for w,h,edge in product(range(3),range(5),range(4)):
        choose(p,2,dict(w=w,h=h,edge=edge))
        p.evaluate('act.swap()')
        assert p.evaluate('s.h')==data['force']['transitions'][edge][h]
    for k,side,point in product(range(7),range(2),range(2)):
        choose(p,3,dict(k=k,side=side,point=point))
        r=data['pointed' if point else 'archive'][k]
        assert f"{r['states']:,}" in p.inner_text('.cards')
        assert ', '.join(map(str,r['aaa'][side])) in p.text_content('.line')
    for t,chart,menu in product(range(10),range(3),range(2)):
        choose(p,4,dict(t=t,chart=chart,menu=menu,i=511))
        assert p.locator('svg rect').count()==512
        assert f"{512>>t} matching" in p.text_content('svg')
    p.click('#adv')
    assert p.evaluate('s.i')==0
    for mode,dec in product(range(3),range(2)):
        for step in range(6):
            choose(p,5,dict(step=step,mode=mode,dec=dec,i=413))
            assert str(510 if mode==2 else 264 if dec else 256)+' bits' in p.inner_text('.cards')
            p.evaluate('act.apply();draw();act.undo()')
            assert p.evaluate('s.i')==413
    print('Explorer checks',tests,'rank-four trials with undo, 60 swaps, 28 split inputs, all 60 menu windows and 36 affine prefix controls.')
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
        for i,opts in [(j,{}) for j in range(6)]+[(0,{'bank':2}),(3,{'k':6}),(4,{'chart':2}),(5,{'mode':1})]:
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
    for i in range(6):
        choose(p,i)
        height=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        print('Plate',i+1,'height',height)
        assert height<1000
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1190,height=height))
        doc=PdfReader(BytesIO(p.pdf(width='1190px',height=str(height+6)+'px',print_background=True)))
        assert len(doc.pages)==1
        assert 'OBELISK' in doc.pages[0].extract_text().upper()
        pdf.add_page(doc.pages[0])
    pdf.add_metadata({'/Title':'Obelisk | Can the record run?'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==6
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Six plates and one PDF.')
    b.close()
