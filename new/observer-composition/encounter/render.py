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
    def sheet(i,k=0):run(f'reset({i},{k})')
    assert run("""db.states.every(z=>{
      const G=graph(z.roster),W=walks(G)
      return offers.filter(e=>test(G,W,e)).join()==z.left.map(x=>x.join('')).join()&&
       I.filter(i=>db.marks.includes(W[6][i])).join()==z.mark.join()
    })""")
    for k in range(3):
        sheet(8,k)
        assert run('S.page===8')
        p.get_by_text('Return',exact=True).click()
        assert run("document.querySelector('.read div:nth-child(2) b').textContent==='1'")
        p.locator('aside button').filter(has_text="Undo").first.click()
        assert run("document.querySelector('.read div:nth-child(2) b').textContent==='0'")
        p.get_by_text('Start',exact=True).click()
        p.locator('aside .row:nth-of-type(3) button').first.click()
        assert run('S.seq.length===1')
    sheet(1)
    p.get_by_text('Isolated',exact=True).click()
    assert run('S.t===6')
    p.locator('[data-k="3"]').click()
    assert run('S.t===3')
    p.keyboard.press('2')
    p.locator('[data-e="01"]').first.click()
    p.locator('[data-e="20"]').first.click()
    assert run('S.route.length===1&&S.attempts===2')
    p.get_by_text('Undo last').click()
    assert run('S.route.length===2&&S.route.reduce(write,g).join()==g.join()')
    for k in range(3):
        sheet(2,k)
        run('parse(db.words[b]).forEach(offer)')
        assert run("S.route.length===11")
        run('parse(db.words[b]).reverse().forEach(offer)')
        assert run('S.route.length===22&&S.route.reduce(write,g).join()==g.join()')
        sheet(3,k)
        for t in range(12):
            run(f"ui('t',{t})")
            assert run("document.querySelector('.read div:last-child b').textContent==='0'")
        sheet(6,k)
        p.locator('[data-k="3"]').first.click()
        assert run('S.ix===3')
        sheet(7,k);p.locator('#more').fill("7")
        assert run("S.more===7")
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['states'])==35
        else:assert data.startswith('<svg') and '<desc>' in data
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,9):
          for k in range(3):
            sheet(i,k)
            assert run('document.documentElement.scrollWidth')<=w,(w,i)
            assert run('document.querySelectorAll("svg text").length')>=5
            bad=run('[...document.querySelectorAll("svg text")].filter(e=>{let r=e.getBBox();return r.x<0||r.y<0||r.x+r.width>760||r.y+r.height>456}).map(e=>e.textContent)')
            assert not bad,(w,i,bad)
    print('144 layouts, proposal and undo, all marks, keyboard, click, sliders and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:41px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,9):
        sheet(i,[0,1,2,1,0,2,0,0][i-1])
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 51 | When a return changes the next encounter','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('8 single-page vector plates. Browser checks passed.')
    b.close()
