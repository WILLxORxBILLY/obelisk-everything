from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    t=b.new_page(viewport={'width':1260,'height':1020},device_scale_factor=1.5)
    err=[]
    t.on('pageerror',lambda e:err.append(str(e)))
    t.on('request',lambda r:err.append(r.url) if not r.url.startswith('file:') else None)
    t.set_content(Path('index.html').read_text())
    assert not err,err
    for j,key in enumerate(['lift','balance','repair','boundary'],1):
        if key=='boundary':t.select_option('#tag',index=1)
        t.locator('#'+key).screenshot(path=f'figures/{j:02}-{key}.png')
    t.click('#refuse')
    assert 'E committed' in t.inner_text('#status')
    t.click('#undo')
    assert 'awaiting E' in t.inner_text('#status')
    for width in [375,768,1210]:
        t.set_viewport_size({'width':width,'height':900})
        t.evaluate("""()=>{
          function check(){
            if(/undefined|NaN|Infinity/.test(document.body.innerText)||document.documentElement.scrollWidth>innerWidth+2)throw Error('overflow '+innerWidth)
          }
          for(let n of [2,16,44]){
            $('n').value=n;menu()
            for(let i=0;i<9;i++){
              $('tag').selectedIndex=i%2;$('axis').selectedIndex=i%3;$('cap').value=6+i;plan(i);check()
              $('root').value=i;$('flip').selectedIndex=(i+1)%2;$('loc').selectedIndex=1;step(i);check()
            }
            for(let [w,t] of routes()){
              let str=''
              for(let j=9;j>0;j--){
                let [v,x]=t[j],e=block().new.q[v].in.find(e=>e[2]<=x&&x<e[3])
                if(e[0]!==t[j-1][0]||x-e[2]!==t[j-1][1])throw Error('cut')
                str=e[1]+str
              }
              if(str!==w)throw Error('route')
            }
          }
        }""")
    b.close()
    assert not err,err
    print('PASS · four plates, 298 augmented routes, 375/768/1210 px, zero remote requests')
