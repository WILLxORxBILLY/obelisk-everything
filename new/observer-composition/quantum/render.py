"""Browser regression tests and vector plates. No server, network or prior browser state."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import os,json
out=Path(os.getenv('FIGDIR','evidence'))
out.mkdir(exist_ok=True,parents=True)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    print('Offline Chromium',b.version)
    c=b.new_context(offline=True,viewport={'width':1380,'height':1000})
    p=c.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_default_timeout(3200)
    p.set_content(Path('index.html').read_text())
    run=p.evaluate
    assert not errors,errors
    def sheet(n):
        p.keyboard.press(str(n))
        assert run('tab')==n-1
    def button(k,v):
        p.locator(f'aside button[data-k="{k}"][data-v="{v}"]').click()
    def check(t):
        assert t in p.locator('article').inner_text(), (t,p.locator('article').inner_text()[-430:])
    check('k = 4')
    button('t',75)
    check('k = 3')
    p.locator('#t').focus()
    p.keyboard.press('ArrowLeft')
    check('k = 4')
    p.keyboard.press('End')
    assert run('q.t')==100
    sheet(2)
    check('-2.00')
    p.locator('svg [data-v="1"]').click()
    assert run('q.pair')==1
    sheet(3)
    button('act',0)
    button('act',0)
    assert run('[q.k,q.b]')==[4,0]
    check('(2, 0)')
    for i in range(16):
        run(f'update("jump",{i})')
        assert run('Number($("#jump").value)')==i
    sheet(4)
    check('blocked')
    button('field',1)
    check('exists')
    button('field',2)
    check('exists')
    sheet(5)
    for i in range(3):
        button('toggle',i)
        check('2 points')
        button('toggle',i)
        check('empty')
    sheet(6)
    check('0.14286')
    assert run("document.querySelectorAll('svg circle').length")==30
    for i in range(101):
        run(f'update("p",{i})')
    check('1.00000')
    sheet(7)
    check('16 / 16')
    button('mode',0)
    check('9 / 16')
    button('scale',1)
    check('2 / 4')
    sheet(8)
    check('0.1111')
    check('-0.5000')
    button('aux',0)
    check('no')
    button('aux',2)
    check('yes')
    run('update("edges",6)')
    check('no')
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['roster']['joint'])==16
        else:assert data.startswith('<svg') and '<desc>' in data
    p.locator('#reset').click()
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,9):
            sheet(i)
            assert run('document.documentElement.scrollWidth')<=w,(w,i)
            assert run('document.querySelectorAll("svg text").length')>=7
            assert run('[...document.querySelectorAll("svg text")].every(e=>{let r=e.getBBox();return r.x>=0 && r.y>=0 && r.x+r.width<=760 && r.y+r.height<=456})'),(w,i)
    print('48 layouts, live thresholds, all 16 normal forms, 3 conflicting pairs, slider sweep, keyboard and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:41px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,9):
        sheet(i)
        if i==3:run("update('jump',4)")
        if i==4:run("update('keep',2)")
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 46 | The common reference','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('8 single-page vector plates. Browser checks passed.')
    b.close()
