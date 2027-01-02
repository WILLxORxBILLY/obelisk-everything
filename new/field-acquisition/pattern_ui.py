from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=browser.new_page()
    errors=[]
    page.on("pageerror",lambda e:errors.append(str(e)))
    page.set_content(Path('pattern.html').read_text())
    for width in [360,710,1220]:
        page.set_viewport_size(dict(width=width,height=950))
        for w in ('A','B'):
            for t in ('early','late'):
                page.select_option('#world',w)
                page.select_option('#when',t)
                assert page.inner_text('#price').startswith('14' if w=='B' and t=='late' else '12')
                assert page.evaluate("""()=>{
                  for (let s=0;s<8;s++){
                    for (let i=0;i<ops.length;i++){
                      let [x,y]=simulate(s,2*(i+1));
                      if(x||parity(y,1)!==parity(s,ops[i].mask))return false
                    }
                    if(simulate(s,2*ops.length)[1]!==s)return false
                  }return true
                }""")
        page.click('#fail')
        assert '4 inputs fail' in page.inner_text('#state')
        page.click('#reset')
        assert 'restored' in page.inner_text('#state')
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    browser.close()
