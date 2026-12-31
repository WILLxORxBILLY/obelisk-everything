"""Offline regression, including the actual actor words and all 30 isolating scripts."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as s:
    b=s.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1280,'height':1190},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    p.set_content(Path('index.html').read_text())
    assert not errors,errors
    assert p.locator('svg').count()==8
    def snap(j,name):p.locator('#'+name).screenshot(path=f'figures/{j:02}-{name}.png')
    for m in (4,6):
        p.click('#rank'+str(m))
        p.select_option('#prior','expose')
        snap((m-4)*3//2+1,'price')
        p.select_option('#member','3')
        p.click('#isolate')
        snap((m-4)*3//2+2,'device')
        snap((m-4)*3//2+3,'game')
        p.click('#undo')
        assert p.evaluate('log.length===st.singleton[3].length-1')
        assert p.evaluate("""()=>{
            for(let i=4900;i<=6666;i++){
              $('p').value=i;
              if(price(-1)[0] !== (i<=5000?n:norm+Number(i/1e4>p0)))return false;
            }
            for(let [k,c] of [n,norm,norm+1,norm+1,2*n].entries()){
               if(price(k)[0]!==c)return false;
            }
            for(let l of ['given','learn','blind'])for(let a of ['none','paid','blind']){
               $('law').value=l;$('event').value=a;
               let f=l=='blind'||a=='blind'?0:(l=='given'?1:ctx.count)*(a=='paid'?2:1);
               if(price(1)[1]!==f || $('qdim').textContent!==(f?num(f*norm):'Impossible'))return false
            }
            $('law').value='learn';$('event').value='paid';price(1)
            for(let i=0;i<n;i++){
                $('member').selectedIndex=i;
                if(Math.abs(run([])-bias)>1e-10)return false;
                $('isolate').click();
                if(word!==1<<i||Math.abs(perform()+bias)>1e-10)return false;
                for(let [j,q] of st.columns.entries()){
                    $('keys').children[j].click();
                    if(Math.abs(perform()-bias*((q>>i&1)?1:-1))>1e-10)return false;
                    $('keys').children[j].click();
                }
            }
            for(let j=0;j<3;j++){
                $('prior').selectedIndex=j;
                if(!(challenge()>=val(game.mixedBias)-1e-12))return false;
            }
            return true
        }""")
    snap(7,"clock")
    assert p.evaluate("""()=>{for(let t=6;t<=77;t++)for(let h=0;h<=4;h++){
        $("time").value=t;$("eta").value=h;let k=Math.floor(t/6);
        let alt=[0,2,3,4,5,5,7,7,7,7,7,7,8][k];
        if(clock()!==(h==4?1:h==3?alt:k+1))return false;
    }return true}""")
    for width in [1280,890,831,752,420,360]:
        p.set_viewport_size({'width':width,'height':1140})
        for m in (4,6):
            p.click('#rank'+str(m))
            p.click('#isolate')
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth"),width
            assert all(p.locator('#'+z).evaluate('(a)=>a.scrollWidth<=a.clientWidth+1') for z in ['device','price','game','clock'])
            assert p.evaluate("[...document.querySelectorAll('.card')].every(a=>a.scrollWidth<=a.clientWidth+1)"),width
    assert not errors,errors
    b.close()
print('Offline browser passed 3534 bias settings, 10 endpoints and 18 access contracts')
print('30 isolating scripts, 800 row-command pairs and 6 prior settings verified at the contact devices')
print('Both ranks checked at six widths without external requests')
print('360 clock contracts verified at 72 horizons')
