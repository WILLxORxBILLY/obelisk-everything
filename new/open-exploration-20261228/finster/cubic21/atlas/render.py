"""Regression of every panel. No server or network needed."""
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
import json
if not __debug__:raise SystemExit(2)
with sync_playwright() as e:
    browser=e.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
    page=browser.new_page(device_scale_factor=1.5,offline=True,viewport=dict(width=1340,height=790))
    errors=[]
    page.on('pageerror',lambda v:errors.append(str(v)))
    page.set_default_timeout(5000)
    page.set_content(Path('Cubic.html').read_text())
    assert not errors,errors
    def tab(i):
        page.locator('nav button').nth(i+35).click()
    def check():
        assert not errors,errors
        assert not page.locator('main svg [fill=""], main svg [fill="undefined"]').count()
        assert page.evaluate('()=>document.body.scrollWidth<=innerWidth+1')
        text=page.locator('main').inner_text()
        assert all(x not in text for x in ['NaN','undefined','Infinity']),text[:500]
    def snap(name):
        check()
        print(name,page.evaluate('()=>[innerWidth,document.body.scrollHeight]'))
        style=page.add_style_tag(content='header nav, #h9fix {display:none}header .row{margin:0}')
        page.screenshot(full_page=True,path=name+'.png')
        style.evaluate('el=>el.remove()')
    def pick(sel,j): page.locator('#'+sel).select_option(str(j))
    def slider(sel,j):page.locator('#'+sel).evaluate("(el,n)=>{el.value=n;el.dispatchEvent(new Event('input'))}",j)
    for i,(name,ids) in enumerate([
        ('145-pack',['point21','error21']),('146-turn',['turn21','site21']),('144-groups',['count21','total21']),('138-round',['obs21','sample21']),('139-split',['mean21','case21']),('140-rank',['shell21','harm21']),
        ('141-quartic',['dim21','width21']),('142-cone',['mark21','raise21']),('143-stop',['shift21','level21'])]):
        tab(i-35);snap(name)
        for q in ids:
            page.evaluate("""sel=>{
                let e=document.querySelector('#'+sel+'12');
                for(let v=0;v<=+e.max;v++) {
                  e.value=v;e.dispatchEvent(new Event('input'));
                  let m=document.querySelector('main');
                  if(/NaN|undefined|Infinity/.test(m.textContent)||m.querySelectorAll('svg').length<2) throw Error(sel+' '+v);
                }
            }""",q)
            check()
    for i,(name,ids) in enumerate([
        ('130-endpoints',['endpoint20','cover20']),('131-refine',['floor20','probe20']),('132-upper',['row20','fix20']),
        ('133-cubic',['degree20','mean20']),('134-native',['mask20','time20']),('135-chart',['hits20','coef20']),('136-selected',['frac20']),('137-balance',['mix20','plane20'])]):
        tab(i-26);check()
        for q in ids:
            page.evaluate("""sel=>{
                let e=document.querySelector('#'+sel+'12');
                for(let v=0;v<=+e.max;v++) {
                  e.value=v;e.dispatchEvent(new Event('input'));
                  let m=document.querySelector('main');
                  if(/NaN|undefined|Infinity/.test(m.textContent)||m.querySelectorAll('svg').length<2) throw Error(sel+' '+v);
                }
            }""",q)
            check()
    for i,(name,ids) in enumerate([
        ('124-pivots',['pick19','size19']),('125-budgets',['tail19','shift19']),('126-exchange',['price19','delta19']),
        ('127-split',['split19','region19']),('128-compression',['eff19','tol19']),('129-records',['record19','sign19'])]):
        tab(i-18);check()
        for q in ids:
            page.evaluate("""sel=>{
                let e=document.querySelector('#'+sel+'12');
                for(let v=0;v<=+e.max;v++) {
                  e.value=v;e.dispatchEvent(new Event('input'));
                  let m=document.querySelector('main');
                  if(/NaN|undefined|Infinity/.test(m.textContent)||m.querySelectorAll('svg').length<2) throw Error(sel+' '+v);
                }
            }""",q)
            check()
    for i,(name,ids) in enumerate([
        ('118-jets',['base18','trace18']),('119-repair',['diag18','sector18']),('120-lift',['rot18']),('121-partners',['menu18','step18']),('122-caps',['eps18','harm18']),('123-index',['mode18','angle18'])]):
        tab(i-12);check()
        for q in ids:
            page.evaluate("""sel=>{
                let e=document.querySelector('#'+sel+'12');
                for(let v=0;v<=+e.max;v++) {
                  e.value=v;e.dispatchEvent(new Event('input'));
                  let m=document.querySelector('main');
                  if(/NaN|undefined|Infinity/.test(m.textContent)||m.querySelectorAll('svg').length<2) throw Error(sel+' '+v);
                }
            }""",q)
            check()
    for i,(name,ids) in enumerate([
        ('112-wire',['length17','fault17']),('113-price',['omit17']),('114-inverse',['size17']),('115-edges',['test17']),('116-dual',['mix17','outer17']),('117-modes',['window17','deg17'])]):
        tab(i-6);check()
        for q in ids:
            page.evaluate("""sel=>{
                let e=document.querySelector('#'+sel+'12');
                for(let v=0;v<=+e.max;v++) {
                  e.value=v;e.dispatchEvent(new Event('input'));
                  let m=document.querySelector('main');
                  if(/NaN|undefined|Infinity/.test(m.textContent)||m.querySelectorAll('svg').length<2) throw Error(sel+' '+v);
                }
            }""",q)
            check()
    for i,(name,ids) in enumerate([
        ('105-frame',['site16','mix16']),('106-local',['pick16']),('107-dual',['edge16']),('108-pivots',['marks16','budget16']),('109-lift',['house16','column16']),('110-law',['loss16']),('111-panel',['rank16','scale16'])]):
        tab(i);check()
        for q in ids:
            q+='12'
            last=int(page.locator('#'+q).get_attribute('max'))
            for v in range(last+1):slider(q,v);check()
    for i,(name,ids) in enumerate([
        ('99-mark',['mass15','order15']),('100-price',['depth15']),('101-cube',['height15','save15']),('102-lift',['size15']),('103-marks',['assign15','mix15']),('104-probe',['power15'])]):
        tab(i+7);check()
        for q in ids:
            q+='12'
            last=int(page.locator('#'+q).get_attribute('max'))
            for v in range(last+1):slider(q,v);check()
    for i,(name,ids) in enumerate([
        ('92-joint',['abs14','q14','mark14']),('93-debt',['root14','step14']),('94-split',['ratio14']),
        ('95-profile',['tick14','row14']),('96-budget',['index14']),('97-rows',['cap14','share14']),('98-modes',['size14'])]):
        tab(i+13);check()
        for q in ids:
            q+='12'
            last=int(page.locator('#'+q).get_attribute('max'))
            for v in [0,1,last//2,last-1,last]:
                slider(q,v);check()
        if i==6:
            for j in range(4):pick('kind1412',j);check()
        if i==2:
            for j in range(4):pick('sel1412',j);check()
        if i==3:
            for j in range(2):pick('order1412',j);check()
            for j in range(168):slider('row1412',j);check()
    tab(34)
    page.locator('#map12').click(position=dict(x=2,y=3))
    page.locator('#last12').click()
    assert '269394' in page.locator('#trace12').inner_text()
    tab(42)
    for name,v in [('weak','267754'),('hole','Open'),('full','Certified')]:
        page.locator('#'+name+'11').click()
        assert v in page.locator('#cell11').inner_text()
    page.locator('#map11').click(position=dict(x=2,y=3))
    check()
    assert page.evaluate("()=>mask11.length===269745 && range(734).every(i=>range(734).filter(j=>mask11.charCodeAt(id11(i,j))===0).length===ledger11.debit[i][0])")
    tab(43)
    for i in range(15):slider("dim11",i);check()
    for i in range(20,96):
        tab(i);check()
    for i in (96,97,98):
        tab(i)
        fr=page.frame_locator('iframe')
        page.wait_for_function("i=>document.querySelector('iframe').contentDocument?.body?.innerText.length>200 && document.querySelector('iframe').contentDocument.querySelector(i)",arg=['h1','#weak','h1'][i-96])
        if i==97:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
        if i==98:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i+35,fr.locator('h1').first.inner_text())
    page.set_viewport_size(dict(width=385,height=750))
    for i in range(-35,96):
        tab(i);check()
    browser.close()
    print("PASS 134 offline views, 131 mobile layouts, sliders, all 168 configurations, both profile orders, audit picks and prior controls.")
