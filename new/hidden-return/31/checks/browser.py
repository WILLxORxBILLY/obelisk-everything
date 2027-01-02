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
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,j)
        assert p.evaluate("""()=>{
          function check(){draw();if(/undefined|NaN|Infinity/.test($('out').innerHTML)||document.documentElement.scrollWidth>innerWidth) throw Error('view '+tab)}
          for(let x of F.even){
            if(!U.norm4[x].every(v=>dot(v,v)===16))throw Error('length')
            for(let i of E)if(turn(i,turn(i,x))!==x)throw Error('rollback')
            if(profile(x).reduce((u,v)=>u+v)!==225)throw Error('mass')
          }
          for(pick=0;pick<23;pick++){
              w=data.words[pick].concat([4,2])
              for(let a of F.even)if(reading(state(a,w.length))*reading(state(a,w.length-2))!==1-2*B(6,state(a,w.length-2)))throw Error("order")
              go(4);n=pick+1;check()
          }
          pick=0;w=data.words[0].concat([4,2])
          go(1);for(part of [0,1,2])for(n=0;n<=6;n++)check()
          for(let [x,y,v] of [[15,15,-1],[15,20000000,1],[6000000,15,1],[3200,3200,1],[250,250,0]]){
              td=x;ud=y;go(3);check()
              if(verdict()!==v)throw Error("region")
              go(2);check()
          }
          go(0);for(plane of [0,1,2])for(n=0;n<7;n++)check()
          seek(0);return true
        }""")
        p.locator('#play').click()
        p.wait_for_function('n>=1')
        p.locator('#play').click()
        p.locator('#orb').hover()
        p.mouse.down();p.mouse.move(140,200,steps=4);p.mouse.up()
        assert p.evaluate("yaw!==.7")
        p.evaluate("go(3)")
        p.locator('#map').click()
        assert p.evaluate("td!==250 && ud!==250")
        p.evaluate("go(4);seek(17)")
        p.get_by_text("Inspect this history").click()
        assert p.evaluate("tab===0 && pick===16")
        assert not errors,errors
        print(width,'offline, 135 frames, 23 paths, 5 contrast controls, motion, drag and archive OK')
        p.evaluate("go(4);seek(23)")
        p.get_by_text("See the seventh turn").click()
        assert p.evaluate("pick===23&&n===7&&state(pos,5)===102")
        p.screenshot(path=root/f"seventh{width}.png",full_page=True)
        assert not errors,errors
        print("Seventh turn reached, position 102 at the first request")
        b.close()
