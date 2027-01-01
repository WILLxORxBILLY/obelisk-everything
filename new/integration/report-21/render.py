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
    for i,key in enumerate(['game','price','chart','phase','panel'],1):
        t.locator('#'+key).screenshot(path=f'figures/{i:02}-{key}.png')
    assert '90.0%' in t.locator('#rates').inner_text() and '1,083'in t.locator('#joint').inner_text()
    t.locator('[data-code="0"]').click()
    assert 'Identical' in t.locator('#result').inner_text()
    t.locator('[data-bit="1"]').click()
    assert 'Distinct' in t.locator('#result').inner_text()
    for width in [375,768,1200]:
        t.set_viewport_size({'width':width,'height':905})
        t.evaluate("""()=>{
          let verify=()=>{
            if(/undefined|NaN|Infinity/.test(document.body.innerText)||document.documentElement.scrollWidth>innerWidth+2)throw Error('overflow or number '+innerWidth)
          }
          for(let k=0;k<5;k++){$('reads').value=k;for(let j=0;j<15;j++){$('grade').selectedIndex=j;six();verify()}}
          for(let k=0;k<16;k++){code=k;chart();verify()}
          for(let k of [2,6,24,120]){ $('m').value=k
            for(let j=0;j<=100;j++){ $('c').value=j;game();if(j%10===0)verify()}
          }
          for(let k=2;k<=8;k++)for(let i=0;i<2;i++){
             $('n').value=k;$('clock').selectedIndex=i
             for(let j=0;j<9;j++){ $('tap').selectedIndex=j;price();verify() }
          }
          for(let r of [6,8]){$('r').value=r;phase(true)
            for(let i=0;i<D.volume[r].windows.length;i++){
              $('which').value=i
              for(let j of [0,58,255,511]){$('start').value=j;phase();verify()}
            }}
        }""")
    b.close()
    assert not err,err
    print('PASS · five plates, 375/768/1200 px, controls, 16 matrices, no remote loads')
