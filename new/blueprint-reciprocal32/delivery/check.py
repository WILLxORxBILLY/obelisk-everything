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
    p.set_default_timeout(60000)
    p.set_content((here/'Report.html').read_text(),wait_until='load')
    assert len(p.frames)==3 and p.locator('math').count()>80 and p.locator('main > figure').count()==3
    print('MathML expressions',p.locator('math').count(),'plates',p.locator('main > figure').count())
    a,b=p.frames[1:]
    assert p.locator('article').count()==10
    assert p.evaluate("""Array.from(document.querySelectorAll('nav a,.menu a')).every(l=>document.querySelector(l.hash))""")
    for w in [320,390,768,1280]:
        p.set_viewport_size(dict(width=w,height=940))
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        p.evaluate("window.scrollTo(0,0)")
        if len(sys.argv)>1 and w in (390,1280):
            p.screenshot(path=str(Path(sys.argv[1])/('reader'+str(w)+'.png')))
        a.locator('#presets button').first.click()
        assert a.locator('#outputs b').first.inner_text()=='8'
        a.locator('#presets button').last.click()
        assert a.locator('#outputs b').first.inner_text()=='1'
        b.click('[data-pair="5,0"]');assert b.locator('#q1').inner_text()=='(11, 5)'
        b.click('#apply');assert b.locator('#q1').inner_text()=='(5, 0)'
        b.click('#undo')
        b.select_option('#rot','01235674')
        assert b.locator('#metric1').inner_text()=='33'
        if len(sys.argv)>1 and w==1280:a.locator('main').screenshot(path=str(Path(sys.argv[1])/'lab.png'))
        print(w,'no overflow, packet inverse and mixer working')
    assert not errors,errors
    print('No external loads or page errors')
    browser.close()
