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
    for name in ['stable','triple','disk','pool','pack']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        assert 'NaN' not in svg
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg

    for u,v,w in product(range(1,6),range(6),range(6)):
        d,q=page.evaluate("([u,v,w])=>{$('uu').value=u;$('vv').value=v;$('ww').value=w;return triple()}",[u,v,w])
        assert (d>0)==(v*w!=0 and not (u==v==w)) and q<=math.exp(-3*d)+1e-12
    for t,c in product(range(1,41),range(1,21)):
        e,w=page.evaluate("([t,c])=>{$('tilt').value=t;$('cnt').value=c;return stable()}",[t,c])
        x=.5+t/100
        B=math.log(2)+2*(x*math.log(x)+(1-x)*math.log(1-x))-math.log(x*x+(1-x)**2)
        assert abs(e-B*c/40)<1e-14 and w==min(t/100,c/40)
    for a,b,c in product(range(-100,101,25),range(-100,101,25),range(0,101,20)):
        v,g,h=page.evaluate("([a,b,c])=>{$('aa').value=a;$('bb').value=b;$('pp').value=c;return disk()}",[a,b,c])
        assert 0<=v<=1 and h<=g+1e-12
    page.locator('#sharp').click()
    v,g,h=page.evaluate('disk()')
    assert abs(g-h)<1e-12
    for a,b in product(range(4),repeat=2):
        P,I=page.evaluate("([a,b])=>{$('ra').value=a;$('cb').value=b;return pool()}",[a,b])
        assert P==math.factorial(3+a)//math.factorial(a+b)*(math.perm(3+a+b,3)**2)*math.factorial(3+b)
        assert I>=-1e-12
    for n,k in product(range(4,17,2),range(1,12)):
        s,ok=page.evaluate("([n,k])=>{$('side').value=n;$('step').value=k;return pack()}",[n,k])
        assert s*10>=2*n*n and ok
    fits()
    page.set_viewport_size({'width':360,'height':760})
    assert page.evaluate("document.body.scrollWidth<=360")
    assert not errors,errors
    browser.close()
    print('800 tilts, 486 posterior laws, sharp preset, 16 pools, 77 packings, 180 triples, mobile and 5 exports passed')
