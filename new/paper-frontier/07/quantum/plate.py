from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil, math
from xml.etree import ElementTree as ET
with sync_playwright() as x:
    b=x.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=b.new_page()
    page.set_content(Path('spin.html').read_text())
    svg=page.locator('#plate').inner_html()
    ET.fromstring(svg)
    Path('spin.svg').write_text(svg+'\n')
    with page.expect_download() as d: page.locator('#export').click()
    assert d.value.path().read_text()==svg
    page.set_viewport_size({'width':385,'height':720})
    for i in range(11):
        for j in range(11):
            h,a,t=page.evaluate("([i,j])=>{$('r').value=i*10;$('p').value=j*10;return draw()}",[i,j])
            p=(10-i)/20
            z=1 if not p else 1+p*math.log2(p)+(1-p)*math.log2(1-p)
            assert abs(h-z)<1e-12 and abs(3*a-z)<1e-12 and abs(t-i*abs(j-5)/300)<1e-12
            assert page.evaluate("() => [...document.querySelectorAll('text')].every(t=>{let r=t.getBBox();return r.x>=0&&r.x+r.width<=960&&r.y>=0&&r.y+r.height<=421})")
    b.close()
print('121 spin and chirality settings, narrow width and SVG export passed')
