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
    for name in ['stairs','joint','color','mass','bigon','triangle']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        assert 'NaN' not in svg
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    for n in range(2,19):
        for r in range(1,n):
            a,b,c=page.evaluate("([n,r])=>{$('order').value=n;stairs();$('res').value=r;return stairs()}",[n,r])
            assert a==4*n and b<=c and (b==a)==(n%min(r,n-r)==0)
    for p,h in product(range(0,101,2),range(0,181,30)):
        q,t=page.evaluate("([p,h])=>{$('weight').value=p;$('angle').value=h;return joint()}",[p,h])
        assert abs(t-1)<1e-12 and abs(q*12-1-2*((p/100)**2+(1-p/100)**2))<1e-12
    assert page.evaluate('color()[0]')==2
    for i in range(15):
        page.locator('#e'+str(i)).click()
        m,v=page.evaluate('color()')
        assert m>=2 and .75*(30-m)<=v<=22.5
    page.locator('#reset').click()
    assert page.evaluate('color()[0]')==2
    import json
    for n,vals in json.loads(Path('exact.json').read_text())['relative'].items():
        for c,V in zip((1500,1750),vals):
            a,_=page.evaluate("([n,c])=>{$('size').value=n;$('amp').value=c;return mass()}",[n,c])
            assert abs(a-math.log(V))<1e-10
    for k,expected in json.loads(Path('exact.json').read_text())['triangle'].items():
        r=page.evaluate("k=>{$('triK').value=k;return triangle()}",k)
        assert abs(r-expected)<1e-10
    for k in range(1,31):
        c=page.evaluate("k=>{$('charge').value=k;return bigon()}",k)
        assert abs(c*math.factorial(k)**2/math.comb(2*k,k)-1)<1e-12
    fits()
    page.set_viewport_size({'width':360,'height':760})
    assert page.evaluate("document.body.scrollWidth<=360")
    assert not errors,errors
    browser.close()
    print('153 powers, 357 states, 15 edits, 6 degree laws, 30 moment checks, 4 triangle sums and 6 exports passed')
