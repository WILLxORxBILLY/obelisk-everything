from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys,json
root=Path(sys.argv[1])
with sync_playwright() as pw:
    for width in [1340,390,790]:
        b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--disable-webgl'])
        p=b.new_page(offline=True,viewport={'width':width,'height':920})
        errors=[];p.on('pageerror',lambda e:errors.append(e.stack))
        p.set_content(Path('atlas/index.html').read_text())
        assert not errors,errors
        for j in range(6):
            p.locator('#tabs button').nth(j).click(timeout=5000)
            if j==5:p.frame_locator('#legacy').locator('#tabs button').first.wait_for(timeout=10000)
            p.screenshot(path=root/f's{width}-{j}.png',full_page=True)
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,j)
        assert p.evaluate("""()=>{
          const check=()=>{draw();if(/undefined|NaN|Infinity/.test($('out').innerHTML)||document.documentElement.scrollWidth>innerWidth)throw Error('bad view '+tab)}
          go(0)
          for(mode of [0,1])for(law of [0,1,2])for(gate of [0,1,2])for(n of [0,1,2,6])check()
          for(let x of F.odd)if(adaptive(x).length>19)throw Error('bound')
          for(let i=1;i<=4;i++){
             go(i)
             for(let q=0;q<4;q++){chart=q%2;scope=q%3;recipe=q;full=q%2;n=0;check()
             for(let t=0;t<=max;t++){n=t;check()}}
          }
          go(0);mode=0;law=0;gate=1;seek(6)
          if(!$('out').innerText.includes('1 / 225'))throw Error('contraction')
          gate=2;check();if(!$('out').innerText.includes('7 / 225'))throw Error('contrast')
          return true
        }"""
        )
        p.locator('#play').click()
        p.wait_for_function('n>=1')
        p.locator('#play').click()
        p.locator('#tabs button').nth(2).click()
        p.locator('#orb').hover()
        p.mouse.down();p.mouse.move(140,200,steps=4);p.mouse.up()
        assert p.evaluate("yaw!==.6")
        assert not errors,errors
        print(width,'offline panels, motion, six-turn gap, 120 tree decodes, timeline and embedded report OK')
        b.close()
