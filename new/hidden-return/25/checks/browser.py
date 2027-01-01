from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys,json
root=Path(sys.argv[1])
with sync_playwright()as pw:
    for width in [1340,390,790]:
        b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--disable-webgl'])
        p=b.new_page(offline=True,viewport={'width':width,'height':900})
        errors=[];p.on('pageerror',lambda e:errors.append(e.stack))
        p.set_content(Path('atlas/index.html').read_text())
        for j in range(6):
            p.locator('#tabs button').nth(j).click()
            if j==5:p.frame_locator('#legacy').locator('#tabs button').first.wait_for(timeout=9000)
            p.screenshot(path=root/f's{width}-{j}.png',full_page=True)
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,j)
        assert p.evaluate("""async()=>{
         let ok=()=>{if(/undefined|NaN|Infinity/.test($('out').innerText)||document.documentElement.scrollWidth>innerWidth)throw Error('bad view '+tab)}
         await show(0)
         for(let item of D.cuts){
            loadWord(item.word)
            for(let i=0;i<3;i++){
              device=i;s=t=.5;depth=C;draw();ok()
              let a=states().at(-1)
              if(Math.abs(a.p-Number(item.target[0]))>1e-13||Math.abs(a.q-Number(item[['latch','ordered','faithful'][i]][0]))>1e-13)throw Error('bad cut')
            }
         }
         loadWord('A');act(3);act(1);if(site!==2||closed!==2||w!=='A')return false
         act(4);act(1);if(w!=='B'||closed!==0||site!==2)return false
         await show(1);for(let x of presets){loadWord(x);ok()}
         await show(2);for(let d of [0,P.match,C])for(let k of [1,2]){depth=d;branch=k;loadWord('ABBAA');ok()}
         await show(3);for(let l of [.74,P.classical,.9,P.qubit,1]){choose(l);ok()}
         if(flags()[1])return false
         await show(4);ok();choose(.9);ok();if(flags()[0]||!flags()[1])return false
         jump(0);animate();return true
        }""")
        p.wait_for_function('j>0')
        p.evaluate('stop();draw()')
        bbox=p.locator('#ball').bounding_box()
        p.mouse.move(bbox['x']+40,bbox['y']+40);p.mouse.down()
        p.mouse.move(bbox['x']+100,bbox['y']+100);p.mouse.up()
        assert p.evaluate('Math.abs(yaw+.76)>.2')
        with p.expect_download()as dl:p.evaluate('save()')
        d=json.loads(dl.value.path().read_bytes())
        assert len(d['winners'])==119 and d['values']==json.loads(Path('data/results.json').read_text())['values']
        assert not errors,errors
        print(width,'6 offline views · 39 forecast comparisons · refusal, repair, rotation, budgets and download')
        b.close()
