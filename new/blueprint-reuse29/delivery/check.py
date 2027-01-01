from pathlib import Path
import sys,os,shutil
from playwright.sync_api import sync_playwright
here=Path(__file__).resolve().parent
with sync_playwright() as ps:
    browser=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=browser.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url) if r.url.startswith('http') else None)
    p.set_content((here/'Alpha.html').read_text(),wait_until='load')
    assert len(p.frames)==3 and p.locator('math').count()>50
    print('MathML expressions',p.locator('math').count(),'plates',p.locator('main > figure').count())
    for w in [320,390,760,1280]:
        p.set_viewport_size(dict(width=w,height=940))
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        for frame in p.frames[1:]:assert len(frame.locator('body').inner_text())>500
        for i in range(8):
            for j in range(3):
                b=p.locator('button').nth(j)
                if int(b.inner_text()[-1])!=i>>j&1:b.click()
            assert p.locator('#status').inner_text().startswith('One')==((i>>2)==((i>>1)&i&1))
        print('All eight gate judgments and both frames',w)
        if len(sys.argv)>1 and w in [390,1280]:
            p.evaluate('scrollTo(0,0)')
            p.screenshot(path=str(Path(sys.argv[1])/('reader%d.png'%w)))
    assert not errors,errors[:2]
    browser.close()
