from pathlib import Path
from playwright.sync_api import sync_playwright
from shutil import which
assert __debug__
with sync_playwright() as p:
 b=p.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
 q=b.new_page(offline=True,device_scale_factor=1.25)
 errors=[]
 q.on('request',lambda r: errors.append(r.url))
 q.on('pageerror',lambda e: errors.append(str(e)))
 q.set_content(Path('Population.html').read_text())
 for w in (1360,320):
    q.set_viewport_size(dict(width=w,height=890))
    for k in range(8):
        q.locator('nav button').nth(k).click()
        if w==1360:
            q.locator('main').screenshot(path=f'{256+k}.png')
            print(256+k,q.locator('h1').inner_text())
        if k in (1,6,7):
            a=q.evaluate('cv.toDataURL()')
            q.locator('canvas').press('ArrowRight')
            assert a!=q.evaluate('cv.toDataURL()')
        assert q.evaluate("""()=>{
          for(let i=+R.min;i<=+R.max;i++){
            R.value=i;draw();
            if(document.documentElement.scrollWidth>innerWidth||/NaN|undefined|Infinity/.test(document.body.innerText))return false;
          }
          return true
        }""")
        q.locator('#reset').click()
        assert not errors,errors
 b.close()
print('Offline rendering and all controls OK at 1360px, 320px.')
