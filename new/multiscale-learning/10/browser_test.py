"""Offline functional checks in headless Chromium against live grade turns."""
from playwright.sync_api import sync_playwright
from pathlib import Path
from native import grade,inc
import os
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'))
    for width in (360,768,1200):
        p=b.new_page(viewport=dict(width=width,height=920))
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('atlas.html').read_text())
        p.set_default_timeout(2500)
        def check(k,v):assert v in p.locator('#'+k).inner_text(),(k,v)
        def click(k):p.locator('#'+k).click()
        assert not errors,errors
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        check('worst','starts: 2.')
        p.locator('#count').fill('6')
        check('worst','starts: 1.')
        for probe,n in [('q',4),('top',1),('p0',2)]:
            p.select_option('#probe',probe)
            p.locator('#count').fill('16')
            check('worst',f'starts: {n}.')
        g=(1,2,8)
        for i in range(49):
            p.evaluate('i=>go(i*60)',i)
            check('grades',' · '.join(map(str,g)))
            check('bits',''.join(map(str,inc(g))))
            check('status','agrees')
            g=grade(g,(i%3,(i+1)%3))
        click('reset');click('lap')
        for mode,n in [('early',16),('absent',4)]:
            p.select_option('#mode',mode)
            check('period','lap '+str(n))
            if mode=='early':check('status','Mismatch')
        click('next');check('status','Mismatch')
        click('back');click('reset');click('play')
        p.wait_for_function("Number(document.getElementById('seek').value)>1")
        click('play')
        assert not errors,errors
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        p.close()
    b.close()
print('Atlas passed at 360, 768 and 1200 pixels')
