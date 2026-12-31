from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
from itertools import combinations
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
    for name in ['moment','signal','basis']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        assert 'NaN' not in svg
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    import json
    for key in ('finite','orders','signals'):
        assert page.evaluate(key)==json.loads(Path(key+'.json').read_text())
    for key,p in json.loads(Path('orders.json').read_text()).items():
        for use in [True,False]:
            v=page.evaluate("([k,b])=>{$('case').value=k;$('odd').checked=b;return moments()}",[key,use])
            if use:assert v==p['order']
            if not use and key=='parity':assert v==6
            fits()
    for n,r in json.loads(Path('signals.json').read_text()).items():
        for key in r:
            for t in [20,50,100]:
                v=page.evaluate("([n,k,t])=>{$('bins').value=n;$('kind').value=k;$('horizon').value=t;return signal()}",[n,key,t])
                assert v==int(n)**2*t//200
                fits()
                assert 'NaN' not in page.locator('#signal').inner_html()
    for p in json.loads(Path('finite.json').read_text()):
        v=page.evaluate("([q,n])=>{$('q').value=q;basis();$('n').value=n;return basis()}",[p['Q'],p['n']])
        assert v==len(p['basis'])
        fits()
    page.set_viewport_size({'width':360,'height':780})
    assert page.evaluate('document.body.scrollWidth<=360')
    assert not errors,errors
    browser.close()
    print('8 moment views, 54 time windows, 13 finite designs, mobile bounds and 3 downloads')
