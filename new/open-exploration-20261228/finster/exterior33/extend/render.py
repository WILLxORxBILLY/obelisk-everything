from pathlib import Path
from playwright.sync_api import sync_playwright
from shutil import which
import sys
assert __debug__
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
    page=b.new_page(offline=True,device_scale_factor=1.25)
    errors=[]
    page.on('request',lambda r: errors.append(r.url))
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('Rows.html').read_text())
    for w in (1250,320):
        page.set_viewport_size(dict(width=w,height=880))
        for k in range(1,21):
            page.evaluate('k=>{s.value=k;draw()}',k)
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
            cost=page.locator('#cost').inner_text()
            if k<20:
                den=600**2
                assert abs(float(cost)-(.56+12*(k*361+(600-19*k)**2/(20-k))/den))<=5.001e-7
            else:assert cost=='Infeasible'
        page.locator('button').nth(1).click()
        assert page.locator('#rest').inner_text()=='239/600'
        if w==1250:page.locator('main').screenshot(path=sys.argv[1])
    assert not errors
    print('Plate 264. All twenty positions passed offline at 1250px and 320px.')
    b.close()
