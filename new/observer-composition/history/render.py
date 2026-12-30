"""Build a self-contained inspector, test its controls offline, then export six plates."""
import json
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
from itertools import product
def load(path):
    return json.loads(Path(path).read_text())
data=dict(trees=load('trees.json'),examples=load('acquire/data.json')['examples'],levels=load('fibre/census.json')['4']['levels'],
          splits=load('split.json'),types=load('liftcounts/data.json')['types'])
page=Path('index.html')
page.write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))))
dest=Path('evidence')
dest.mkdir(exist_ok=True)
def choose(p,i,opts={}):
    p.evaluate('([page,opts])=>{document.activeElement.blur();s={...init,page,...opts};draw()}',[i,opts])
def inspect(p):
    assert p.evaluate('witnesses.map(([a,b])=>value(a).map((v,i)=>+(v!==value(b)[i])))')==[
        [0,0,0,1,1,1,1],[0,0,1,0,1,1,1],[0,0,0,0,0,1,1]]
    p.select_option('#ex','1')
    p.select_option('#look','1')
    assert p.locator('.pill').inner_text()=='Distinct'
    p.locator('nav button').nth(1).click()
    p.locator('#prev').click()
    assert p.evaluate('s.steps')==2
    p.locator('#next').click()
    assert p.evaluate('s.steps')==3
    for ex,h in enumerate([3,3,4]):
        for shift in (0,1):
            for t in range(h+1):
                choose(p,1,dict(ex=ex,steps=t,shift=shift))
                a,b=p.evaluate('witnesses[s.ex].slice(0,2)')
                for i,w in enumerate([a,b]):
                    expected=['·']*h
                    for j,letter in enumerate(w[:t]):
                        k=(t-j)%h if shift else 0
                        expected[k]='·ABC'['·ABC'.index(expected[k])^'·ABC'.index(letter)]
                    assert p.locator('.slot').nth(i).locator('em').all_inner_texts()==expected
    for z in data['examples']:
        for show in (0,1):
            choose(p,2,dict(y=z['y'],d=z['d'],show=show))
            assert p.locator('.pill').inner_text()==['Equal','Distinct'][show]
            assert p.evaluate('data.examples.filter(z=>z.d===s.d&&z.y===s.y).every(z=>[z.w,z.t].every(w=>act(w,15).every((a,i)=>a===(i?0:s.y))))')
    for r in data['splits']:
        for n in range(2,9):
            choose(p,3,dict(k=r['k'],n=n))
            actual=p.locator('.number').inner_text()
            assert int(actual.replace(',',''))==r['T'][n]*data['levels'][n]['max_fibre']
    p.locator('#k').focus()
    p.keyboard.press("Home")
    assert p.evaluate('s.k')==1 and '461,260,800' in p.locator('.number').inner_text()
    p.locator('nav button').nth(4).click()
    for access,same,back in product(range(2),range(3),range(3)):
        choose(p,4,dict(access=access,same=same,back=back))
        ok=access and (not same or not back or same==back==1)
        assert p.locator('.pill').inner_text()==('Tables exist' if ok else 'Impossible')
    for r in data['trees']:
        choose(p,5,{'y':r['y']})
        assert p.locator('svg circle').count()==len(r['visited'])
        assert p.locator('tr.same td').all_inner_texts()[1:]==[f"{r['classes']:,}",str(r['largest'])]
    print('All three retest trees and largest classes passed.')
    print('3 paired effects, 26 recorder stages, 90 panel states, 49 inverse schedules, all 18 realization contracts and keyboard controls passed.')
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
        for i,opts in [(j,{}) for j in range(6)]+[(0,{'ex':2}),(3,{'k':7}),(2,{'show':1,'d':15}),(4,{'same':2,'access':0})]:
            choose(p,i,opts)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w,opts)
            if w==390 and not opts:
                p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1190,height=1000))
    p.add_style_tag(content="""nav{display:none}main{padding:23px 30px}section{padding:19px}
        h1{font-size:37px;margin-top:13px}svg{max-height:218px}header{padding-bottom:9px}
        .controls{margin:10px 0}blockquote{margin-top:13px}footer{margin-top:11px}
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
    pdf.add_metadata({'/Title':'Obelisk | Which history survived?'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==6
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Six plates and one PDF.')
    b.close()
