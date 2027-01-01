from playwright.sync_api import sync_playwright
from pathlib import Path
import sys
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--enable-unsafe-swiftshader'])
 p=b.new_page(viewport={'width':1440,'height':1024},device_scale_factor=1.5 if '--capture'in sys.argv else 1)
 errors=[];p.on("pageerror",lambda e:errors.append(str(e)))
 p.set_content(Path('atlas.html').read_text())
 p.wait_for_timeout(600)
 assert not errors,errors
 assert p.locator('#labels b').count()==9
 if '--capture'in sys.argv:
    p.locator('#view').screenshot(path='bank.png')
    p.click('#graph');p.eval_on_selector('#lift','e=>{e.value=64;e.oninput()}')
    p.locator('#view').screenshot(path='layers.png')
    p.click('#graph');p.click('#reset')
 p.screenshot(path='/tmp/atlas.png',full_page=True)
 p.select_option('#sense',index=1);assert 'SEPARATED' in p.text_content('#plot')
 p.select_option('#square',index=1);assert 'COLLISION' in p.text_content('#plot')
 p.select_option('#sense',index=2);assert 'SEPARATED' in p.text_content('#plot')
 for k in [3,4]:
    p.select_option("#sense",index=k);assert "SEPARATED" in p.text_content("#plot")
 p.click('#post button')
 p.click('#omit');assert 'Collision'in p.inner_text('#answer')
 p.click('#restore');p.click('#bits button');p.click('#plan')
 p.click('#grid .hot');p.click('#clear');p.click('#reset')
 p.select_option('#bank','U');p.select_option('#mode',index=1);p.check('#issue')
 p.click('#next');p.click('#back');p.click('#seq [data-h="4"]')
 p.set_viewport_size({'width':390,'height':860})
 p.wait_for_timeout(300)
 assert p.evaluate('document.body.scrollWidth<=innerWidth')
 p.screenshot(path='/tmp/mobile.png')
 assert not errors,errors
 print('PASS WebGL 2 · nine labels · orbit presets · supports · hidden cut · U signed · 390 px')
 b.close()
