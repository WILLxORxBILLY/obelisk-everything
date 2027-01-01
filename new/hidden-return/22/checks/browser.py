from pathlib import Path
import shutil,sys
from playwright.sync_api import sync_playwright
with sync_playwright()as pw:
    for width in (1330,390,710):
        b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--disable-webgl']if width==710 else ['--enable-unsafe-swiftshader'])
        p=b.new_page(offline=True,viewport=dict(width=width,height=920))
        errors=[]
        p.on('pageerror',lambda e:errors.append(e.stack))
        p.set_content(Path('atlas/index.html').read_text())
        assert not errors,errors
        for i in range(6):
            p.locator('#tabs button').nth(i).click()
            p.wait_for_timeout(100)
            p.screenshot(path=str(Path(sys.argv[1],f's{width}-{i}.png')),full_page=True)
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,i)
        assert p.evaluate("""()=>{
          function ok(){if(/undefined|NaN/.test($('details').innerText)||document.documentElement.scrollWidth>innerWidth)throw Error([tab,JSON.stringify(s)].join(' '))}
          for(let pair=0;pair<30;pair++)for(let stock of [0,1])for(let t of [0,1]){
            Object.assign(s,{pair,stock,t})
            for(let a of [0,1])for(let b of [0,1])for(let k of [0,1]){
              let w=plan(t,a,b,k), path=tr(w),v=path[8],f=mount().actors
              if(v[1][0]!==f[4-2*t][0]||v[2][0]!==f[1-t][0]||(v[0][1]^path[0][0][1])!==(a^b))return false
              for(let i=7;i>=0;i--){v=step(v,w[i],true);if(!same(v,path[i]))return false}
            }
          }
          show(0);filterRods();move(.2,-.6);labels();home()
          for(let i=0;i<=16;i++){ $('time').value=i;draw();ok() }
          s.t=0;show(1)
          for(let w of [0,1]){
            changeOpt('wide',w)
            if(distances().size!==3200||distances().get(key(mount().start))!==8)return false
            finishPath();if(custom.length!==8||!same(tr(custom).at(-1),target()))return false
            undoAct();finishPath();ok()
          }
          for(let i of range(4)){
            show(2);changeOpt('scenario',i);ok()
            for(let w of testRoutes)if(!same(tr(w).at(-1),target()))return false
          }
          show(3);changeOpt('n',12);changeOpt('missing',5);s.mask=16;draw();ok()
          show(4);for(let i of range(17)){changeOpt('steps',i);ok()} for(let i=8;i<=40;i++){changeOpt('limit',i);ok();if(+$('csteps').value!==16)return false}
          return true
        }""")
        assert p.evaluate('!!renderer')==(width!=710)
        assert len(p.frames)>=2 and not errors,errors
        with p.expect_download() as save:p.evaluate("download('step')")
        assert save.value.path().read_bytes()==Path('cad/Transit.step').read_bytes()
        print(width,'six views, 960 signed routes, undo, two reverse graphs, rival endpoints, counts, STEP download verified')
        b.close()
