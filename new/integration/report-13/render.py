"""Plate regeneration and offline browser regression tests."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as s:
    b=s.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1280,'height':1080},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    p.set_content(Path('index.html').read_text())
    assert not errors,errors
    assert p.locator('svg').count()==8
    def snap(j,name):p.locator('#'+name).screenshot(path=f'figures/{j:02}-{name}.png')
    for n in (14,16):
        p.click('#n'+str(n))
        snap(n-13,'price')
        p.locator('#calls button').nth(4).click()
        snap(n-12,'device')
        assert p.evaluate("""()=>{
            const m=2*n-n/2+1
            for(let i=5000;i<=6666;++i){
              $('p').value=i;$('p').oninput();
              const dim=i===5000?n:m+Number(i/10000>p0)
              if(parseInt($('dim').textContent)!==dim)return false;
            }
            for(let i=0;i<3;i++){
              $((['lo','at','hi'])[i]).click();
              if(parseInt($('dim').textContent)!==m+(i===2))return false;
            }
            $('mark3').click();
            if(parseInt($('dim').textContent)!==m+1)return false;
            for(let i=0;i<n;i++)for(let z of [0,1]){
              $('bit').value=z;$('edge').selectedIndex=i;clearWord();
              for(const h of [i,(i+1)%n,i,(i+1)%n]){
                $('calls').children[h].click();
                if(Math.abs(operate()-(-1)**(z^((word>>i)&1))*Math.sqrt(p0))>1e-10)return false;
              }
            }
            return true;
        }""")
    snap(5,'shape')
    p.select_option('#degree','6');p.select_option('#ks','6')
    snap(6,'shape')
    snap(7,'limits')
    assert p.evaluate("""()=>{
        for(let r=3;r<=6;r++)for(let k=5;k<=7;k++){
          $('degree').value=r;$('ks').value=k;shapes();
          for(let j of [1,2]){
             let id=j==1?'plain':'branch';
             if($(id).querySelectorAll('circle').length!=(r-1)*k+j+1)return false;
          }
        }
        for(let t of [1,3,8,16,32])for(let r of $('degree2').options)for(let a=0;a<=16;a++){
          $('res').value=t;$('degree2').value=r.value;$('ratio').value=a;law();
          if($('range').textContent.includes('NaN'))return false;
        }
        return true
    }""")
    for width in [1280,890,752,420,360]:
        p.set_viewport_size({'width':width,'height':1120})
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert all(p.locator('#'+z).evaluate('(a)=>a.scrollWidth<=a.clientWidth+1') for z in ['device','price','shape','limits'])
    p.click('#n14')
    snap(8,'price')
    assert not errors,errors
    b.close()
print('Offline browser passed 3334 squared biases, six contact settings and 240 word updates')
print('Verified 24 geometry counts, 850 scale settings and eight charts at five widths')
