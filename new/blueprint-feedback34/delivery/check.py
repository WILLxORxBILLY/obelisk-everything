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
    c,a=p.frames[1:]
    assert p.locator('article').count()==9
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
        for b in 'EU':
            a.select_option('#bank',b)
            a.click('#reset')
            a.select_option('#bank',b)
            a.click('#undo')
            assert 'after inverse' in a.inner_text('#phase').lower()
            a.click('#bad')
            assert 'verdict has reversed' in a.inner_text('#warn')
        for which,n in [('clique',17),('near',15)]:
            c.click('#'+which)
            c.select_option('#x','8')
            c.select_option('#u','256')
            c.click('#wire div:last-child button:last-child')
            assert 'at position '+str(n) in c.inner_text('#result')
            assert '1 / 0' in c.inner_text('#result')
            c.click('#reset')
        print(w,'no overflow, both banks, two-error control and both graph circuits passed')
    assert not errors,errors
    print('No external loads or page errors')
    browser.close()
