from pathlib import Path
from playwright.sync_api import sync_playwright
from shared import price
import shutil
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('shared.html').read_text())
    for width in (350,760,1280):
        p.set_viewport_size(dict(width=width,height=920))
        for k in (1,9,10,24,31,32,100,500,1000000):
            p.fill('#k',str(k))
            assert p.evaluate('calc()')==price(k)['observations']
            for d in (0,1,4,25):
                assert p.evaluate("d=>{document.getElementById('lag').value=d;return lead()}",d)==max(3*k+2,3*k+(k+d)//(d+1))
            p.locator('#blocks button').last.click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        p.fill('#k','-1')
        assert p.inner_text('#err')
        for s,h,t in [(0,50,50),(100,0,0),(50,50,100),(87,91,17)]:
            ans=p.evaluate("([s,h,t])=>{for(let [i,v] of [['size',s],['vis',h],['alpha',t]])document.getElementById(i).value=v;return budget()}",[s,h,t])
            assert ans==[min(s,h),max(0,s+h-100),5+1200/(400-t)]
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors
    b.close()
