"""Regression, local-only screenshots, desktop and compact layouts."""
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
assert __debug__
with sync_playwright() as p:
 b=p.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
 page=b.new_page(offline=True,device_scale_factor=1.5,viewport={'width':1360,'height':804})
 errors=[]
 page.on('pageerror',lambda e:errors.append(str(e)))
 page.set_content(Path('Contact.html').read_text())
 page.set_default_timeout(3000)
 for width in (1360,385):
    page.set_viewport_size({'width':width,'height':804})
    for j in range(7):
        page.locator('nav button').nth(j).click()
        assert not errors,errors
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        if width>400:
            page.locator('main').screenshot(path=f'{147+j}.png')
            print(147+j,page.locator('h1').text_content())
        if j in (0,2,3):
            first=page.evaluate('cv.toDataURL()')
            box=page.locator('canvas').bounding_box()
            x,y=box['x']+110,box['y']+90
            page.mouse.move(x,y);page.mouse.down();page.mouse.move(x+40,y+30);page.mouse.up()
            assert first!=page.evaluate('cv.toDataURL()')
        page.evaluate('for(let k of [R.min,R.max]){R.value=k;R.oninput()}')
        if j==4:
            assert 'rejected' in page.locator('#stats').inner_text()
            page.evaluate('R.value=122;draw()')
            assert 'survives' in page.locator('#stats').inner_text()
            page.evaluate('R.value=123;draw()')
            assert 'survives' not in page.locator('#stats').inner_text()
        if j==6:
            assert page.evaluate('pairs.filter(([a,b])=>D.U[a]+D.U[b]>1).length')==3
            page.evaluate('for(let i=1;i<=120;i++){R.value=i;draw()}')
        page.locator('#reset').click()
        assert not errors,errors
 print('PASS 7 desktop and 7 mobile layouts, 6 rotation checks, slider endpoints and 122/123')
 b.close()
