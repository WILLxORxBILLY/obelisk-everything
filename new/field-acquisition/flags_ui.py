from playwright.sync_api import sync_playwright
from pathlib import Path
from flags import bounds
import shutil
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=b.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('flags.html').read_text())
    for width in (350,760,1280):
        page.set_viewport_size(dict(width=width,height=920))
        page.click('#apart')
        assert '18 total' in page.inner_text('#bill')
        for i in (1,2):page.locator('#order button').nth(i).click()
        assert '20 total' in page.inner_text('#bill')
        for t in (2,8,31,64):
            page.locator('#t').fill(str(t))
            for s in (0,1,t,2*t-1,2*t+2):
                page.locator('#s').fill(str(s))
                assert page.evaluate('bounds()')==[2*(15*t+14+x) for x in bounds(t,s)]
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert page.evaluate("""()=>{for(let key of Object.keys(plans))for(let s=0;s<64;s++)for(let i=0;i<8;i++){
        $('word').value=key;$('input').value=s;$('frame').value=i;if(!run())return false
    }return true}""")
    assert not errors
    page.set_viewport_size(dict(width=1060,height=498))
    page.set_content('<body style="margin:0">'+Path('flags.svg').read_text())
    assert page.locator('svg').evaluate('(x)=>x.getBBox().width===1060')
    b.close()
