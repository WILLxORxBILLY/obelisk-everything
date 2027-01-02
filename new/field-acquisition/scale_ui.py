from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=browser.new_page()
    errors=[]
    page.on("pageerror",lambda e:errors.append(str(e)))
    page.set_content(Path('scale.html').read_text())
    page.evaluate("""()=>{
        for(let p of Object.values(plans))for(let s=0;s<64;s++)
          for(let k=0;k<=p.blocks.length;k++)run(p,s,k);
    }""")
    for width in [350,710,1240]:
        page.set_viewport_size(dict(width=width,height=960))
        for t,d,h in [(6,2,0),(9,7,2),(64,16,0),(64,16,4),(1,16,1)]:
            for key,num in zip('tdh',[t,d,h]):
                page.locator('#'+key).fill(str(num))
            g=(d+(1<<h)-1)//(1<<h)
            assert int(page.inner_text('#price'))==2*(t*d+2+2*t-t//g)
            page.select_option('#letter',str(g-1))
            assert page.locator('.miss').count()==t-t//g
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for name in ['Prime','Dyadic']:
            page.select_option('#sensor',name)
            for mode in ['Hidden','Public']:
                page.select_option('#mode',mode)
                for branch in ['A','B']:
                    page.select_option('#branch',branch)
                    assert page.locator('.stop').count()==int(mode=='Hidden')
                    page.locator('#walk button').last.click()
                    assert 'restored' in page.inner_text('#state')
    assert not errors,errors
    browser.close()
