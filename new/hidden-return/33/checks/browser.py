from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys,json
root=Path(sys.argv[1])
with sync_playwright() as pw:
    for width in [1340,390,790]:
        b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--disable-webgl'])
        p=b.new_page(offline=True,viewport={'width':width,'height':920})
        errors=[];p.on('pageerror',lambda e:errors.append(str(e)+str(e.stack)))
        p.set_content(Path('atlas/index.html').read_text())
        assert not errors,errors
        for j in range(6):
            p.locator('#tabs button').nth(j).click(timeout=5000)
            if j==5:p.frame_locator('#legacy').locator('#tabs button').first.wait_for(timeout=10000)
            p.screenshot(path=root/f's{width}-{j}.png',full_page=True)
            assert not errors,errors
        assert p.evaluate("""()=>{
          function check(){
            draw()
            if(/undefined|NaN|Infinity/.test($('out').innerHTML)||document.documentElement.scrollWidth>innerWidth)
              throw Error([tab,n,innerWidth])
          }
          for(tab=0;tab<4;tab++)for(n=0;n<=6;n++)check()
          tab=4
          for(pattern=0;pattern<400;pattern++)check()
          tab=1
          for(mode=0;mode<=1;mode++){
            w=[32,32,64,64,1,1]
            if(difference(1).l===0||difference(2).l!==0)throw Error("private return")
            for(pos of S)if(difference(6).l!==0)throw Error("round trip")
          }
          mode=1;pos=6;n=1;tab=0;check()
          return true
        }"""
        )
        p.locator('#play').click()
        p.wait_for_function("n>1")
        p.locator('#play').click()
        assert not errors,errors
        b.close()
        print(width,'six views, cuts, all signs, returns, archive and animation passed')
