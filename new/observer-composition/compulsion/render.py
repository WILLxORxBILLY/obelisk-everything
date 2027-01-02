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
    p.set_default_timeout(2400)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    run=p.evaluate
    assert not errors,errors
    def sheet(i):run(f'reset({i},0)')
    assert run("""db.C.checks.every((r,i)=>{let [a,b,c]=triangle(i);return !( (winding(a,b)+winding(b,c)+winding(c,a)) % 2 )})""")
    assert run("""Object.values(db.banks).every(v=>[0,1,359,959].every(i=>[0,1,83,255].every(r=>[0,1].every(e=>{let t=[i,r,e];return state(v,db.R.loop,24,t)+''===[i,r,1-e]+''&&state(v,db.R.control,24,t)+''===t+''}))))""")
    p.get_by_text('Five',exact=True).click()
    assert run('S.m===1&&S.t===5')
    p.keyboard.press('2');p.locator('#val').fill('98')
    assert run('S.val===98')
    sheet(3)
    p.locator('[data-x="14"][data-y="8"]').click()
    p.get_by_text('Go to antipode').click()
    assert run("S.ix===14&&document.querySelector('.read div:nth-child(3) b').textContent==='3'")
    sheet(4)
    p.locator('[data-k="55"]').first.click()
    assert run('S.ix===55')
    p.keyboard.press('ArrowLeft')
    assert run('S.ix===54')
    sheet(5)
    p.get_by_text('Double',exact=True).click()
    assert run('S.t===2')
    sheet(6)
    p.locator('#home').fill('928')
    p.locator('#r').fill('15')
    assert run("S.home===928&&S.r===15&&document.querySelector('.read div:nth-child(1) b').textContent==='928'")
    for t in range(2):
        run(f'reset(7,{t})')
        assert run("document.querySelector('.read div:nth-child(4) b').textContent==='36'")
        p.get_by_text("Control",exact=True).click()
        assert run("document.querySelector('.read div:nth-child(4) b').textContent==='0'")
        p.locator('#sub').fill('2')
        assert run('S.sub===2')
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['F'])==12
        else:assert data.startswith('<svg') and '<desc>' in data
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,8):
            sheet(i)
            assert run('document.documentElement.scrollWidth')<=w,(w,i)
            assert run('document.querySelectorAll("svg text").length')>=5
            bad=run('[...document.querySelectorAll("svg text")].filter(e=>{let r=e.getBBox();return r.x<0||r.y<0||r.x+r.width>760||r.y+r.height>456}).map(e=>e.textContent)')
            assert not bad,(w,i,bad)
    print('42 layouts, controller, certificate, keyboard, click, sliders and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:41px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,8):
        sheet(i)
        if i==3:run("ui('bank',1)");p.get_by_text("Go to antipode").click()
        if i==5:run('ui("bank",1)')
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 50 | The sign of an encounter','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('7 single-page vector plates. Browser checks passed.')
    b.close()
