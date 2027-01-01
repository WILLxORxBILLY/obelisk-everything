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
        for j in range(7):
            p.locator('#tabs button').nth(j).click()
            p.wait_for_timeout(150)
            p.screenshot(path=root/f's{width}-{j}.png',full_page=True)
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,j)
        assert p.evaluate("""()=>{
         const ok=()=>{if(/undefined|NaN|Infinity/.test($('out').innerText)||document.documentElement.scrollWidth>innerWidth) throw Error('bad graph '+tab)}
         show(0)
         for(let s of presets){loadWord(s);ok();jump(0);ok()}
         loadWord("A1ABR");if(!path(w).at(-1).open||path(w).at(-1).site!==1)return false
         jump(2);branch("A");ok();if(!path(w).at(-1).msg.includes('Refused'))return false
         branch('R');branch('B');ok()
         for(let d of [0,.8,.95,.99,.999,1]){damp=d;loadWord("ABA");ok();if(Math.abs(path(w,damp).at(-1).p-.5-(path(w).at(-1).p-.5)*d**3)>1e-13)return false}
         for(let k of Object.keys(D.answer))if(Math.abs(path(k).at(-1).p-Number(D.answer[k][0]))>1e-13)return false
         if(run('ABBA')[0]!==run('BAAB')[0]&&Math.abs(run('ABBA')[0]-run('BAAB')[0])>1e-14)return false
         if(run('ABBAA')[0]>=run('BAABA')[0])return false
         flat=true;loadWord('ABBA');ok();flat=false
         for(let i=0;i<6;i++){fib=i;row=i;show(1);ok();show(2);ok();show(3);ok()}
         H=100;show(4);ok();show(5);bracket=7;est=.5+Number(D.minimax.scales.at(-1).error[0]);draw();ok()
         show(0);jump(0);play();return true
        }""")
        p.wait_for_function("t>0")
        p.evaluate("stop();draw()")
        with p.expect_download()as v:p.evaluate('save()')
        import json
        assert json.loads(v.value.path().read_bytes())==dict(json.loads(Path('data/exact.json').read_text()),minimax=json.loads(Path('data/minimax.json').read_text()))
        assert not errors,errors
        print(width,'7 offline views · schedules, refusals, reset, damping controls, scales, play and exact data')
        b.close()
