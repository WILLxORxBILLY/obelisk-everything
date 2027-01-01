from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    q=b.new_page(viewport={'width':1190,'height':950},offline=True)
    errors=[]
    q.on('request',lambda r:errors.append(r.url))
    q.on('pageerror',lambda e:errors.append(str(e)))
    q.set_content(Path(__file__).with_name('Report-27.html').read_text())
    print('HTML',q.locator('math').count(),'math blocks',q.locator('svg').count(),'vector plates')
    assert q.locator('math').count()>24
    assert not q.evaluate("Array.from(document.links).filter(x=>x.hash && x.getAttribute('href').startsWith('#')&&!document.getElementById(x.hash.slice(1))).map(x=>x.hash)")
    print('Report rendered offline')
    for w in [1280,700,390,320]:
        q.set_viewport_size({'width':w,'height':920})
        print(w,q.evaluate('document.documentElement.scrollWidth'))
        assert q.evaluate('document.documentElement.scrollWidth')==w
    q.set_viewport_size({"width":1350,"height":970})
    assert q.locator("svg").count()==2
    child=q.frame_locator("iframe")
    def match(t):assert t in child.locator('#status').inner_text()
    def click(i):child.locator('#'+i).click()
    match('180 words')
    click('step1')
    click('undo')
    match('180 words')
    click('original')
    match('44 words')
    click('swap')
    match('14 words')
    click('zero')
    match('0 words')
    print('Embedded atlas passed predecessor, undo, original, sign exchange and empty support controls')
    q.evaluate("window.scrollTo(0,0)")
    import sys
    if len(sys.argv)>1:q.screenshot(path=sys.argv[1])
    assert not errors,errors
    b.close()
