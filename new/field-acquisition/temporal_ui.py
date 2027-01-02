from playwright.sync_api import sync_playwright
from pathlib import Path
from temporal import prices
import shutil
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('temporal.html').read_text())
    for width in (350,760,1280):
        page.set_viewport_size(dict(width=width,height=950))
        for t in (2,7,8,128):
            page.locator('#t').fill(str(t))
            assert 'between '+str(prices(t)['wide_min'])+' and' in page.inner_text('#bounds')
        for name in ('trap','safe'):
            page.click('#'+name)
            for i in range(5):
                page.locator('#cut').fill(str(i))
                assert ('singular' in page.inner_text('#explain'))==(name=='trap' and i in (1,2))
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert page.evaluate("""()=>{
        let count=0;
        for(let r of Object.keys(runs))for(let i=0;i<64;i++)for(let e=0;e<=27;e++){
            $('run').value=r;$('s').value=i;$('step').value=e;replay();
            let [y,a,v,w]=Array.from(document.querySelectorAll('#actor strong'),x=>x.textContent);
            if(v!==w||!$('state').textContent.includes('dual 000000')||e===27&&parseInt(y,2)!==i)throw Error(r);
            count++
        }return count}""")==7168
    assert not errors,errors
    browser.close()
