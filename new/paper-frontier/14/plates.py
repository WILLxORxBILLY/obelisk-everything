from pathlib import Path
import contextlib,io,json,shutil,sys,xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path.cwd()))
data={k:json.loads(Path(k+'.json').read_text()) for k in ['sharp','triangle']}
doc=Path('template.html').read_text().replace('__DATA__',json.dumps(data))
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    for name in ['map','law','local','sectors','child','ring']:
        svg=pg.locator('#'+name).inner_html()
        ET.fromstring(svg)
        with pg.expect_download() as dl:pg.evaluate('save("'+name+'")')
        assert dl.value.path().read_text()==svg
        Path(name+'.svg').write_text(svg+'\n')
    pg.set_viewport_size({'width':360,'height':730})
    assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    print(pg.evaluate("""()=>{
      let counts=[0,0,0,0,0]
      const ck=x=>{if(!x)throw Error(counts.join())}
      for(let [d,m] of T.sharp.rows){$('dim').value=d/2;ck(law()==m);counts[0]++}
      orbs.forEach(([m,h,r,c,w],i)=>{
        $('row').selectedIndex=i;local()
        for(let j=0;j<=w.length;j++){
          $('step').value=j;let d=local()
          ck(sum(Object.values(d).map(x=>x*x))==2**j)
          if(w&&j==w.length)ck(Object.keys(d).length==1&&d[0]==-(2**(j/2)))
          counts[1]++}})
      for(let t=1;t<=7;t++)for(let f=0;f<2;f++){
        $('blocks').value=t;$('flip').selectedIndex=f;sectors()
        for(let a=0;a<=t;a++){$('access').value=a;ck(sectors()==2**Math.min(a,t-1));counts[2]++}}
      for(let i=0;i<8;i++){
        $('orient').selectedIndex=i&1;$('fault').selectedIndex=(i>>1)&1;$('view').selectedIndex=i>>2
        ck(child()===(i>3?null:(i^(i>>1))&1));counts[3]++}
      for(let n=3;n<=9;n+=2){
        $('length').selectedIndex=(n-3)/2;ring();let c=0
        for(let h=0;h<1<<n;h++){
          $('pattern').value=h;c+=ring();$('visit').value=n;ring();counts[4]++}
        ck(c==(1<<(n-1))-1)}
      return counts
    }"""))
    assert not errors,errors
    b.close()
