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
    p.locator('#bank button').nth(26).click()
    snap(1,'tap')
    snap(2,'game')
    snap(3,'clock')
    p.select_option('#mode','solo')
    p.select_option('#start','unknown')
    snap(4,'clock')
    snap(5,'history')
    snap(7,'orbit')
    snap(8,'endpoint')
    p.select_option('#install','direct')
    p.select_option('#actor','3')
    p.select_option('#fault','spoof')
    snap(6,'tap')
    assert p.evaluate("""()=>{
      $('install').value='prepared';$('fault').value='ok';
      for(let a of Pn.actors){
       $('actor').value=a;
       for(let i=1;i<=63;i++){
         let y=0;for(let k=0;k<4;k++)y|=(a>>(2*k+1)&1)<<k;
         if((mul(i,y)*16+y)!==Pn.words[i-1][y-1])return false
       }
       site=1+a%63;
       if(show()!==Pn.words[site-1][(show()&15)-1])return false
      }
      for(let x=0;x<5;x++){
        $('fault').selectedIndex=x;
        let z=show();if((z>0)!==(x==0||x==4))return false
      }
      for(let i=0;i<=100;i++){
        $('rho').value=i;
        for(let t of [51,75,80,100]){
          $('goal').value=t;
          let q=decision(),v=i/100;
          if((q===0)!==(t*(6300+i)>100*(6300-62*i)))return false;
          if(q && (100-i)*q+i<64*t)return false
        }
      }
      for(let i=0;i<4;i++){
        $('mode').selectedIndex=i;$('test').selectedIndex=i;
        for(let j=0;j<2;j++){$('start').selectedIndex=j;clock()}
        for(let t=1;t<=64;t++){$('t').value=t;history()}
      }
      for(let i=0;i<=36;i++){$('age').value=i;clock()}
      for(let i=1;i<=63;i++)for(let n=0;n<=12;n++){
        $('slot').value=i;$('length').value=n;
        let {word,steps}=data.tours[i-1];
        if(orbit()!==(n%2?word:0))return false;
        let [v,a,w]=steps[n%6];
        if((v^a)!==w || w!==steps[(n+1)%6][0])return false;
      }
      for(let n=1;n<=36;n++){
        $('tries').value=n;
        if(endpoint()!==1+n*63)return false;
      }
      return true}""")
    for w in [1280,890,831,752,420,360]:
        p.set_viewport_size({'width':w,'height':1140})
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth"),w
        assert p.evaluate("[...document.querySelectorAll('.card')].every(a=>a.scrollWidth<=a.clientWidth+1)"),w
    assert not errors,errors
    b.close()
print('Offline atlas verified at 6 widths, 7560 field products, all actors, 5 fault settings')
print('404 price checks, 8 service configurations, 37 stop settings, 256 moment and history settings')
print('819 source trajectory settings, every installed tag, zero through two laps')
print('36 exact repeated-contact endpoint prices')
