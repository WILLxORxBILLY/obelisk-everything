from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys
root=Path(sys.argv[1])
with sync_playwright()as pw:
    for width in [1340,390,790]:
        b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--disable-webgl']if width==790 else ['--enable-unsafe-swiftshader'])
        p=b.new_page(offline=True,viewport={'width':width,'height':900})
        errors=[];p.on('pageerror',lambda e:errors.append(e.stack))
        p.set_content(Path('atlas/index.html').read_text())
        for j in range(6):
            p.locator('#tabs button').nth(j).click()
            p.wait_for_timeout(150)
            p.screenshot(path=root/f's{width}-{j}.png',full_page=True)
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,j)
        assert p.evaluate("""()=>{
        let ok=()=>{if(/undefined|NaN|Infinity/.test($('details').innerText)||document.documentElement.scrollWidth>innerWidth)throw Error('bad view '+tab+' '+JSON.stringify(s))}
        show(0)
        if(observe()[0].filtered.length!==24||observe().at(-1).filtered.length!==1)return false
        for(let j=0;j<4;j++){
            change('trial',j);for(let k of range(path.length+1)){tick(k>0?1:0);ok()}
            if(j===1&&observe().at(-1).filtered.length!==24)return false
        }
        change('trial',0);append(3);append(7);append(8);ok()
        for(let wide of [0,1]){
           change('wide',wide);change('pass',1);change('pass',0);change('seed',1)
           if(observe().some(v=>v.filtered.length!==1))return false
        }
        show(1);for(let k of range(8)){change('k',k);tick(32);ok()}
        show(2);for(let j of range(12)){change('policy',j%2);change('diagnostic',j%3);tick(1);ok()}
        show(3);tick(79);ok()
        show(4);for(let i of range(52))for(let a of range(2))for(let b of range(2)){
          Object.assign(s,{site:i,left:a,right:b});if(!(frac(triple()[1])<1))return false
        }
        tick(9);ok();show(0);return true
        }""")
        with p.expect_download()as v:p.evaluate('save(false)')
        assert b'"shells"'in v.value.path().read_bytes()
        assert not errors,errors
        print(width,'6 views · filter, replay, interventions, receipt curves, 208 triples, offline data verified')
        b.close()
