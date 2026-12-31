"""Render and exercise the offline experiment at desktop and phone widths."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as s:
    b=s.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1280,'height':1120},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    p.set_content(Path('index.html').read_text())
    assert not errors,errors
    def snap(j,name):p.locator('#'+name).screenshot(path=f'figures/{j:02}-{name}.png')
    for j,k in enumerate('clock walk noise receipt undo spin'.split(),1):snap(j,k)
    p.locator('#fast').click()
    p.select_option('#q','24')
    snap(7,'walk')
    p.locator('#extra').press('End')
    p.locator("#extra").blur()
    snap(8,'undo')
    snap(9,'merge')
    assert p.evaluate("""()=>{
      for(let i=0;i<25532;i++){
        let m=grid(i,21,4).taps,{P,id}=path(m);
        if(runCode(m)[14][0]!==i||id!==i||P.length>7||m.join()!=grid(i,24,4).taps.join())return false;
      }
      for(let [j,[a,b,d,z,u,v]] of F.prices.entries()){
         $('o2').value=a;$('o4').value=b;
         let x=grid(u,21,4).taps,y=grid(v,21,4).taps;
         if(Math.max(...x.map((w,i)=>[3+a,9+b].includes(i)?0:Math.abs(w-y[i])))!==z)return false;
         for(let e of [0,z/2,2.5]){$('eps').value=e;noise();if($('boundary').classList.contains('hot')!==(e>=z/2))return false}
      }
      for(let i=0;i<45;i++){$('cell').value=i+1;$('age').value=i%37;clock()}
      for(let i=0;i<6;i++)for(let j of [0,3]){$('pair').selectedIndex=i;$('extra').value=j;if((undo()===0)!==(j===0))return false}
      for(let i=0;i<15;i++){$('slot').value=i;merge();$('fault').value=i;receipt()}
      for(let i=1;i<=10;i++)for(let j=1;j<=i;j++){$('left').value=i;$('ask').max=i;$('ask').value=j;$('dim').value=i*j;spin()}
      for(let k=0;k<4;k++)for(let t=0;t<=4;t++){$('how').selectedIndex=k;$('tick').value=t;walk()}
      return !/NaN|undefined|Infinity/.test(document.body.innerText)}""")
    for w in [1280,900,831,760,412,360,320]:
        p.set_viewport_size({'width':w,'height':1140})
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth"),w
        assert p.evaluate("[...document.querySelectorAll('.card')].every(a=>a.scrollWidth<=a.clientWidth+1)"),w
    assert not errors,errors
    b.close()
print('Offline · 7 viewport widths, 9 plates, 25532 policy and carrier paths checked at both denominators')
print('45 trace intervals, 37 stops, 27 noise tests, 15 receipt settings, 12 alias trials, 55 spin subsets by size')
