"""Exercise local inverse atlas, comparing displayed records to exact tables."""
import json,os
from pathlib import Path
from importlib.metadata import version
from playwright.sync_api import sync_playwright
assert __debug__
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    p=b.new_page(offline=True)
    p.set_default_timeout(3500)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    print('Chromium',b.version,'Playwright',version('playwright'))
    assert not errors,errors
    ev=p.evaluate
    def tab(s):p.locator('[data-tab='+s+']').click()
    def click(k):p.locator('#'+k).click()
    def choose(k,i):p.locator('#'+k).select_option(index=i)
    for w in (320,390,756,1160):
        for color in ('light','dark'):
            p.set_viewport_size(dict(width=w,height=1120));p.emulate_media(color_scheme=color)
            for s in ('fold','path','net','metric'):
                tab(s)
                assert ev('document.documentElement.scrollWidth<=innerWidth'),(w,color,s)
                assert ev('''[...document.querySelectorAll("section:not([hidden]) svg")].every(
                  s=>s.querySelectorAll('text').length>=5&&[...s.querySelectorAll("text")].every(e=>{
                  let t=e.getBoundingClientRect(),q=s.getBoundingClientRect();return t.left>=q.left&&t.right<=q.right&&t.top>=q.top&&t.bottom<=q.bottom}))'''),(s,color,w,errors)
                if os.getenv('SNAP') and (w,color) in [(320,'dark'),(1160,'light')]:
                    p.screenshot(path=os.environ['SNAP']+'/'+s+str(w)+'.png',full_page=True)
    tab('fold');assert p.locator('#choices .on').count()==32
    click('extra');assert p.locator('#choices .on').count()==2
    for i in range(10):
        choose('launch',i)
        assert p.locator('.bin.break').count()==0
    choose('launch',0);choose('extend',1)
    assert '295/8192' in p.locator('.bin.break').first.inner_text()
    tab('path');assert 'forever' in p.locator('#gauge').inner_text()
    choose('root',0);assert 'separate' in p.locator('#gauge').inner_text()
    tab('net')
    svg=p.locator('#models svg').first
    before=svg.inner_html();svg.press('ArrowRight');assert svg.inner_html()!=before
    click('reset');assert svg.inner_html()==before
    assert 'separate' in p.locator('#why').inner_text()
    for a,h in [(0,1),(1,0)]:
        choose('pair',a);choose('rule',h)
        assert ev('''()=>{for(let k=0;k<31;k++){
         $('probe').selectedIndex=k;for(let t=0;t<5;t++){
          $('tick').selectedIndex=t;network();let q=all('#models .stat b');
          if(q[0].textContent!==q[2].textContent||q[1].textContent!==q[3].textContent)return false
         }}return true}''')
    tab('metric');assert '-0.026298' in p.locator('#leanLab').inner_text()
    for i in range(6):choose('wave',i)
    assert not errors,errors
    b.close()
    print('UI 320/390/756/1160 light and dark. Ten calibration launches, two rooted paths, 310 paired states, six wave directions.')
