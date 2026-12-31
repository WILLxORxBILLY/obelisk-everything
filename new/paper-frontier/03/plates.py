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
    for name in ['seam','latin','cells']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        assert 'NaN' not in svg
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    for n in range(3,17):
        for j in range(n):
            a=page.evaluate("([n,j])=>{$('sites').value=n;seam();$('miss').value=j;return seam()}",[n,j])
            r=sum((x-a[i-1])**2 for i,x in enumerate(a))/sum(x*x for x in a)
            assert abs(r-4*math.sin(math.pi/(4*n-4))**2)<1e-12
            assert a[2*j+1]==a[2*j-1]==0
        fits()
    for k,u,v in product(range(1,9),(1,32,70,99),(1,46,86,99)):
        a,b,c=page.evaluate("([k,u,v])=>{$('k').value=k;$('u').value=u;$('v').value=v;return latin()}",[k,u,v])
        assert a<=b+1e-12 and b<=c+1e-12
        def law(x):return [(k+x/100)/(k*(k+1))]*k+[(1-x/100)/(k+1)]
        p,q=law(u),law(v)
        z=[sum(x*q[(i-j)%(k+1)] for j,x in enumerate(p)) for i in range(k+1)]
        assert abs(c+sum(x*math.log2(x) for x in z))<1e-12
    for n in range(2,21):
        b=page.evaluate("n=>{$('size').value=n;return cells()}",n)
        assert abs(b-sum((-1)**j*math.perm(n,j)/n**j for j in range(n+1))**2)<1e-12
    fits()
    page.set_viewport_size({'width':360,'height':760})
    assert page.evaluate("document.body.scrollWidth<=360")
    assert not errors,errors
    browser.close()
    print('133 seam orbits, 128 cyclic sums, 19 projections and 3 exports checked')
