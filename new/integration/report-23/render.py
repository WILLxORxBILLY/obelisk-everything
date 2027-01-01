from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    t=b.new_page(viewport={'width':1260,'height':1020},device_scale_factor=1.5)
    err=[]
    t.on('pageerror',lambda e:err.append(str(e)))
    t.on('request',lambda r:err.append(r.url) if not r.url.startswith('file:') else None)
    t.set_content(Path('index.html').read_text())
    assert not err,err
    for i,key in enumerate(['gate','price','fresh','proof'],1):
        t.locator('#'+key).screenshot(path=f'figures/{i:02}-{key}.png')
    t.click('#failed')
    assert 'first contact fails' in t.inner_text('#chart')
    t.click('#shifted')
    assert 'displaced' in t.inner_text('#chart')
    t.click('#end')
    assert 'returned' in t.inner_text('#state')
    for width in [375,768,1210]:
        t.set_viewport_size({'width':width,'height':900})
        t.evaluate("""()=>{
          function verify(){
            if(/undefined|NaN|Infinity/.test(document.body.innerText)||document.documentElement.scrollWidth>innerWidth+2)throw Error('overflow '+innerWidth)
          }
          for(let n of [2,16,44]){
            $('n').value=n;choose('ABCDDABC')
            for(let k=0;k<96;k++){
              ['tag','wit','broad','audit','tariff'].forEach((id,j)=>$(id).selectedIndex=(k>>j)&1)
              $('task').selectedIndex=k%3;focusAt(k%10);verify()
            }
            for(let w of D.clock[n].words){choose(w);draw();verify()}
          }
          for(let a of S.worlds){$('z').value=a.z;draw();verify()}
        }""")
    b.close()
    assert not err,err
    print('PASS · four plates, 375/768/1210 px. No remote loads')
