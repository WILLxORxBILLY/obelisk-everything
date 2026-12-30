from pathlib import Path
from playwright.sync_api import sync_playwright
import sys,shutil
out=Path(sys.argv[1])
with sync_playwright() as pt:
    b=pt.chromium.launch(executable_path=shutil.which('chromium'))
    page=b.new_page(viewport={'width':1160,'height':870},offline=True)
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('atlas/index.html').read_text())
    def snap(key):
        assert not errors,errors
        assert page.locator('#mass rect').count()>28
        page.evaluate('scrollTo(0,0)')
        page.screenshot(path=str(out/(key+'.png')),full_page=True)
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert page.evaluate("!document.body.innerText.includes('NaN')")
    def setv(k,v):page.locator('#'+k).select_option(v)
    def tick(i):page.locator('#tick').fill(str(i))
    def value(k):return page.locator('#'+k).inner_text()
    snap('main')
    assert value('closed')=='10' and value('rank')=='3'
    tick(6)
    assert value('closed')=='68'
    setv('receipt','move')
    assert value('ratio')=='1.5'
    setv('g','UVZ')
    assert value('ratio')=='1.5'
    setv('g','UVZabcd')
    assert value('ratio')=='1'
    page.locator('#rev').click();page.locator('#fold').click();page.locator('#angle').fill('110')
    setv('g','U');setv('mode','res')
    assert value('rank')=='0'
    snap('res')
    for r in ['47/100','49/100','1']:
        setv('speed',r)
        assert value('rank')=='0'
        assert page.evaluate('Math.abs(P.P[0][0][1]-(2*Math.sqrt(3)-3))<1e-12')
    snap('res2')
    setv('g','UV');assert value('rank')=='1'
    setv('mode','cycle');assert value('rank')=='2'
    setv('extra','1');assert value('rank')=='3'
    setv('mode','pulse');assert value('records')=='300' and value('rank')=='3'
    setv('rate','1/4');assert value('tape')=='129 to 512'
    setv('tolerance','1/10');assert value('tape')=='66 to 272'
    setv('rate','1/2');setv('tolerance','0');assert value('tape')=='128'
    setv('rate','1/4')
    setv('act','0');assert value('rank')=='0'
    setv('act','1')
    page.locator('#play').click()
    page.wait_for_function('t===5')
    page.locator('#play').click()
    assert value('records')=='180'
    snap('pulse')
    setv('mode','signed');assert value('rank')=='1'
    page.set_viewport_size({'width':390,'height':850})
    snap('phone')
    setv('mode','once');snap('phone2')
    result=page.evaluate("""()=>{
       let n=0;
       for(let key of Object.keys(DATA.paths)){
         let [m,q,a,c]=key.split('|');
         $('mode').value=m;$('rate').value=q;$('past').value=a;$('act').value=c;
         $('tick').value=n%7;draw();n++;
         for(let i of ticks){
          for(let v of [P.s[i],P.f[i]])if(Math.abs(sum(v)-1)>1e-12)throw Error(key);
          if(i>0)for(let j of seq(P.K.length)){
            let z=sum(P.s[i].map((p,x)=>p*P.rev[i-1][x][j]));
            if(Math.abs(P.s[i-1][j]-z)>1e-12)throw Error(key)
          }
         }
         if(document.documentElement.scrollWidth>innerWidth||/NaN|undefined/.test(document.body.innerText))throw Error(key)
       }return n}""")
    assert result==168 and not errors,errors
    print('offline Chromium',b.version,'168 laws; posterior reverse error < 1e-12; all fixtures, receipts, timer, charts, 390 & 1160 px')
    b.close()
