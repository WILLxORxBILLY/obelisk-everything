"""Headless, offline browser replay. Rebuild the eight static plates."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as s:
    b=s.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1280,'height':1100},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    p.set_content(Path('index.html').read_text())
    assert not errors,errors
    assert p.locator('svg').count()==8
    def snap(j,name):p.locator('#'+name).screenshot(path=f'figures/{j:02}-{name}.png')
    snap(1,'price')
    p.locator('#calls button').nth(1).click()
    snap(2,'device')
    p.locator('#n12').click()
    snap(3,'price')
    snap(4,'device')
    p.locator('#r').select_option(index=2)
    snap(5,'path')
    p.locator('#fork').select_option(index=1)
    snap(6,'path')
    p.locator('#rr').select_option(index=1)
    snap(7,'wave')
    assert p.evaluate("""()=>{
      for(const M of [11,12]){
        $('n'+M).click();
        for(let j=5000;j<=10000;j+=5){
           $('p').value=j;$('p').oninput();
           const d=(j===5000?12:2*M-(j<=(M==11?6342:6558)?5:3*j<=20000?4:4*j<=30000?3:6*j<=50000?2:M*j<=10000*(M-1)?1:0));
           if(parseInt($('dim').textContent)!==d)throw Error('wrong price '+j)
        }
        for(let id of ['lo','at','hi']){
           $(id).click();
           if(parseInt($('dim').textContent)!==2*M-5+Number(id==='hi'))throw Error(id)
        }
        for(let [i,x] of Array.from($('marks').children).entries()){
          x.click();
          if(parseInt($('dim').textContent)!==(i?2*M-5+i:12))throw Error(x.textContent)
        }
        for(let i=0;i<M;i++)for(let t=0;t<=1;t++){
           $('bit').selectedIndex=t;$('edge').selectedIndex=i;clearWord();
           for(const q of [i,(i+1)%M,i,(i+1)%M]){
              $('calls').children[q].click();
              if(!$('answer').textContent.startsWith('Answer '+(t^(word>>i&1))+' ·'))throw Error('command')
           }
        }
      }
      for(let i=0;i<5;i++){$('fork').selectedIndex=i;branch()}
      for(let i=1;i<=9;i++){$('distance').value=i;branch()}
      for(let i=0;i<10;i++){
         $('rr').selectedIndex=i;wave();$('r').selectedIndex=i;
         for(let j=2;j<=25;j++){$('k').value=j;shape()}
      }
      return !document.querySelector('main').textContent.includes('NaN')
    }""")
    for w in [360,390,768,1024,1280]:
        p.set_viewport_size({'width':w,'height':1024})
        for n in [11,12]:
            p.locator(f'#n{n}').click()
            for tag in ['lo','hi','at']:
                p.locator('#'+tag).click()
                assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(n,w,tag)
            if n==12 and w==390:snap(8,'price')
    assert not errors,errors
    print('Browser checked 2002 prices, six contacts or neighbors, 184 commands and 240 path settings')
    print('Eight charts at five widths, no script errors or network requests')
    b.close()
