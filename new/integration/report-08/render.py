from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil,json
sections=['bridge8','play8','clock8','signed8','power8','limit8']
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    page=b.new_page(viewport={'width':1280,'height':1050},device_scale_factor=1.5)
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    page.set_content(Path('index.html').read_text())
    assert not errors,errors
    assert page.evaluate("document.querySelectorAll('svg').length")==85,page.evaluate("document.querySelectorAll('svg').length")
    for j,k in enumerate(sections):page.locator('#'+k).screenshot(path=f'figures/{j+1:02}-{k}.png')
    page.locator('#design8').locator('..').screenshot(path='figures/08-design8.png')
    assert page.evaluate("""()=>{
      for(let n=3;n<=15;n++){
        $('size8').value=n;$('size8').oninput()
        for(let d=2;d<=Math.min(n-1,6);d++){
          $('width8').value=d;$('width8').oninput()
          let r=D.eight.design.cyclic.find(c=>c.n===n&&c.d===d)
          if(!$('diffText8').textContent.includes('lower bound '+r.eta))return false
        }
      }
      for(const id of ['pairIndex7','beta7','split7','frac7']){
        let f=$(id)
        for(let i=+f.min;i<=+f.max;i++){
          f.value=i;f.oninput()
          if(id==='pairIndex7'&&!$('gramMsg7').textContent.includes('z = '+D.seven.precision.gram[i-3][3]+' '))return false
        }
      }
      const d=D.eight, set=(k,v)=>{$(k+'8').value=v;$(k+'8').oninput()},has=(k,z)=>$(k+'8').textContent.includes(z)
      for(let e of d.dictionary){set('word',e.index); if(!has('rule',e.deterministic_rule))return false}
      for(let i=0;i<=16;i++){set('policy',i);if(!has('privateText',i===16?'¾':d.games.plans[i].win.reduce((x,y)=>x+y)+'/4'))return false}
      for(let i=0;i<d.clocks.rows.length;i++){
        set('prime',i)
        for(let z=0;z<=95;z++){set('ticks',z);if(!has('cycleText','Current case '+z%d.clocks.rows[i].n+' modulo'))return false}
      }
      for(let l of Object.keys(d.defect)){
        set('law',l)
        for(let i=0;i<=6;i++){set('order',i);if(!has('returnText','Toeplitz rank '+d.defect[l].toeplitz[i]))return false}
      }
      for(let i=0;i<$('alpha8').options.length;i++){
        set('alpha',i)
        let name=$('alpha8').options[i].textContent
        let q=d.paths.powers.find(([m,n])=>m+'/'+n===name)
        if(!has('pathText',q[2].split('').join(' → ')))return false
      }
      for(const e of document.querySelectorAll('.op8 select,.op8 input')){
        for(let i=e.options?0:+e.min;i<=(e.options?e.options.length-1:+e.max);i++){
          if(e.options)e.selectedIndex=i;else e.value=i
          e.oninput()
          if(/NaN|undefined|Infinity/.test(e.closest('article').innerHTML))return false
        }
      }
      return true
    }"""
    )
    print('55 cyclic designs, 32 tokens, 17 policies, 960 ticks, 28 return prefixes, all new slider and menu values')
    page.reload()
    page.set_content(Path('index.html').read_text())
    for w in [360,390,768,1024,1280]:
        page.set_viewport_size({'width':w,'height':1000})
        page.wait_for_timeout(120)
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        if w==390:page.locator('#clock8').screenshot(path='figures/07-mobile.png')
    assert not errors,errors
    print('85 drawing panels, 5 viewport widths, no page errors or external requests')
    b.close()
