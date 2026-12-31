from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as s:
    b=s.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1250,'height':1150},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url)if not r.url.startswith(('blob:','file:'))else None)
    p.set_content(Path('index.html').read_text())
    assert not errors,errors
    def snap(j,name):p.locator('#'+name).screenshot(path=f'figures/{j:02}-{name}.png')
    for i,name in enumerate(['tree','fixed','prices','walk','scaling'],1):snap(i,name)
    p.select_option('#trial',index=1);snap(6,'walk');snap(7,'pairs')
    p.locator('#positions button').nth(0).click()
    assert p.evaluate("""()=>{
       let h=Array(13).fill(0)
       for(let i=0;i<32;i++)for(let a=0;a<=12;a++)for(let b=a+1;b<=13;b++){
         if(a===0&&b!==13)continue
         h[decode(i,[a,b]).length]++
       }
       if(h.join()!==data.small.six.hist.join())return false
       for(let [id,n] of [['row',32],['frame',32],['T',81],['trial',6],['r',65]]){
        for(let x=id==='r'?4:0;x<n;x++){
          if(id==='trial')el(id).selectedIndex=x;else el(id).value=x;el(id).oninput()
          if(/NaN|Infinity|undefined/.test(document.body.innerText))throw Error(id+' '+x+' '+document.body.innerText.match(/.{0,24}(NaN|Infinity|undefined).{0,24}/g))
        }
       }
       for(let m=2;m<=16;m++){
        el("pairsM").value=m;pairs()
        let c=1+Math.floor(m*(m-1)/4)
        if(Number(el("pairsQ").max)!==c)throw Error("length")
        for(let j=0;j<=c;j++){
         el("pairsQ").value=j;pairs()
         if(/NaN|Infinity|undefined|-[0-9]/.test(el("pairs").innerText))throw Error("labels")
        }
        if(!el("leftNote").innerText.startsWith("1 frame remains"))throw Error("closure")
       }
       return true
    }""")
    for w in [1280,910,821,768,414,360,320]:
        p.set_viewport_size({'width':w,'height':1150})
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        assert p.evaluate("[...document.querySelectorAll('article')].every(e=>e.scrollWidth<=e.clientWidth+1)"),w
        bad=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{
          let b=t.getBBox();return b.x< -1||b.x+b.width>501||b.y< -1||b.y+b.height>t.ownerSVGElement.viewBox.baseVal.height+1
        }).map(e=>e.textContent)""")
        assert not bad,(w,bad)
    assert not errors,errors
    b.close()
print('Offline render · seven plates, seven widths, SVG bounds, all 2528 adaptive outcomes')
print('32 distance rows, 81 budgets, six experimental traces, 61 growth settings, paired schedules through 16 vertices')
