"""Exercise all controls offline and make static figures. Requires Playwright and Chromium."""
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
import json

if not __debug__:
    raise SystemExit('Assertions must be enabled')
here=Path(__file__).resolve().parent
data=json.loads((here/'atlas.json').read_text())
with sync_playwright() as engine:
    browser=engine.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
    page=browser.new_page(viewport={'width':1280,'height':900},device_scale_factor=1,offline=True)
    errors=[]
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.set_default_timeout(3000)
    page.set_content((here/'index.html').read_text())
    def snap(name):
        assert not errors,errors
        page.screenshot(path=here/(name+'.png'),full_page=True)
        print(name,'figure',page.evaluate('[document.body.scrollWidth, document.body.scrollHeight]'))
    def click(attr,val):page.locator(f'[data-{attr}="{val}"]').click()
    def slider(id,val):page.locator('#'+id).evaluate('(e,n)=>{e.value=n;e.dispatchEvent(new Event("input"))}',val)
    assert not errors,errors
    snap('01-ten-words')
    for k,a in data['measures'].items():
        click('law',k)
        assert page.locator('[data-atom]').count()==len(a['atoms'])
        assert a['S'] in page.locator('#stats').inner_text()
        if k=='C':snap('01b-cube')
        if k=='H':snap('01c-pauli')
        if k=='P':snap('01d-projections')
        slider('angle',67)
        for i,row in enumerate(a['costs']):
            page.locator(f'[data-atom="{i}"]').evaluate('e=>e.dispatchEvent(new MouseEvent("click"))')
            counts=page.locator('#pairs tr').evaluate_all('rows=>rows.slice(1).map(r=>Array.from(r.cells).slice(1).map(c=>Number(c.textContent)))')
            assert sorted([s,t] for n,s,t in counts for _ in range(n))==sorted(row)
        slider('angle',0)
    click('tab','front')
    snap('02-frontier')
    slider('mass',390)
    assert page.locator('#fullSize').is_checked()
    snap('02b-wide')
    page.locator('#fullSize').uncheck()
    for k in data['curves']:
        click('mix',k)
        for j in [0,100,500,1000]:
            slider('mass',j)
            if j in (0,1000):
                from fractions import Fraction as F
                S=float(F(data['measures'][k[j//1000]]['S']))
                assert f'{S:.6f}' in page.locator('#mixStats').inner_text()
    for j in (-1800,-903,270):slider('kappa',j)
    click('tab','frames')
    snap('03-beal')
    for k in data['selectors']:
        click('lawn',k)
        for radius in (1,2):
            for draw in ('each','once'):
                page.select_option('#radius',str(radius))
                page.select_option('#draw',draw)
                law=data['selectors'][k] if draw=='each' else data['measures']['PW'[radius-1]]
                for key in ('S','T'):
                    target=float(F(law[key+('2' if radius==2 and draw=='each' else '')]))
                    assert f'{target:.7f}' in page.locator('#frameAction').inner_text()
    click('tab','turns')
    snap('04-actors')
    for i in range(16):
        if i==0:
            page.select_option('#actor','0')
            page.click('#request')
        else:
            page.locator(f'[data-edge="{i}"]').click()
        star=data['actors'][i][0]
        assert page.locator('#turnState').inner_text().startswith('F'+str(star))
        assert sorted(int(x) for x in page.locator('#starAxes').inner_text().split() if x.isdigit())==data['stars'][star]
        page.click('#undo')
    page.set_viewport_size({'width':390,'height':850})
    for tab in ('geometry','front','frames','turns'):
        click('tab',tab)
        assert page.evaluate('document.body.scrollWidth')<=390
    assert not errors,errors
    print('PASS 82 atom rows, 3 mixtures, 4 selectors, both radii and drawing modes, 16 enacted actors, 4 mobile layouts, no uncaught JS errors')
    browser.close()
