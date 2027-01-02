from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
assert __debug__
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
    page=b.new_page(offline=True,device_scale_factor=1.25)
    errors=[]
    page.on('request',lambda r:errors.append(r.url))
    page.on('pageerror',lambda t:errors.append(str(t)))
    page.set_content(Path('Population.html').read_text())
    for width in [1360,320]:
        page.set_viewport_size({'width':width,'height':930})
        for j in range(3):
            page.locator('nav button').nth(j).click()
            if width==1360:
                page.locator('main').screenshot(path=f'{268+j}.png')
                print(268+j,page.locator('h1').inner_text())
            if j==2:
                before=page.evaluate('cv.toDataURL()')
                page.locator('canvas').press('ArrowUp')
                assert page.evaluate('cv.toDataURL()')!=before
                q=page.locator('canvas').bounding_box()
                xx=q['x']+q['width']*.3;yy=q['y']+q['height']*.4
                page.mouse.move(xx,yy);page.mouse.down()
                page.mouse.move(xx+30,yy+10);page.mouse.up()
                assert page.evaluate('yaw')!=-1.24
            assert page.evaluate("""()=>{
                for(let i=+R.min;i<=R.max*1;i++){
                    R.value=i;draw();
                    if(document.documentElement.scrollWidth>innerWidth || /NaN|undefined|Infinity/.test(document.body.innerText))return false;
                }
                return true
            }""")
            page.locator('#reset').click()
            assert not errors,errors
    print('All three plates offline. Every slider position, drag and keyboard checks at 1360 and 320 px.')
    b.close()
