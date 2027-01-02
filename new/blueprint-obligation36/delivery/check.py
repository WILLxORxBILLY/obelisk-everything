"""Check the embedded program, arithmetic and responsive layout."""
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
    p.set_default_timeout(60000)
    p.set_content((here/'Report.html').read_text(),wait_until='load')
    assert len(p.frames)==3 and p.locator('math').count()>80 and p.locator('main > figure').count()==3
    print('MathML expressions',p.locator('math').count(),'plates',p.locator('main > figure').count())
    a,r=p.frames[1:]
    assert p.locator('article').count()==7
    assert p.evaluate("""Array.from(document.querySelectorAll('nav a,.menu a')).every(l=>document.querySelector(l.hash))""")
    for w in [320,390,768,1280]:
        p.set_viewport_size(dict(width=w,height=940))
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        p.evaluate("window.scrollTo(0,0)")
        if len(sys.argv)>1 and w in (390,1280):
            p.screenshot(path=str(Path(sys.argv[1])/('reader'+str(w)+'.png')))
        if w<=768:
            zoom=p.locator('.zoom').first
            assert p.locator('figure > svg').first.bounding_box()['width']<w
            zoom.click()
            assert p.locator('figure > svg').first.bounding_box()['width']>=900
            zoom.click()
        a.click('#expose')
        assert 'visible difference at turn 2' in a.inner_text('#status')
        r.click('#wire');r.click('#repeat')
        t=r.inner_text('#receipts');r.click('#collision')
        assert r.inner_text('#receipts')==t
        r.click('#reset');r.click('#back');assert 'restored' in r.inner_text('#decoded')
        r.click('#law')
        for frame in (a,r):
            assert frame.evaluate('document.documentElement.scrollWidth<=innerWidth'),(frame.title(),w)
        for v,maxdelay in [('baseline',5),('rows',4)]:
            p.select_option('#design',v)
            for bank in ['U','E']:
                p.select_option('#source',bank)
                delays=p.evaluate("""Array.from(document.querySelectorAll('#stepper button'),b=>{b.click();return document.querySelectorAll('#traces tr').length})""")
                assert min(delays)==2 and max(delays)==maxdelay
                if v=='rows':assert delays==[2,4,3]*6
        p.locator('#stepper button').nth(1).click()
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        if len(sys.argv)>1 and w in (390,1280):
            p.locator('#clock').screenshot(path=str(Path(sys.argv[1])/('service'+str(w)+'.png')))
        print(w,'no overflow, signed exposure, repeated tag, restoration, all cuts and both controllers passed')
    assert not errors,errors
    print('No external loads or page errors')
    browser.close()
