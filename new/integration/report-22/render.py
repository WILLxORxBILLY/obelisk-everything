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
    for i,key in enumerate(['gate','price','map','signal'],1):
        t.locator('#'+key).screenshot(path=f'figures/{i:02}-{key}.png')
    t.click('#early')
    assert 'first comparison misses' in t.inner_text('#caption')
    t.click('#hidden')
    assert 'displaced' in t.inner_text('#panel')
    t.click('#end')
    assert 'Returned' in t.inner_text('#deliver')
    t.click('#swap')
    assert 'one map' in t.inner_text('#mapnote')
    t.select_option('#include',index=1)
    assert 'eight different' in t.inner_text('#mapnote')
    t.select_option('#flip',index=1)
    assert '1034' in t.inner_text('#signnote')
    for width in [375,768,1200]:
        t.set_viewport_size({'width':width,'height':905})
        t.evaluate("""()=>{
          function verify(){
            if(/undefined|NaN|Infinity/.test(document.body.innerText)||document.documentElement.scrollWidth>innerWidth+2)throw Error('overflow '+innerWidth)
          }
          for(let n of [2,16,44])for(let f of [0,1]){
            $('policy').selectedIndex=f
            for(let h of (n==2?H.slice(2,4):H.slice(0,n))){
              choose(n,h.w);$('tick').value=H.indexOf(h)%20;$('pulse').value=5*H.indexOf(h)
              $('start').selectedIndex=f;$('flip').selectedIndex=(H.indexOf(h)%2)
              $('dim').value=1+(H.indexOf(h)%4);draw();verify()
            }
          }
          for(let j=0;j<10;j++){
            $('layout').selectedIndex=j
            for(let z of S.shifts){$('shift').value=z;draw();verify()}
          }
          for(let r of S.worlds)for(let h of H)timeline(r,h)
        }""")
    b.close()
    assert not err,err
    print('PASS · four plates, 375/768/1200 px, 7040 timelines per width, no remote loads')
