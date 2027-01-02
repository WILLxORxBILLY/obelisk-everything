from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('zero.html').read_text())
    for width in (360,740,1180):
        page.set_viewport_size(dict(width=width,height=930))
        page.select_option('#sample','free')
        page.locator('#choices button').first.click()
        page.locator('#choices button').first.click()
        page.select_option('#sample','Historical')
        page.locator('#route button').last.click()
        assert 'restored' in page.inner_text('#live')
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert page.evaluate("""()=>{
      for(let i=0;i<69;i++){
        $('sample').value=i<64?'free':Object.keys(presets)[i-64]; mask=i;render();
        for(let s=0;s<1<<p.n;s++){
          $('state').value=s;
          for(let j=0;j<p.masks.length;j++){
            let [x,y]=go(j*2);
            if(x||dot(p.sensor,y)!=dot(p.masks[j],s)||(j*2==p.turns&&s!=y))return false
          }
        }
      }
      return true
    }""")
    assert not errors,errors
    browser.close()
