from pathlib import Path
from playwright.sync_api import sync_playwright
from reach_game import price
import shutil
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('reach.html').read_text())
    for width in (350,760,1280):
        p.set_viewport_size(dict(width=width,height=920))
        for k in (1,9,10,24,31,32,100,500,1000000):
            p.fill('#k',str(k))
            assert p.evaluate('calc()')==price(k)['observations']
            p.locator('#blocks button').last.click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        p.fill('#k','-1')
        assert p.inner_text('#err')
    assert p.evaluate("""()=>{let n=0;for(let m=0;m<16;m++){
      document.querySelectorAll('input[type=checkbox]').forEach((e,i)=>e.checked=(m>>i)&1)
      if(m%8==5)continue
      if(test()){if(m>=8)return false;n++}
    }return n==4}""")
    assert not errors
    b.close()
