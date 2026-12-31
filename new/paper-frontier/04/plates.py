from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
from itertools import product
import shutil, math
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page(viewport={'width':1100,'height':900})
    errors=[]
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.set_content(Path('lab.html').read_text())
    def fits():
        assert page.evaluate("""() => Array.from(document.querySelectorAll('svg text')).every(x=>{
          const b=x.getBBox();return b.x>=0 && b.y>=0 && b.x+b.width<=960 && b.y+b.height<=x.ownerSVGElement.viewBox.baseVal.height
        })""")
    fits()
    for name in ['mass','fibre']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        assert 'NaN' not in svg
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    for n in (64,256,1024,4096,16384):
        for t in (-9,-3,0,3,9):
            a,b=page.evaluate("([n,t])=>{$('n').value=n;$('t').value=t;return mass()}",[n,t])
            assert 0<a<=b<=1 and (n!=16384 or t or abs(a-.704738606323)<1e-8)
            fits()
    for x in range(101):
        page.evaluate("x=>{$('x').value=x;fibre()}",x)
        fits()
    page.set_viewport_size({'width':360,'height':760})
    assert page.evaluate('document.body.scrollWidth<=360')
    assert not errors,errors
    browser.close()
    print('25 window settings, 101 mixtures, 2 SVG exports')
