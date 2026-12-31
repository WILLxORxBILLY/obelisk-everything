from pathlib import Path
from playwright.sync_api import sync_playwright
from fractions import Fraction as F
import shutil
from price import bounds
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    pg=browser.new_page(viewport={'width':1280,'height':1050},device_scale_factor=1.5)
    errors=[]
    pg.on('pageerror',lambda err:errors.append(str(err)))
    pg.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    def start():
        pg.set_content(Path('index.html').read_text())
        assert not errors,errors
        assert pg.evaluate('document.querySelectorAll("svg").length')==8
    def snap(i,part):
        pg.locator('#'+part).screenshot(path=f'figures/{i:02}-{part}.png')
    start()
    for i,part in enumerate(['price','operate','matrix','boundary'],1):snap(i,part)
    pg.locator('#mode').select_option(index=1);snap(5,'matrix')
    assert pg.evaluate("""()=>{
     if(!$('accepted').textContent.includes('-45/392')&&!$('accepted').textContent.includes('−45/392'))return false;
     $('mode').selectedIndex=2;matrix();if(!$('accepted').textContent.includes('3/14'))return false;
     for(let i=0;i<7;i++)for(let b=0;b<2;b++){
        $('chosen').selectedIndex=i;$('init').selectedIndex=b;reset();
        for(let j=0;j<128;j++){
          if(j){let x=j&-j;$('calls').children[Math.log2(x)].click()}
          if(word!==(j^(j>>1)))return false;
          if($('bit').textContent!=='Required bit '+(b^((word>>i)&1)))return false;
          if(!$('expect').textContent.includes('90.0892'))return false
        }
     }
     for(let j=0;j<=100;j++){
       $('ratio').value=j;boundary();
       if(!$('verdict').textContent.startsWith(j<=80?'Feasible':'Impossible'))return false;
     }
     for(let e of $('presets').children)e.click();$('saturate').click();$('equal').click();$('clear').click();
     return true
    }"""
    )
    values=pg.evaluate('()=>Array.from({length:40},(_,i)=>Array.from({length:501},(_,j)=>cost(i+1,500+j,1000).slice(0,2)))')
    for n,rows in enumerate(values,1):
        for i,got in enumerate(rows,500):
            r,l,h,t=bounds(n,F(i,1000))
            assert got==[2*n-h,2*n-l],(n,i,got,l,h)
    print('Eight charts, 20040 dimension tests, 1792 signed terminal decisions, 101 capture comparisons')
    pg.reload();start()
    for w in [360,390,768,1024,1280]:
        pg.set_viewport_size({'width':w,'height':980})
        for j in range(3):
            pg.locator('#mode').select_option(index=j)
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth'),(w,j)
        if w==390:snap(6,'operate')
    assert not errors,errors
    print('Five widths, including mobile, no page errors or external requests')
    browser.close()
