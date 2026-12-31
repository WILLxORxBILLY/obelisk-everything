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
    for name in ['designPlot','timePlot','pricePlot']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        assert 'NaN' not in svg
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    import json
    from fractions import Fraction
    bench=json.loads(Path('bench.json').read_text())
    late=json.loads(Path('late.json').read_text())
    for k in bench['six']:
        for q,r in bench['lattice'].items():
            for b in (5,9,16):
                ok=page.evaluate("([k,q,b])=>{$('design').value=k;$('mass').value=q;$('bits').value=b;return design()}",[k,q,b])
                assert ok==(Fraction(r['sizes'][k]['gap'])>Fraction(2,2**b))
                fits()
    for n in range(4,18):
        page.evaluate("(n)=>{$('bins').value=n;timing()}",n)
        page.locator('#corner').click()
        g=page.evaluate('timing()')
        p=late[str(n-1)]
        t,i=p['probes'][1]
        assert g[t][i]==float(Fraction(p['gap']))
        fits()
        if n<=13:
            page.evaluate("(n)=>{$('size').value=n;prices()}",n)
            fits()
        for a,b in combinations(range(n-1),2):
            g=page.evaluate("([a,b])=>{$('a').value=a;timing();$('b').value=b;return timing().slice(0,b-a+1)}",[a,b])
            assert not any(map(any,g[:-1]))
            assert g[-1]==[math.comb(b-a,i-a)/2/4**(b-a)if a<=i<=b else 0 for i in range(n-1)]
    page.locator('#origin').click()
    g=page.evaluate('timing()')
    assert g[1][1]==.125 and not any(g[2])
    page.set_viewport_size({'width':360,'height':780})
    assert page.evaluate('document.body.scrollWidth<=360')
    assert not errors,errors
    browser.close()
    print('72 error tests, 14 peaks, 10 price selections, 679 squares, 3 SVG exports')
