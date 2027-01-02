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
          function check(){draw();if(/undefined|NaN|Infinity/.test($('out').innerHTML)||document.documentElement.scrollWidth>innerWidth) throw Error('view '+tab)}
          for(let x of F.even){
            if(!U.norm4[x].every(v=>dot(v,v)===16))throw Error('length')
            for(let i of E)if(turn(i,turn(i,x))!==x)throw Error('rollback')
            if(profile(x).reduce((u,v)=>u+v)!==225)throw Error('mass')
          }
          go(3);for(n=1;n<=7;n++)check()
          go(2);for(mix of [1,10,20,99,100])check()
          go(4);for(horizon of [6,128,2272,2273,8459,8460,9789,9790])check()
          if(!$('out').innerText.includes('50 exact'))throw Error('bound')
          if(!$('out').innerText.includes('70 to 100'))throw Error('same reader')
          horizon=9790;draw()

          go(1);for(scheme of [0,1])for(n=0;n<7;n++)check()
          go(0);for(plane of [0,1,2])for(n=0;n<7;n++)check()
          seek(0)
          return true
        }""")
        p.locator('#play').click()
        p.wait_for_function('n>=1')
        p.locator('#play').click()
        p.evaluate("go(4);horizon=9790;draw()")
        p.screenshot(path=root/f"shared{width}.png",full_page=True)
        p.evaluate("go(0)")
        p.locator('#orb').hover()
        p.mouse.down();p.mouse.move(140,200,steps=4);p.mouse.up()
        assert p.evaluate("yaw!==.7")
        assert not errors,errors
        print(width,'offline, 135 frames, all seven filters, motion, positivity, closure and archive OK')
        b.close()
