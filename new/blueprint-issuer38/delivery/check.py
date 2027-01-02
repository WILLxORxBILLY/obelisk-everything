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
    assert len(p.frames)==2 and p.locator('math').count()>45 and p.locator('main > figure').count()==3
    print('MathML expressions',p.locator('math').count(),'plates',p.locator('main > figure').count())
    a=p.frames[1]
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
        for bank in 'EU':
            a.select_option('#bank',bank)
            a.select_option('#mode','chain');a.click('#late');a.click('#scan')
            if len(sys.argv)>1 and w==1280 and bank=="E":a.locator("main").screenshot(path=str(Path(sys.argv[1])/"live.png"))
            assert 'Settled · split' in a.inner_text('#display')
            a.click('#undo');assert 'Effective now · 7' in a.inner_text('#display')
            a.click('#all');a.click('#scan');assert 'Settled · shared' in a.inner_text('#display')
            a.select_option('#mode','orbit');a.click('#split');a.click('#advance');a.click('#advance')
            assert 'Effective now · 1' in a.inner_text('#display') and '2 effective' in a.inner_text('#caption')
            a.select_option('#mode','old');a.click('#repeat');a.click('#repeat')
            assert '1 effective' in a.inner_text('#caption')
        assert a.evaluate('document.documentElement.scrollWidth<=innerWidth'),(w,a.title())
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        print(w,'responsive, both banks, last split, positive orbit, silent repeat and inverse passed')
    assert not errors,errors
    print('No external loads or page errors')
    browser.close()
