"""Offline controls and browser replay. No network calls, no proof by pixels."""
from pathlib import Path
from fractions import Fraction as F
from playwright.sync_api import sync_playwright
from shutil import which
import json
assert __debug__
doc=Path('Recovery.html').read_text()
data=json.loads(Path('data.json').read_text())
cuts=[]
for k in range(51):
    a,b=5*k,200+k
    v=[]
    for num,den,key in [(a,b,'mesh'),(k,50,'cells')]:
        v.append(sum(j*den<=num*n<(j+1)*den or (num==den and j+1==n) for i,j,n in data[key]))
    cuts.append(v)
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
    q=browser.new_page(offline=True,device_scale_factor=1.5)
    errors=[]
    q.on('request',lambda r: errors.append(r.url))
    q.on('pageerror',lambda e: errors.append(str(e)))
    q.set_content(doc)
    q.set_default_timeout(4000)
    for w in (1360,385,320):
        q.set_viewport_size(dict(width=w,height=890))
        for k in range(q.locator('nav button').count()):
            q.locator('nav button').nth(k).click()
            assert q.evaluate('document.documentElement.scrollWidth<=innerWidth')
            assert not errors,errors
            if w==1360:
                q.locator('main').screenshot(path=f'{215+k}.png')
                print(215+k,q.locator('h1').inner_text())
            if k in (0,4):
                def state(): return q.evaluate('cv.toDataURL().length')
                a=state()
                q.locator('canvas').press('ArrowRight')
                b=state()
                box=q.locator('canvas').bounding_box()
                x,y=box['x']+90,box['y']+52
                q.mouse.move(x,y)
                q.mouse.down()
                q.mouse.move(x+35,y+25)
                q.mouse.up()
                assert a!=b and b!=state()
            assert q.evaluate("""full=>{
                let e=+R.min,f=+R.max
                let checks=full?Array.from({length:f-e+1},(_,i)=>i+e):[e,f]
                let entries=[];
                for(let x of checks){
                    R.value=x;draw()
                    let a=[...document.querySelectorAll('.kv b')].map(i=>i.textContent);
                    if(a.length!=4||/NaN|undefined|Infinity/.test(a.join('')))throw Error('invalid output')
                    entries.push(a)
                }
                return entries.length>0
            }""",w==1360)
            q.locator('#reset').click()
            assert not errors,errors
    q.evaluate("""cuts=>{
       const rat=s=>{let [a,b]=String(s).split("/");return +a/(b?+b:1)};
       init(6);
       cuts.forEach((v,i)=>{
           R.value=i;draw()
           if([...document.querySelectorAll('.kv b')].slice(2).some((x,k)=>parseInt(x.textContent)!==v[k]))throw Error('cell selection')
       })
       init(2)
       for(let i=0;i<=100;i++){
         let q=i/100,b=43.52*(q*q+(1-q)**2);
         if(Math.abs(b-rat(D.law[i][1]))>1e-10||b-4<rat(D.law[i][2]))throw Error('mass')
       }
       init(5)
       for(let i=0;i<=16;i++){
         R.value=i;draw();
         if(Math.abs(+document.querySelectorAll('.kv b')[3].textContent-rat(D.gram[i]))>5.001e-8)throw Error('Gram')
       }
    }""",cuts)
    print('PASS offline at 1360, 385 and 320 px, all controls, keyboard and pointer rotations')
    print('PASS 51 exact cross sections, 101 independent mixtures, 17 localized Gram averages')
    browser.close()
