"""Render and exercise the offline experiment at desktop and phone widths."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as s:
    b=s.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1280,'height':1120},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    p.set_content(Path('index.html').read_text())
    assert not errors,errors
    def snap(j,name):p.locator('#'+name).screenshot(path=f'figures/{j:02}-{name}.png')
    for j,k in enumerate('clock walk graph aperture channel joint'.split(),1):snap(j,k)
    p.locator('#lose').check()
    p.select_option('#q','24')
    p.locator('#swap').click()
    snap(7,'walk')
    p.locator('#a1').click()
    p.locator('#frame').click()
    p.locator('#call').press('ArrowLeft')
    snap(8,'aperture')
    assert p.evaluate("""()=>{
      if(!$('step').classList.contains('hot')||u!==0||mask!==7)return false
      for(let [a,b,c] of data.joint.prices.slice(1))for(let j=0;j<8;j++){$('names').value=a;$('case').value=j;$('fast').checked=!!(j%2);if(price().join()!=[b,c].join())return false}
      for(let i=0;i<25532;i++){
        let m=grid(i,21,4).taps
        if(runCode(m)[14][0]!==i||m.join()!=grid(i,24,4).taps.join())return false
      }
      for(let i=0;i<37;i++){$('age').value=i;$('cell').value=i%20+1;clock()}
      for(let i=0;i<13;i++){$('vertex').value=i;$('load').value=i%12+1;graphs()}
      for(let i=0;i<15;i++){$('slot').value=i;walk()}
      for(let w of A.aperture){mask=w.mask;u=w.frame;for(let j=0;j<6;j++){$('call').value=j;face()}}
      for(let i=0;i<=12;i++)for(let j=0;j<=12;j++)for(let k=0;k<=12;k++){
        $('src').value=i;$('dst').value=j;$('over').value=k;$('dim').value=k%5
        if(channel()!==(i===j||((i>j)?i*k<=12*j:(12-i)*k<=12*(12-j))))return false
      }
      return !/NaN|undefined|Infinity/.test(document.body.innerText)}""")
    for w in [1280,900,831,760,412,360,320]:
        p.set_viewport_size({'width':w,'height':1140})
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth"),w
        assert p.evaluate("[...document.querySelectorAll('.card')].every(a=>a.scrollWidth<=a.clientWidth+1)"),w
    assert not errors,errors
    b.close()
print('Offline · 7 viewport widths, 8 plates, 25532 carrier paths at both denominators')
print('20 trace intervals, 37 stops, 15 layers, 13 rays, 168 aperture cuts and 2197 program tests')
