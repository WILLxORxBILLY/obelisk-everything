"""Check both embedded programs, arithmetic and responsive layout."""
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
    p.set_content((here/'Report.html').read_text(),wait_until='load')
    assert len(p.frames)==3 and p.locator('math').count()>80 and p.locator('main > figure').count()==3
    print('MathML expressions',p.locator('math').count(),'plates',p.locator('main > figure').count())
    a,b=p.frames[1:]
    assert a.evaluate("ids.length===1637 && ids.every(j=>[...keys[j][1]].reduce(apply,1)===j)")
    print('All 1637 parity endpoints matched by the browser')
    for w in [320,390,768,1280]:
        p.set_viewport_size(dict(width=w,height=940))
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        for frame in [a,b]:
            assert len(frame.locator('body').inner_text())>500
            assert frame.evaluate('document.documentElement.scrollWidth<=innerWidth'),(w,frame.evaluate('[innerWidth,document.documentElement.scrollWidth]'))
        a.click('#all');assert 'Impossible' in a.inner_text('#desc')
        a.click('#none');assert 'Attainable' in a.inner_text('#desc')
        a.click('#start');a.click('#more');a.click('#demo');a.click('#prev')
        assert '426 / 427' in a.inner_text('#info')
        a.click('#end');assert 'Matched' in a.inner_text('#finish')
        b.click('#full');assert '17 independent' in b.inner_text('#compare')
        print('Parity, faults, reachability, stepper and grid controls',w)
        if len(sys.argv)>1 and w in [390,1280]:
            p.evaluate('scrollTo(0,0)')
            p.screenshot(path=str(Path(sys.argv[1])/('reader%d.png'%w)))
            a.locator('body').screenshot(path=str(Path(sys.argv[1])/('studio%d.png'%w)))
    assert not errors,errors[:2]
    browser.close()
