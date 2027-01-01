"""Build and verify the self-contained viewer and publication plates."""
import sys,shutil
from pathlib import Path
from base64 import b64encode
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
html=Path('studio.html').read_text().replace('INSERTJOINT',Path('joint.json').read_text()).replace('OLDERLAB',b64encode(Path('../15/Lab.html').read_bytes()).decode())
import json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from joint import b
tab=json.loads(Path('../15/state.json').read_text())[2]['table']
addresses=json.loads(Path('../15/data.json').read_text())['charts'][4]['side']
M={}
for ((i,j),r),(x,y,k) in zip(addresses,tab):
    z=M.setdefault(f'{i}-{j}',[x,y,0])
    assert z[:2]==[x,y]
    z[2]|=k<<r
datum=dict(edges=M,B=[sum(b(8,1<<j,1<<l)<<l for l in range(8))for j in range(8)])
html=html.replace('FOLDPROGRAM',Path('fold.js').read_text()).replace('INSERTFOLD',json.dumps(datum))
Path('Lab.html').write_text(html)
with sync_playwright() as w:
 b=w.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--disable-webgl'])
 p=b.new_page(viewport={'width':1180,'height':900})
 p.set_default_timeout(6000)
 errors=[]
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(html)
 assert not errors,errors
 for ident,name in [('j','Junction'),('r','Routes'),('h','Triangles'),('fold','Fold')]:
    Path(name+'.svg').write_text(p.locator('#'+ident).inner_html()+'\n')
    p.locator('#'+ident).screenshot(path=out/(name+'.png'))
 assert p.evaluate("""()=>D.letters.every(X=>faces(X.length).every(f=>[0,1,2,3].every(h=>{
    let u=compute(pair(X,f),h,false)[4];return u[1]===h&&u[2]===1})))""")
 assert 'Failed order' in p.inner_text('#fold') and 'Profile 222' in p.inner_text('#outf')
 assert p.evaluate("""()=>{let n=0;for(let t=0;t<256;t++)for(let [a,b,c,d] of selectFaces(t))for(let q=0;q<4;q++){
 let V=[t,profile(t),q,0],X=folded([c,d],folded([a,b],V,1),1),Y=folded([a,b],folded([c,d],V,1),1);
 if(X[2]!==Y[2]||X[3]===Y[3]||X[1]!==profile(X[0]))return false;n++}return n===53760}""")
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
