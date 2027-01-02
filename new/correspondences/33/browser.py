from pathlib import Path
from playwright.sync_api import sync_playwright
import sys,shutil
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport=dict(width=1190,height=900));err=[]
    p.on('pageerror',lambda e:err.append(e))
    p.set_content(Path('Atlas.html').read_text())
    if len(sys.argv)>1:
        p.screenshot(path=sys.argv[1]+'.png')
        for i in range(2):
            p.locator('details').nth(i).evaluate('e=>e.open=true')
            p.locator('svg').nth(i).screenshot(path=sys.argv[1]+str(i)+'.png')
    assert 'Undetermined' in p.locator('#verdict').inner_text()
    assert p.evaluate('probe(4)&&!probe(7)')
    for i in range(5):
        p.locator('#history').select_option(index=i)
        assert p.locator('#stats strong').nth(3).inner_text()==str([1,0,1,0,1][i])
    p.locator('#history').select_option(index=0)
    p.locator('#cap').select_option(index=1)
    assert 'Exactly one' in p.locator('#verdict').inner_text()
    s=p.locator('#words').inner_html()
    p.locator('#body').select_option(index=1)
    assert s==p.locator('#words').inner_html()
    assert 'spare' in p.locator('#verdict').inner_text()
    p.set_viewport_size(dict(width=390,height=760))
    p.locator('#unit').click();assert 'survives' in p.locator('#pass').inner_text()
    p.locator('#prefix').click();assert 'excluded' in p.locator('#pass').inner_text()
    assert p.evaluate('document.documentElement.scrollWidth<=390')
    for s in range(33):
        t=p.evaluate("s=>{$('r').value=s;price();return Number(document.querySelectorAll('#meter strong')[2].innerText)}",s)
        assert t==next(k for k in range(1,40) if all(2*i%k for i in range(1,s//2+1)))
    assert not err,err
    b.close()
print('PASS five histories, spare, rival, 33 meter budgets, desktop and mobile')
