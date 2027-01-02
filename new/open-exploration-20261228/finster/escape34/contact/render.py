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
    page.set_content(Path('Contact.html').read_text())
    for width in [1360,320]:
        page.set_viewport_size({'width':width,'height':930})
        for j in range(2):
            page.locator('nav button').nth(j).click()
            if width==1360:
                page.locator('main').screenshot(path=f'{271+j}.png')
                print(271+j,page.locator('h1').inner_text())
            assert page.evaluate("""()=>{
                for(let i=+R.min;i<=R.max*1;i++){
                    R.value=i;draw();
                    if(document.documentElement.scrollWidth>innerWidth || /NaN|undefined|Infinity/.test(document.body.innerText))return false;
                }
                return true
            }""")
            page.locator('#reset').click()
            assert not errors,errors
    print('Both plates offline. Slider checks at 1360 and 320 px.')
    b.close()
