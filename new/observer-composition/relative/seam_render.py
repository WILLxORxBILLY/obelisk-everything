"""Verify the exported table, interaction and vector print."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfReader
import os,json
out=Path(os.getenv('FIGDIR','evidence'))
out.mkdir(exist_ok=True,parents=True)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    p=b.new_context(offline=True,viewport={'width':1380,'height':1000}).new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_default_timeout(3400)
    p.set_content(Path('seam.html').read_text())
    run=p.evaluate
    assert run('db')==json.loads(Path('seam.json').read_text())
    assert run("""()=>['E','U'].every(n=>db[n].every((r,i)=>{
      mask=i;bank=n;render();
      return r.d===1-(bit(0)^bit(1)^bit(2)) && r.grades[0].join()==r.grades[46].join()
      && seams.every((s,k)=>(join(r.word,s)^join(db[n][0].word,s))===bit(k))
      && r.counts.join()==db[n][0].counts.join()
      && [...document.querySelectorAll('[data-k=at]')].map(t=>t.lastChild.textContent).join('')===r.word
      && $('.read div:nth-child(2) b').textContent===(r.d?'+1':'0')
    }))""")
    p.locator('#reset').click()
    p.locator('[data-bit="2"]').click()
    assert run('mask')==0
    p.keyboard.press('3')
    p.locator('[data-k="at"][data-i="46"]').click()
    assert run('[mask,cut]')==[4,46]
    p.locator('#reset').click()
    for w in [320,390,760,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        assert run('document.documentElement.scrollWidth')<=w,w
    p.pdf(path=str(out/'seam.pdf'),print_background=True,prefer_css_page_size=True)
    pdf=PdfReader(out/'seam.pdf')
    assert len(pdf.pages)==1 and 'OBELISK' in ''.join(pdf.pages[0].extract_text().split())
    assert not errors,errors
    b.close()
print('Six seams verified on 128 histories, six layouts and one vector plate.')
