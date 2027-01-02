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
              throw Error('Layout at '+tab)
        }
        go(2);reset()
        if(!$('out').innerText.includes('0.0215578'))throw Error('witness')
        for(let i of [0,1,2]){
            go(i)
            for(n=0;n<=6;n++)check()
        }
        for(let x of S){
            pos=x
            for(let k of [0,1]){
                let a=E[S.indexOf(x)%8]
                w[0]=a;ph[E.indexOf(a)]=S.indexOf(x)*17%360
                let V=trajectory()[k].v
                if(Math.abs(inner(V,V)[0]-1)>1e-8)throw Error('unitary')
                for(let j of k?[0]:[0,1,2,3]){
                    const h=calc(V,j),y=state(pos,k),target=law(y),next=law(j?turn([1,2,4,16][j],y):y)
                    for(let b of range(3))for(let c of range(3)){
                        if(Math.abs(h.mat[b][c]-target[b]*next[c])>1e-9)throw Error('probability')
                    }
                }
            }
        }
        go(3);for(dim of range(37).map(t=>t+13))check()
        go(4);for(horizon=0;horizon<=6;horizon++)check()
        go(0);reset();seek(0);return true
        }""")
        p.locator('#play').click()
        p.wait_for_function('n>=1')
        p.locator('#play').click()
        p.locator('#orb').hover()
        p.mouse.down();p.mouse.move(140,200,steps=4);p.mouse.up()
        assert p.evaluate("yaw!==.7")
        p.get_by_label("Gate",exact=True).select_option(label="2")
        p.get_by_label("Phase").press("End")
        assert p.evaluate("ph[1]===360")
        p.get_by_text("Reverse",exact=True).click()
        assert p.evaluate("w[0]===16")
        p.evaluate("go(2);reset()")
        p.screenshot(path=root/f"failure{width}.png",full_page=True)
        assert not errors,errors
        print(width,"offline atlas, 135 inputs, phase controls, 37 widths, joint law, rotation, animation, failure and archive checked")
        b.close()
