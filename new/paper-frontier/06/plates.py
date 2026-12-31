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
    for name in ['cost','walk','noisePlot','wilson']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        assert 'NaN' not in svg
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    import json
    cases=json.loads(Path('window.json').read_text())['cases']
    for n in (64,256,1024,4096,16384):
        for v in (0,4,20):
            e,l,b,_=page.evaluate("([n,v])=>{$('n').value=n;$('noise').value=v;return noise()}",[n,v])
            assert 0<e<=l<=1 and 0<b<=1.000001
            assert abs(float(cases[str(n)]['samples']['0']['endpoint'][0])-e)<1e-8
            fits()
    cnt=0
    for n in (4,6,10,14):
        for i,j in combinations(range(n-1),2):
            y=page.evaluate("([n,i,j])=>{$('bins').value=n;walk();$('row').value=i;walk();$('col').value=j;return walk()}",[n,i,j])
            d=j-i
            assert not any(map(any,y[:d]))
            assert y[d]==[math.comb(d,k-i)/2/4**d if i<=k<=j else 0 for k in range(n-1)]
            cnt+=1
        fits()
    page.locator('#orig').click()
    assert not any(page.evaluate('walk()')[2])
    for n in (64,256,1024,4096):
        for v in (.1,.363902,.6,.88,1):
            r,m,q=page.evaluate("([n,v])=>{$('order').value=n;$('fraction').value=v;return cost()}",[n,v])
            j=round(n*v)
            assert 1<=r<=j and m>=-1e-10 and q<0
            a,b=1,0
            for i in range(1,j):
                a,b=b,2*i*b+i*(n-i+1)*a
            assert abs((math.log(b)-j*math.log(n))/n-q)<1e-9
            fits()
    for n in (4,16,64,256):
        for a in (.1,1,2):
            x,y,z,t=page.evaluate("([n,a])=>{$('wn').value=n;$('amp').value=a;return wilson()}",[n,a])
            assert z>0 and abs(z-x-y)<1e-10 and .125<=t<=4
            fits()
    page.set_viewport_size({'width':360,'height':780})
    assert page.evaluate('document.body.scrollWidth<=360')
    assert not errors,errors
    browser.close()
    print(cnt,'walks, 20 restrictions, 15 noise cases, 12 Wilson settings and 4 exports')
