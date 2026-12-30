from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as engine:
    browser=engine.chromium.launch(executable_path=shutil.which('chromium'),args=['--disable-dev-shm-usage'])
    page=browser.new_page(offline=True,viewport={'width':1360,'height':950})
    errors=[]
    page.set_default_timeout(7000)
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.set_content(Path('Finster.html').read_text())
    fr=page.frame_locator('iframe')
    for i,selector in enumerate(['[data-tab="front"]','h1','#weak','h1']):
        page.locator('nav button').nth(i).click()
        page.wait_for_function('i=>document.querySelector("iframe").contentDocument.body && document.querySelector("iframe").contentDocument.body.innerText.length>100',arg=i)
        if i==1:fr.locator('body').filter(has_text='Mixed pair').wait_for()
        if i==2:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
            fr.locator('#start').click()
            assert fr.locator('#num').inner_text()=='Pending'
            fr.locator('#slack').click()
            fr.locator('#dense').click()
            assert fr.locator('#pair').inner_text()=='Pair 267467'
            fr.locator('#weak').click()
            page.screenshot(path='inspector.png')
            page.set_viewport_size({'width':380,'height':760})
            assert fr.locator('body').evaluate('e=>e.scrollWidth<=innerWidth')
        if i==3:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i,fr.locator('h1').first.inner_text())
    assert not errors,errors
    browser.close()
    print('PASS offline views, first pass, weakest, largest, mobile')
