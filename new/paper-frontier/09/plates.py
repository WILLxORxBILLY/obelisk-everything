from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
import json,shutil
assert __debug__
W,S,J=[json.loads(v)for v in [Path('wedges.json').read_text(),Path('checks.log').read_text().splitlines()[-1],Path('joint.json').read_text()]]
source=Path('studio.html').read_text().replace('DATA_HERE',json.dumps([W,S,J],separators=(',',':')))
Path('lab.html').write_text(source)
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page(viewport={'width':1100,'height':900})
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(source)
    def fits():
        assert not errors,errors
        assert page.evaluate("""() => Array.from(document.querySelectorAll('svg text')).every(x=>{
          const b=x.getBBox();return b.x>=0 && b.y>=0 && b.x+b.width<=960 && b.y+b.height<=x.ownerSVGElement.viewBox.baseVal.height
        })""")
        assert 'NaN' not in page.content()
    fits()
    for name in ['wall','edges','design']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    for i,w in enumerate(W):
        page.select_option('#mass',str(i))
        for j,(_,_,v) in enumerate(w['tests']):
            page.select_option('#test',str(j))
            assert f'{v:,}' in page.locator('#wall').text_content()
            fits()
    for mode in S:
        for t in '01':
            page.select_option('#mode',mode)
            page.select_option('#tick',t)
            for _ in range(2):
                page.locator('#scale').click()
                fits()
    for i,r in enumerate(J['rows']):
        page.select_option('#bits',str(i))
        for j in range(len(J['bases'])):
            page.select_option('#basis',str(j))
            assert page.locator('#design').text_content().count('read')==10
            fits()
    page.set_viewport_size({'width':360,'height':780})
    assert page.evaluate('document.body.scrollWidth<=360')
    assert not errors,errors
    browser.close()
    print(sum(len(w['tests'])for w in W),'moment views, 12 spectral views, 98 basis views, mobile and downloads')
