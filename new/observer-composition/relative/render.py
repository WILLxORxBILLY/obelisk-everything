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
    check('96 edges')
    button('apply',3)
    assert run('q.code')==0
    button('apply',2)
    assert run('q.code')==3
    p.locator('#angle').focus()
    p.keyboard.press('ArrowLeft')
    assert run('q.angle')==28
    sheet(2)
    check('4, 12')
    button('bank',1)
    check('11, 12')
    button('turn',34)
    check('11, 7')
    sheet(3)
    for i in range(2):
        button('bank',i)
        for j in range(48):
            run(f'update("code",{j})')
            assert run("document.querySelector('.read b').textContent===sign(P[q.code].Y)")
    sheet(4)
    for k in range(3):
        button('arm',k)
        check('no' if k else 'yes')
    sheet(5)
    button('mode',0)
    button('mode',1)
    check('54')
    sheet(6)
    button('depth',2)
    check('384')
    sheet(7)
    check('3,356')
    button('block',377)
    assert run('q.block')==377
    sheet(8)
    button('echo',17)
    assert run("[...document.querySelectorAll('.read b')].map(e=>e.textContent)")==['17 / 46','+1','0','same']
    assert run("['E','U'].every(b=>P.every(p=>p.counts[b]===p.grades[b].reduce((s,x,i)=>s+p.grades[b].slice(i+1).reduce((t,y)=>t+hit(x,y),0),0)))")
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['points'])==54
        else:assert data.startswith('<svg') and '<desc>' in data
    p.locator('#reset').click()
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,9):
            sheet(i)
            assert run('document.documentElement.scrollWidth')<=w,(w,i)
            assert run('document.querySelectorAll("svg text").length')>=5
            assert run('[...document.querySelectorAll("svg text")].every(e=>{let r=e.getBBox();return r.x>=0 && r.y>=0 && r.x+r.width<=760 && r.y+r.height<=456})'),(w,i)
    print('48 layouts, all 96 direct readings, contacts and drift, slider sweep, keyboard and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:41px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,9):
        sheet(i)
        if i==5:run("update('mode',0)")
        if i==6:run("update('bank',1)")
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 47 | The 24-cell','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('8 single-page vector plates. Browser checks passed.')
    b.close()
