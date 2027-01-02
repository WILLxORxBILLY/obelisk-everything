"""Offline controls and dataflow against the scalar comparison implementation."""
from playwright.sync_api import sync_playwright
from pathlib import Path
from audit import ref,track,read
import os,json
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'))
    for width in (360,768,1200):
        p=browser.new_page(viewport=dict(width=width,height=980));errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('atlas.html').read_text())
        p.set_default_timeout(2500)
        def check(k,v):assert v in p.locator('#'+k).text_content(),(k,v)
        def click(k):p.locator('#'+k).click()
        assert not errors,errors
        check('periods','Grades 16 · Marks 32')
        for g in [(1,2,8),(1,2,1),(1,1,0),(0,0,0),(255,255,255)]:
            p.select_option('#examples',','.join(map(str,g)))
            for row in ref(g):
                click('turn')
                check('actual',' · '.join(map(str,row)))
                check('match','Agrees')
        p.select_option('#examples','1,1,0')
        check('periods','Grades 1 · Marks 1')
        p.select_option('#design','borrow')
        check('periods','Grades 1 · Marks 2')
        for g,ps,n in json.load(open('audit.json'))['challenges']:
            for k,v in zip('ABC',g):p.locator('#'+k).fill(str(v))
            click('seed button')
            assert p.evaluate('record.slice(0,54).map(e=>e.active)')==track(g,read())[1]
            click('lap')
            check('actual',' · '.join(map(str,ps[-1])))
        p.select_option('#examples','1,2,8')
        p.select_option('#fault','0,2')
        click('turn');check('match','Mismatch')
        click('zero');click('next');click('back');click('play')
        p.wait_for_function("Number(document.getElementById('pos').value)>2")
        click('play')
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert not errors,errors
        p.close()
    browser.close()
print('Atlas checks passed at 360, 768 and 1200 pixels')
