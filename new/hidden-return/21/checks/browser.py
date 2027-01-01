from pathlib import Path
import shutil,sys
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    for width in (1300,390,720):
        b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--disable-webgl']if width==720 else ['--enable-unsafe-swiftshader'])
        p=b.new_page(offline=True,viewport=dict(width=width,height=980))
        errors=[]
        p.on('pageerror',lambda e:errors.append(e.stack))
        p.set_content(Path('atlas/index.html').read_text())
        assert not errors,errors
        for i in range(6):
            p.locator('#tabs button').nth(i).click()
            p.wait_for_timeout(110)
            p.screenshot(path=str(Path(sys.argv[1],f's{width}-{i}.png')),full_page=True)
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,i)
        assert p.evaluate("""()=>{
          function ok(t){
            $('time').value=t;draw()
            if(/undefined|NaN/.test($('details').innerText)||document.documentElement.scrollWidth>innerWidth)throw Error([tab,t,JSON.stringify(s)].join(' '))
          }
          show(0);choose(2,7);s.twist=1;draw();filterRods();move(.4,.7);labels();home()
          if(!($('mat').querySelectorAll('button').length===100&&objects.length===40))return false
          for(let k of [0,1])for(let r of [0,1])for(let f of [2,0,1]){
            Object.assign(s,{rank:k,route:r,split:f});show(1)
            let {states,commands}=replay(),n=commands[0][3],N=commands[1][3]
            if(JSON.stringify([states[0],states[n],states[N]])!==JSON.stringify(D.runs[k?'U':'E'][M[r]].snaps))return false
            if(states.some((w,j)=>JSON.stringify(w)!==JSON.stringify(states[2*N-j])))return false
            for(let t of [0,1,n,N,N+1,2*N])ok(t)
            show(3);for(let j=-1;j<13;j++){s.fault=j%9;s.issue=j;ok(0)}
          }
          show(2);for(s.phase of [0,1])for(let t of range(5))ok(t)
          show(4);s.mark=511;for(s.phase of range(3))for(let t of range(3))ok(t)
          return true
        }""")
        assert p.evaluate('!!renderer')==(width!=720)
        assert len(p.frames)==2
        assert not errors,errors
        print(width,'views and responsive layout, live cuts, actual inverse, faults, paths, packet, archive OK')
        b.close()
