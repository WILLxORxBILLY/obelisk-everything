from playwright.sync_api import sync_playwright
from pathlib import Path
from shutil import which
assert __debug__
with sync_playwright() as p:
 browser=p.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
 q=browser.new_page(offline=True,device_scale_factor=1.5)
 err=[];q.on('pageerror',lambda e:err.append(str(e)))
 q.set_content(Path('Frontier.html').read_text())
 q.set_default_timeout(4500)
 for w in [1360,385]:
    q.set_viewport_size({'width':w,'height':834})
    for i in range(11):
        q.locator('nav button').nth(i).click()
        assert q.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert q.locator('.kv').count()==4 and not err,err
        if w>400:
            q.locator('main').screenshot(path=f'{192+i}.png')
            print(i+192,q.locator('h1').inner_text())
        if i in [0,2]:
            s=q.evaluate('cv.toDataURL()')
            a=q.locator('canvas').bounding_box()
            x,y=a['x']+95,a['y']+75
            q.mouse.move(x,y);q.mouse.down();q.mouse.move(x+53,y+34);q.mouse.up()
            assert s!=q.evaluate('cv.toDataURL()')
        q.evaluate('for(let x of [R.min,R.max]){R.value=x;draw()}')
        if i==3:q.evaluate('for(let i=0;i<=10;i++){R.value=i;draw()}')
        if i==10:
            q.locator("canvas").click(position={"x":.1*q.locator("canvas").bounding_box()["width"],"y":.25*q.locator("canvas").bounding_box()["height"]})
            assert q.evaluate("+R.value")==65534
            q.evaluate("for(let x of D.good){R.value=x;draw()}")
        q.locator('#reset').click()
        assert not err,err
 print('PASS eleven panels desktop and narrow, four rotations, 11 ledger selections and slider endpoints')
 browser.close()
