"""Build and verify the self-contained viewer and publication plates."""
import sys,shutil
from pathlib import Path
from base64 import b64encode
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
html=Path('studio.html').read_text().replace('INSERTJOINT',Path('joint.json').read_text()).replace('OLDERLAB',b64encode(Path('../15/Lab.html').read_bytes()).decode())
Path('Lab.html').write_text(html)
with sync_playwright() as w:
 b=w.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--disable-webgl'])
 p=b.new_page(viewport={'width':1180,'height':900})
 p.set_default_timeout(6000)
 errors=[]
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(html)
 assert not errors,errors
 for ident,name in [('j','Junction'),('r','Routes'),('h','Triangles')]:
    Path(name+'.svg').write_text(p.locator('#'+ident).inner_html()+'\n')
    p.locator('#'+ident).screenshot(path=out/(name+'.png'))
 assert p.evaluate("""()=>D.letters.every(X=>faces(X.length).every(f=>[0,1,2,3].every(h=>{
    let u=compute(pair(X,f),h,false)[4];return u[1]===h&&u[2]===1})))""")
 for i in range(6):
    p.select_option('#panel',index=i);p.click('#fail')
    assert 'Failure' in p.inner_text('#j')
    p.uncheck('#bare')
    assert 'restored' in p.inner_text('#j')
 assert p.evaluate("""()=>{let m=0;for(let k=2;k<=6;k++){
   $('k').value=k;routes(true);
   for(let j=0;j<3;j++){
    $('route').selectedIndex=j;
    for(let i=0;i<(k===4?8:1<<k);i++){
       $('init').value=i;routes();if(!$('outr').textContent.startsWith('The two'))return false;
       if(k===4){$('defect').checked=true;routes();m+=Number($('outr').textContent.startsWith('The modified'));$('defect').checked=false}
    }
   }
 }return m>0}""")
 for n in (6,9,20):
    p.evaluate(f"$('n').value={n};hard()")
    assert str(((n-4)**2//4+1)//2)+' bits' in p.inner_text('#h')
 with p.expect_download() as d:p.click('[data-save=j]')
 assert d.value.path().stat().st_size>3000
 p.set_viewport_size({'width':380,'height':820})
 assert p.evaluate('document.documentElement.scrollWidth<=380')
 p.click('#prior summary')
 p.wait_for_function("document.querySelector('#old').contentDocument.querySelector('#petersen')!==null || document.querySelector('#old').contentDocument.querySelector('#grid svg')!==null")
 assert not errors,errors
 b.close()
print('All six panels, 8400 index returns, permutation controls, budgets, mobile, download and nested lab passed')
