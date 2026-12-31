"""Offline UI replay with native responses as reference."""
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
    def choose(k,v):p.locator('#'+k).select_option(v)
    def label(k):return p.locator('#'+k).inner_text()
    for w in (320,390,756,1160):
        for color in ('light','dark'):
            p.set_viewport_size(dict(width=w,height=1060))
            p.emulate_media(color_scheme=color)
            for s in ('pair','receipt','residual'):
                tab(s)
                assert ev('document.documentElement.scrollWidth<=innerWidth'),(w,color,s)
                assert ev('''[...document.querySelectorAll("section:not([hidden]) svg")].every(
                  s=>s.querySelectorAll('text').length===8&&[...s.querySelectorAll("text")].every(e=>{
                  let t=e.getBoundingClientRect(),q=s.getBoundingClientRect();return t.left>=q.left&&t.right<=q.right&&t.top>=q.top&&t.bottom<=q.bottom}))''')
                if os.getenv('SNAP') and (w,color) in [(320,'dark'),(1160,'light')]:
                    p.screenshot(path=os.environ['SNAP']+'/'+s+str(w)+'.png',full_page=True)
    tab('pair')
    svg=p.locator('#boards svg').first
    before=svg.inner_html()
    svg.press('ArrowRight');assert svg.inner_html()!=before
    click('home');assert svg.inner_html()==before
    trials=json.load(open('data/trials.json'))
    for menu in ['seven','five','extra','stable']:
        choose('menu',menu)
        for _ in range(p.locator('#masks button').count()):
            key=int(label('masks [aria-pressed=true]'))
            r=next(t for t in trials if t['h']==key)
            assert p.locator('#boards .stats b').all_inner_texts()==[x for g in ['cube','twin'] for v in [r['hits'][g]] for x in [''.join(map(str,v)),str(sum(v)),str(int(sum(v)==1)),str(sum(v)%2)]]
            click('step')
    choose('binding','decoy')
    assert p.locator('#boards .stats').nth(0).inner_text()==p.locator('#boards .stats').nth(1).inner_text()
    for cut in ['Undo','Moved']:
        choose('cut',cut)
        assert all(set(t)=={'0'} for t in p.locator('#boards b').all_inner_texts())
    tab('receipt')
    for k in range(3):
        p.locator('#facts button').nth(k).click()
        assert p.locator('#receiptDetail b').all_inner_texts()==['66','2 → 3',str(int(k==0)),str(int(k==1)),'0']
    click('double');assert 'Tag 27' in label('readout')
    click('triple');assert 'Idle' in label('readout')
    click('clear')
    assert ev('''()=>{for(let i=0;i<63;i++){
        document.querySelectorAll('#ports button')[i].click();
        if(!document.getElementById('readout').textContent.endsWith('Tag '+(i+1)))return false;
        document.querySelectorAll('#ports button')[i].click()}return true}''')
    tab('residual')
    for i in range(4):
        p.locator('#truth').select_option(index=i)
        for k,n in [(0,2),(1,1),(0,2),(1,4)]:
            p.locator('#pairs button').nth(k).click()
            assert p.locator('#other svg').count()==n
    assert not errors,errors
    b.close()
    print('UI widths 320/390/756/1160, both themes, all menus, 3 histories, 63 singles, two aliases and four graphs checked')
