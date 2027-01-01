import sys, json
from pathlib import Path
from playwright.sync_api import sync_playwright
root=Path(sys.argv[1]).resolve()
tmp=Path(sys.argv[2])
with sync_playwright() as pp:
 b=pp.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--disable-gpu'])
 p=b.new_page(viewport={'width':1350,'height':960})
 errors=[]
 p.on('pageerror',lambda msg:errors.append(str(msg)))
 p.set_content((root/'Obelisk.html').read_text())
 p.wait_for_timeout(450)
 print('init',errors,p.locator('#status').inner_text())
 assert not errors
 p.screenshot(path=str(tmp/'preview.png'),full_page=True)
 for w in (1350,390,320,940):
    p.set_viewport_size({'width':w,'height':960})
    for i in range(4):
        p.locator('nav button').nth(i).click()
        p.wait_for_timeout(90)
        print(w,i,p.evaluate('document.documentElement.scrollWidth'))
        if w in (1350,390):p.screenshot(path=str(tmp/f'view{w}-{i}.png'),full_page=True)
        assert p.evaluate('document.documentElement.scrollWidth')<=w
    p.locator('nav button').first.click()
    p.locator('#top').click();p.locator('#home').click()
 p.locator('#gates button').nth(0).click()
 p.locator('#grid button').nth(8).click()
 p.locator('#preset').select_option('-1')
 assert 'Disagrees' in p.locator('#status').inner_text()
 p.locator('nav button').nth(1).click()
 p.locator('#steps button').last.click()
 assert 'stalls' in p.locator('#path').inner_text()
 p.locator('nav button').nth(3).click();p.locator('#bill').select_option('cold')
 print(p.locator('#net').inner_text())
 with p.expect_download() as dl:p.locator('#csv').click()
 dl.value.save_as(root/'keys.csv')
 assert len((root/'keys.csv').read_text().splitlines())==1025
 assert not errors,errors
 if (root/'Plate.html').exists():
    p.set_viewport_size({'width':1500,'height':1060})
    p.set_content((root/'Plate.html').read_text())
    p.wait_for_timeout(300)
    p.screenshot(path=str(root/'Plate.png'),full_page=True)
    p.pdf(path=str(root/'Plate.pdf'),print_background=True,prefer_css_page_size=True)
    assert not errors,errors
 b.close()
