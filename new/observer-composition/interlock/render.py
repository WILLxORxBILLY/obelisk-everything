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
    def sheet(i,k=1):run(f'reset({i},{k})')
    for k in range(2):
        sheet(1,k)
        p.get_by_role("button",name="B",exact=True).click()
        assert run("$('.read div:last-child b').textContent==='8'")
        p.keyboard.press('4')
        p.get_by_role("button",name="Farthest").click()
        assert run('db.metric[b][S.t]')==9-k
        p.locator('#t').fill('100')
        assert run('S.t===100')
    assert run("""Object.entries(db.prefixes).every(([name,z])=>{
       let v=z.initial,h=0
       for(let q of parse(z.word)){let u=write(v,q);if(!cmp(v,u))h++;v=u}
       return h===z.hits&&cmp(v,z.output)
    })""")
    for k in range(3):
        sheet(7,k)
        assert run("$('.read div:nth-child(3) b').textContent==='1'")
        p.get_by_text('End',exact=True).click()
        assert run("$('.read div:nth-child(3) b').textContent==='0'")
        p.get_by_text('Drop first hit').click()
        assert run("$('.read div:last-child b').textContent!=='0'")
        p.get_by_text('Restore',exact=True).click()
        p.get_by_text('Grant',exact=True).click()
        assert run('S.del===-1&&S.m===1')
        for n in range(4):
            run(f"ui('m',{n})")
            assert run("$('.read div:last-child b').textContent==='0'")
    sheet(8)
    p.get_by_text('Anonymous',exact=True).click()
    assert run('S.ix===2')
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['metric']['grams'])==1242
        else:assert data.startswith('<svg') and '<desc>' in data
    p.keyboard.press("9")
    assert run("S.page===9&&b==='E'&&$('.read div:nth-child(2) b').textContent==='6'")
    for label in ['Join','Fork']:
        p.get_by_role('button',name=label,exact=True).click()
        assert run("$('.read div:nth-child(2) b').textContent==='8'")
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,10):
          for k in range(3 if i in (3,6,7) else 1 if i==9 else 2):
            sheet(i,k)
            assert run('document.documentElement.scrollWidth')<=w,(w,i)
            assert run('document.querySelectorAll("svg text").length')>=5
            bad=run('[...document.querySelectorAll("svg text")].filter(e=>{let r=e.getBBox();return r.x<0||r.y<0||r.x+r.width>760||r.y+r.height>456}).map(e=>e.textContent)')
            assert not bad,(w,i,bad)
    print('120 layouts, jump and interruption, all marks, keyboard, click, sliders and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:41px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,10):
        sheet(i,[1,0,0,1,0,2,0,1,0][i-1])
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 52 | Can the eight enforce their own rule?','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('9 single-page vector plates. Browser checks passed.')
    b.close()
