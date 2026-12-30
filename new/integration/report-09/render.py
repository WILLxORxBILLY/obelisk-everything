from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
sections=['fibre9','cost9','game9','toggle9','fork9','clock9']
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    page=b.new_page(viewport={'width':1280,'height':1050},device_scale_factor=1.5)
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    def start():
        page.set_content(Path('index.html').read_text())
        assert not errors,errors
        assert page.evaluate('document.querySelectorAll("svg").length')==99, page.evaluate('document.querySelectorAll("svg").length')
    start()
    for j,k in enumerate(sections):page.locator('#'+k).screenshot(path=f'figures/{j+1:02}-{k}.png')
    print('99 SVG panels including the previous interactive fixtures')
    assert page.evaluate("""()=>{
     const d=D.nine,get=k=>$(k+'9'),set=(k,v)=>{get(k).value=v;get(k).oninput()},assert=(k,v)=>{
        if(!get(k).textContent.includes(v))throw new Error(k+' expected '+v+' found '+get(k).textContent)
     },fmt=t=>BigInt(t).toLocaleString('en-US')
     for(let n of [4,6]){
       set('rank',n)
       for(let t=+get('t').min;t<=+get('t').max;t++){
         set('t',t);let row=d['rank'+n].layers[t-1]
         assert('trendmsg',fmt(row.dated));assert('trendmsg',fmt(row.width))
         for(let [k,w] of Object.entries(row.endpoints)){
            set('kind',k);assert('mult',fmt(w))
         }
       }
     }
     for(let [i,r] of d.minimax.entries()){
       set('panel',i);assert('score',(Number(r.floor)/1e12).toFixed(12))
       for(let [k,v] of r.shape.entries()){set('shape',k);assert('shapeMsg',fmt(v[0]))}
     }
     for(let b=0;b<2;b++){
       get('basis').selectedIndex=b;get('basis').oninput();get('clear').click()
       get('first').click();assert('state','First parity 1');get('second').click();assert('state','second parity 1')
     }
     for(let j=0;j<512;j++){
       set('lag',j);assert('lagMsg',(d.bridges.cycle+d.bridges.cycle).slice(j,j+9))
     }
     for(let n=2;n<=32;n++){
       set('cases',n)
       for(let i=0;i<50;i++){
         set('err',i)
         if(i===0)assert('toggleMsg',2*n+' exactly')
         if(i>=15)assert('toggleMsg',2*Math.ceil(n/2)+' exactly')
       }
     }
     for(const e of document.querySelectorAll('.r9 select,.r9 input')){
       for(let i=e.options?0:+e.min;i<=(e.options?e.options.length-1:+e.max);i++){
         if(e.options)e.selectedIndex=i;else e.value=i
         e.oninput()
         if(/NaN|undefined|Infinity/.test(e.closest('section').innerHTML))throw new Error(e.id)
       }
     }
     for(const id of ['pairIndex7','beta7','split7','frac7','people8','ticks8','word8']){
        let f=$(id)
        for(let i=f.options?0:+f.min;i<=(f.options?f.options.length-1:+f.max);i++){
          if(f.options)f.selectedIndex=i;else f.value=i
          f.oninput()
          if(id==='pairIndex7'&&!$('gramMsg7').textContent.includes('z = '+D.seven.precision.gram[i-3][3]+' '))return false
        }
     }
     return [...document.querySelectorAll('a[href^="#"]')].every(a=>document.getElementById(a.hash.slice(1)))
    }""")
    print('All benchmark fibre menus, 12 code lotteries, 1550 toggle budgets, 512 phase windows and every new control')
    page.reload();start()
    for w in [360,390,768,1024,1280]:
        page.set_viewport_size({'width':w,'height':980})
        page.wait_for_timeout(100)
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        if w==390:page.locator('#game9').screenshot(path='figures/07-mobile.png')
    assert not errors,errors
    print('Five layout widths, no page errors or external requests')
    b.close()
