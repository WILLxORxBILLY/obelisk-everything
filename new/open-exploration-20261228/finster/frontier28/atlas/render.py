from playwright.sync_api import sync_playwright
from pathlib import Path
from shutil import which
import csv,math
from fractions import Fraction
assert __debug__
with open('boost.csv') as src:
    costs=[]
    for j,a,b,d,e in list(csv.reader(src))[1:]:
        assert int(j)==len(costs)
        costs.append([Fraction(a)+math.sqrt(2)*Fraction(b),Fraction(d)+math.sqrt(3)*Fraction(e)])
    assert len(costs)==71
with sync_playwright() as p:
 browser=p.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
 q=browser.new_page(offline=True,device_scale_factor=1.5)
 err=[];q.on('pageerror',lambda e:err.append(str(e)))
 q.set_content(Path('Frontier.html').read_text())
 q.set_default_timeout(4500)
 for w in [1360,385,320]:
    q.set_viewport_size({'width':w,'height':834})
    for i in range(12):
        q.locator('nav button').nth(i).click()
        assert q.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert q.locator('.kv').count()==4 and not err,err
        if w>400:
            q.locator('main').screenshot(path=f'{203+i}.png')
            print(i+203,q.locator('h1').inner_text())
        if i in [0,8]:
            s=q.evaluate('cv.toDataURL()')
            a=q.locator('canvas').bounding_box()
            x,y=a['x']+95,a['y']+75
            q.mouse.move(x,y);q.mouse.down();q.mouse.move(x+53,y+34);q.mouse.up()
            assert s!=q.evaluate('cv.toDataURL()')
        q.evaluate('for(let x of [R.min,R.max]){R.value=x;draw()}')
        if i==2:q.evaluate("for(let i=0;i<27;i++){R.value=i;draw()}")
        if i==9:q.evaluate("for(let j=0;j<57;j++){R.value=j;draw()}")
        if i==10:q.evaluate("for(let j=1;j<=100;j++){R.value=j;draw();if(+document.querySelectorAll('.kv b')[3].textContent<=.09)throw Error('loss')}")
        if w>400 and i==7:
            assert q.evaluate("let hist=[0,0,0,0,0,0,0]\nfor(let j=0;j<256;j++){R.value=j;draw();let [bad,cost]=[...document.querySelectorAll('.kv b')].map(b=>+b.textContent)\nhist[bad]++;if(Math.abs(cost-.94-8*bad/45)>.00000051)throw Error('price error')}\nhist")==[8,0,120,0,120,0,8]
        if w>400 and i==8:
            q.evaluate("""prices=>prices.forEach((pair,j)=>{
                R.value=j;draw()
                let [lo,hi,W,D]=[...document.querySelectorAll('.kv b')].map(b=>+b.textContent)
                if(!(lo>=1&&lo<=hi)||Math.max(Math.abs(pair[0]-W),Math.abs(pair[1]-D))>5.01e-7)
                    throw Error('boost error')
            })""",costs)
        q.locator('#reset').click()
        assert not err,err
 print('PASS twelve panels at 1360, 385 and 320 px, six rotations, 27 ledger selections, 256 masks, 57 reflections, 71 boosts and slider endpoints')
 browser.close()
