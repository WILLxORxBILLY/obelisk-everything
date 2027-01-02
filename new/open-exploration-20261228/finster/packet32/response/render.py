from pathlib import Path
from playwright.sync_api import sync_playwright
from shutil import which
import hashlib,sys
assert __debug__
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
    q=b.new_page(offline=True,device_scale_factor=1.25)
    errors=[]
    q.on('request', lambda r: errors.append(r.url))
    q.on('pageerror', lambda e: errors.append(str(e)))
    q.set_content(Path('Exterior.html').read_text())
    for w in (1360,320):
        q.set_viewport_size(dict(width=w,height=890))
        if w==1360:
            raw=q.locator('main').screenshot()
            if '--write' in sys.argv: Path('255.png').write_bytes(raw)
            assert raw==Path('255.png').read_bytes()
        assert q.evaluate("""()=>{
            for(let i=0;i<=1120;i++){
              $('order').value=i;draw();
              if(document.documentElement.scrollWidth>innerWidth||/NaN|undefined|Infinity/.test(document.body.innerText))return false;
              if((i<=820)!==$('out').innerText.includes('cannot'))return false;
            }
            return true
        }""")
        q.locator('#reset').click()
        assert not errors
    b.close()
print('255 exterior precision plot, all positions at 1360 and 320 PASS')
