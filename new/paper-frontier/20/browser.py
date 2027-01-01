import sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    p=b.new_page(viewport={'width':1420,'height':1010},device_scale_factor=1.6)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    assert not errors,errors
    assert p.evaluate("audit19.gl")
    p.screenshot(path=out/'screen.png')
    p.locator('#stage').screenshot(path=out/'braid.png')
    def svg(id,name):
        (out/(name+'.svg')).write_text(p.locator('#'+id).inner_html()+'\n')
    for k in ['history','life','codes','graph']:svg(k,k)
    for k in ['arch','tensor']:svg(k,k)
    p.select_option('#case','1')
    p.locator('#stage').screenshot(path=out/'word.png')
    p.select_option('#case','4')
    svg('short','short')
    for j in range(7):
        p.select_option('#example',str(j))
        p.select_option('#leaf',str(j))
        p.locator('#terms button').nth(j).click()
        assert 'Incomplete' in p.locator('#treeinfo').inner_text()
        p.locator('#terms button').nth(j).click()
        assert 'matches' in p.locator('#treeinfo').inner_text()
    p.click('#flat');p.click('#iso')
    for k in ['csv','png']:
        with p.expect_download() as f:p.click('#'+k)
        assert f.value.path().stat().st_size>100
    for k in ['prev','next','change','jump','visit']:p.click('#'+k)
    p.select_option('#wire','2')
    for i in range(4):
        btn=p.locator('#toggles button').nth(i)
        btn.click()
        assert not p.locator('#distinct').inner_text().startswith('11 ')
        btn.click()
    count=p.evaluate("""()=>{
       let n=0
       for(let i=0;i<5;i++){
           document.getElementById('case').value=i;audit19.choose()
           for(let t of [1,DATA.cases[i].W.length,...DATA.cases[i].rows.filter(x=>x[7]!==0).map(x=>x[0])]){
              audit19.set(t);n++
              if(document.querySelector('#instant').innerHTML.includes('NaN'))throw Error('invalid coordinates')
           }
           for(let k of Object.keys(DATA.cases[i].E)){document.querySelector('#resident').value=k;audit19.life();n++}
       }
       for(let i=0;i<16;i++){document.querySelector('#size').value=i;audit19.plot();n++}
       return n}""")
    p.set_viewport_size({'width':380,'height':860})
    assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    print(count,'view checks, four deletions, exports and mobile width passed')
    b.close()
