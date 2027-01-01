from pathlib import Path
from playwright.sync_api import sync_playwright
import os
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport={'width':1380,'height':920})
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    assert not errors,errors
    assert p.evaluate('window.ready')
    assert 'U returns 1' in p.inner_text('#compare')
    p.click('#readermodes button:first-child')
    assert 'U returns 0' in p.inner_text('#compare')
    p.click('#modes button:nth-child(3)');p.click('#modes button:nth-child(4)')
    assert 'Every frame' in p.inner_text('#resolution')
    p.click('#seeds button:nth-child(2)');assert 'Outside the square' in p.inner_text('#trial')
    assert p.evaluate('''()=>{for(let t=0;t<3;t++)for(let i=0;i<16;i++){
        el('msg').value=i;el('t').value=t;flips=[0,2].slice(0,t);if(path()!=i)return false
    }return true}''')
    p.click('#nav button:nth-child(2)')
    assert p.locator('.via').count()==46
    assert '234,280' in p.inner_text('#storage')
    p.select_option('#run','1');assert p.locator('#slots button').count()==18
    p.click('#nav button:nth-child(3)')
    assert '20 of 70' in p.inner_text('#limit')
    assert 'Zero shifts' in p.inner_text('#pairout')
    p.select_option('#sx','1')
    assert 'Nonzero shift' in p.inner_text('#pairout')
    p.click('#nav button:nth-child(4)')
    for n in (6,8):
        p.select_option('#rank',str(n))
        assert p.evaluate('''()=>{for(let i=0;i<16;i++){cross=i;contact();if(el('cross').children.length!=4)return false}return true}''')
    p.click('#jumps button:nth-child(2)');assert 'Next x₆ = 12' in p.inner_text('#mark')
    for w in (380,1280):
        p.set_viewport_size({'width':w,'height':820})
        for tab in p.locator('#nav button').all():
            tab.click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    if os.getenv('SNAP'):
        p.click('#nav button:first-child');p.screenshot(path=os.environ['SNAP'])
    assert not errors,errors
    b.close()
    print('offline Chromium, four views, 48 decodes, 32 sign matrices, narrow and wide layouts')
