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
        for j in range(6):
            p.locator('#tabs button').nth(j).click(timeout=5000)
            if j==5:p.frame_locator('#legacy').locator('#tabs button').first.wait_for(timeout=10000)
            p.screenshot(path=root/f's{width}-{j}.png',full_page=True)
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,j)
        assert p.evaluate("""async()=>{
         let check=()=>{if(/undefined|NaN|Infinity/.test($('out').innerHTML)||document.documentElement.scrollWidth>innerWidth)throw Error('bad view '+tab)}
         for(let mode1 of [0,1]){
          mode=mode1;w='AB'.repeat(24);jump(48)
          if(!all().every(r=>r.change>0&&r.change<=1))throw Error('posterior lost')
          if(Math.abs(all()[0].forecast-.5)>1e-13)return false
          for(let r of all()){
           let v=[0,0,0,0]
           for(let c of w.slice(0,r.cut)){
            let l=+(c=='B'),[a,b,d,e]=v
            v=[a+b+l*d+(1-3*l+l*l)*e,b+(2-3*l)*e,d+(2*l-3)*e,e].map((s,i)=>(s+l*fract(D.devices[mode].v[i]))/1024)
           }
           if(Math.abs(r.forecast-.5-v[0]/8)>1e-12)throw Error('state mismatch')
          }
         }
         await show(1);for(which=0;which<7;which++){draw();check()}which=0
         await show(2);for(ci=0;ci<13;ci++){draw();check()}ci=0
         for(let i=0;i<5;i++){
          await show(i)
          for(let s of ['rotation','contact','split','mix','blank']){
            choose(s);check()
            if(s=='contact'&&all()[j].matched!=21)return false
            if(s=='split'&&all()[j].matched!=7)return false
            jump(0);check()
          }
         }

         await show(3);choose('mix');branch=2;move();edit('A')
         if(site!==2||!flag||w.length!=10)return false
         repair();edit('A');if(w!='A'||flag||site!=2)return false
         await show(0);choose('rotation');jump(0);animate();return true
        }""")
        p.wait_for_function('j>0');p.evaluate('stop();draw()')
        bbox=p.locator('#orb').bounding_box()
        p.mouse.move(bbox['x']+80,bbox['y']+80);p.mouse.down()
        p.mouse.move(bbox['x']+147,bbox['y']+90,steps=6);p.mouse.up()
        assert p.evaluate('yaw>-.5')and not errors,errors
        with p.expect_download() as dl:p.get_by_text('Save CSV',exact=False).click()
        assert len(dl.value.path().read_text().splitlines())==26
        b.close()
        print(width,'offline · six tabs, 98 exact cuts, 13 contacts, 7 rate tests, gates, empty, rotation, animation, download passed')
