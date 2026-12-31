from pathlib import Path
import json,shutil,sys,xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path.cwd()))
from hull import plane
planes=[[x/1e9 for x in plane(p)[:3]] for p in json.loads(Path('planes3.json').read_text())]
receipt=json.loads(Path('coefficients.json').read_text())['cases']
doc=Path('template.html').read_text().replace('__PLANES__',json.dumps(planes)).replace('__CASES__',json.dumps(receipt))
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    for name in ['pair','slice','count']:
        svg=pg.locator('#'+name).inner_html()
        ET.fromstring(svg)
        with pg.expect_download() as dl:pg.evaluate('save("'+name+'")')
        assert dl.value.path().read_text()==svg
        Path(name+'.svg').write_text(svg+'\n')
    pg.set_viewport_size({'width':360,'height':730})
    assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    print(pg.evaluate("""()=>{
    let totals=[0,0,0]
    function chk(ok){if(!ok)throw Error("check failed "+totals)}
    function fit(){chk([...document.querySelectorAll('svg text')].every(t=>{let q=t.getBBox();return q.x>=0&&q.y>=0&&q.x+q.width<=940&&q.y+q.height<=432}))}
    fit()
    for(let i=1;i<=20;i++)for(let j=1;j<=i;j++)for(let l=0;l<=j;l++){
       let x=[i,j,l],[u,v,w]=values(x)
       chk(u<=v+1e-9&&v<=w+1e-9)
       for(let t=0;t<6;t++){let [q,y,h,m]=mix(x,t)
       chk(Math.abs(price(m[0]?m:m.slice().sort((a,b)=>b-a))-1)<1e-7&&Math.abs(q*q-dot(h,m))<1e-7)}
       totals[0]++}
    for(let i=0;i<=1;i++)for(let j=0;j<=26;j++){
       $('align').selectedIndex=i;$('cuts').value=j;let [u,v]=slice()
       chk(u+1e-8>=v&&(i==0)==(v>19));fit();totals[1]++}
    for(let n of [3,4,5]){$('n').value=n;size()
      for(let opt of $('r').options)for(let k=1;k<=n;k++){
        $('r').value=opt.value;$('k').value=k;let [a,z]=count();chk(a<=z&&a>0&&a<4.473);fit();totals[2]++}}
    return totals}"""))
    assert not errors,errors
    b.close()
