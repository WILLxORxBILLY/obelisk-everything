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
    assert len(p.frames)==4 and p.locator('math').count()>80 and p.locator('main > figure').count()==4
    print('MathML expressions',p.locator('math').count(),'plates',p.locator('main > figure').count())
    c,a,r=p.frames[1:]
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
        c.click('#cold')
        assert c.locator('#cards b').all_text_contents()==['1','0','0','0']
        c.click('#perfect')
        assert 'split' not in c.inner_text('#answer')
        a.click('#reset')
        a.select_option('#n','10');a.click('#mixed')
        assert a.inner_text('#bits')=='101010101'
        a.click('#restore')
        assert 'Inverse verified' in a.inner_text('#return')
        r.click('#reset')
        assert r.locator('.miss').count()==5
        r.select_option('#w','race')
        assert r.locator('.miss').count()==0
        for frame in (c,a,r):
            assert frame.evaluate('document.documentElement.scrollWidth<=innerWidth'),(frame.title(),w)
        print(w,'no overflow, blind cancellation, mirror, ten-site return and pulse movement passed')
    assert not errors,errors
    print('No external loads or page errors')
    browser.close()
