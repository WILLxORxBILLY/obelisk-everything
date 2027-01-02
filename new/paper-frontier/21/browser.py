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
    for k in ['depth','matrix','strip','nest','sweeps']:svg(k,k)
    for m in range(10,24):p.eval_on_selector('#rounds','(e,j)=>{e.value=j;e.oninput()}',m)
    for j in range(5):p.eval_on_selector('#levels','(e,j)=>{e.value=j;e.oninput()}',j)
    for i in range(2):
        p.select_option('#probe',str(i))
        assert p.evaluate("audit19.matrix()===0")
        p.evaluate("""()=>{for(let j=0;j<=169;j++){document.getElementById('played').value=j;if((audit19.matrix()===0)!==(j===169))throw Error('matrix')}
        for(let j=1;j<=+document.getElementById('layer').max;j++){document.getElementById('layer').value=j;audit19.depth()}}""")
    p.select_option('#case','4')
    svg('short','short')
    p.select_option('#offset','4');p.click('#cross')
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
           for(let r=1;r<DATA.cases[i].N-DATA.cases[i].j;r++){document.getElementById("offset").value=r;audit19.strip()} for(let t of [1,DATA.cases[i].W.length,...DATA.cases[i].rows.filter(x=>x[7]!==0).map(x=>x[0])]){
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
