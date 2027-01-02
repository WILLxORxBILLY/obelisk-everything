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
        assert p.evaluate("""async()=>{
          let check=()=>{if(/undefined|NaN|Infinity/.test($('out').innerHTML)||document.documentElement.scrollWidth>innerWidth)throw Error('bad view '+tab)}
          for(let x=0;x<256;x++){
             selectGrade(x)
             if(state()!=x)throw Error('grade mismatch')
             for(const t of [1,2])if(B(t,x)!=((F.rows[t==1?0:1]&x).toString(2).split('1').length-1)%2)throw Error('parity')
          }
          for(read of [0,1])for(let i=0;i<14;i++){
             witness(i);check()
             if(Math.abs(trajectory()[cut][5]-Number(D.levels[i][read][0])/Number(D.scale)/4000)>1e-14)throw Error('witness '+i)
          }
          for(let i of [0,1]){pair=i;contrast=.7;await go(1);check();t=i?120:240;await go(2);check()}
          for(let k of [3,4,8,20])for(let m of [k,2*k,500])for(let e of [0,.025]){K=k;M=m;extra=e;await go(3);check()}
          await go(0);w='';jump(0);check()
          for(let i=0;i<35;i++)add('A')
          check();if(cut!=32)return false
          loadZ();check();return true
        }""")
        bbox=p.locator('#orb').bounding_box()
        p.mouse.move(bbox['x']+80,bbox['y']+80);p.mouse.down()
        p.mouse.move(bbox['x']+147,bbox['y']+90,steps=6);p.mouse.up()
        assert p.evaluate('angle>-.5')and not errors,errors
        with p.expect_download() as dl:p.get_by_text('Save CSV',exact=False).click()
        assert len(dl.value.path().read_text().splitlines())==6
        p.locator('#play').click()
        p.wait_for_function('cut>=1 && !!timer',timeout=4000)
        p.locator('#play').click()
        assert not errors,errors
        b.close()
        print(width,'offline · six tabs, 256 labels, 28 maxima, 24 polygon settings, empty, drag, animation, export passed')
