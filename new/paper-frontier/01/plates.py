from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
from itertools import product
from math import isclose
import shutil

with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page(viewport={'width':1100,'height':900})
    errors=[]
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.set_content(Path('lab.html').read_text())
    page.click('#more')
    page.uncheck('#three')
    for name in ('spin','weyl','response','detector'):
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        Path(name+'.svg').write_text(svg+'\n')
    for mix in [0,50,100]:
        page.evaluate('i=>{el("mix").value=i;el("reset").click()}',mix)
        assert isclose(page.evaluate('drawSpin()[0]'),.6)
        page.click('#more')
        assert isclose(page.evaluate('drawSpin()[0]'),(5+2*mix/100)/9)
        for seq in product([0,1],repeat=4):
            result=page.evaluate("""s=>{el("reset").click()
              for(let i of s){let b=el(i?"more":"less"); if(b.disabled)return null;b.click()}
              return drawSpin()}""",seq)
            if result: assert result[sum(seq)+1]==1 and sum(result)==1
    for d,h in product(range(2,17),range(8)):
        a,b,c=page.evaluate('([d,h])=>{el("dim").value=d; el("shift").value=h;return drawWeyl()}',[d,h])
        assert a==(d if d%2 else d//2)**2 and (b==c)==(h%2==0)
    for both in (False,True):
        found=set()
        for k,j in product(range(2),range(16)):
            u,v,n=page.evaluate('([a,b,c])=>{el("three").checked=a;el("k").value=b;el("j").value=c;return drawResponse()}',[both,k,j])
            assert u==(k+j)%16 and v==(k+9*j)%16 and n==2-int(both)
            found.add((u,v if both else None))
        assert len(found)==(32 if both else 16)
    for m,count in enumerate([2,0,36]):
        assert page.evaluate("i=>{el('mode').value=i; return drawDetector()}",m)==count
    page.set_viewport_size({'width':380,'height':790})
    assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert page.evaluate('Array.from(document.querySelectorAll("svg text")).every(t=>{let b=t.getBBox();return b.x>=0 && b.x+b.width<=960})')
    assert 'NaN' not in page.content() and not errors, errors
    browser.close()
print("4 vector plates, 3 detector matrices, 48 depletion paths including refusals, 120 Weyl settings, 64 response settings, mobile bounds OK")
