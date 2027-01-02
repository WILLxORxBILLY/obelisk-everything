from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright

with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=b.new_page()
    errors=[]
    page.on("pageerror",lambda e:errors.append(str(e)))
    page.set_content(Path('routes.html').read_text())
    for w in [360,720,1250]:
        page.set_viewport_size(dict(width=w,height=960))
        assert page.evaluate("document.documentElement.scrollWidth<=innerWidth")
        page.click('#counter')
        assert 'field change matters' in page.inner_text('#miss')
        page.select_option('#cap','2')
        page.locator('#heat button').first.click()
        assert page.inner_text('#price').startswith('63 ')
        page.locator('#heat button').last.click()
        assert page.inner_text('#price').startswith('6 ')
        page.click('#reset')
    assert page.evaluate("""() => {
        for(let i of [2,63]){
          $('sensor').value=i
          for(s=0;s<64;s++)for(a=0;a<64;a++){
            gates()
            const x=dot(a,s)
            if(!a){if(!$('path').textContent.includes('Zero mask'))return false}
            else if(!$('path').textContent.includes('Required '+x+' · returned '+x))return false
          }
        }
        return true
    }""")
    assert not errors,errors
    b.close()
    print('PASS routing controls, three viewports and 8192 sensor/state/mask cases')
