from pathlib import Path
import contextlib,io,json,shutil,sys,xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path.cwd()))
data={k:json.loads(Path(k+'.json').read_text()) for k in ['trees','find','extra']}
doc=Path('template.html').read_text().replace('__DATA__',json.dumps(data))
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    for name in ['map','tree','scale','scalar','probe','ring']:
        svg=pg.locator('#'+name).inner_html()
        ET.fromstring(svg)
        with pg.expect_download() as dl:pg.evaluate('save("'+name+'")')
        assert dl.value.path().read_text()==svg
        Path(name+'.svg').write_text(svg+'\n')
    pg.set_viewport_size({'width':360,'height':730})
    assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    print(pg.evaluate("""()=>{
      let count=0,ck=x=>{if(!x)throw Error("control "+count);count++}
      names.forEach((name,i)=>{
        $('graph').selectedIndex=i;tree()
        for(let [p,v] of Object.entries(T.trees[name].layers)){
          $('layer').value=p;tree()
          for(let j=1;j<=v.length;j++){
            $('index').value=j;tree();$('time').value=100
            let [l,t,k,a,closed]=tree();ck(k===a&&closed&&l==t)
          }
        }
      })
      for(let n=4;n<=80;n++){
        $('size').value=n
        for(let u=0;u<=1;u++){
          $('unit').selectedIndex=u
          let [a,b]=scale();ck(a<=b&&b==(u?4*n-8:(n-3)**3+5*(n-3)**2+10*(n-3)))
        }
      }
      for(let u=0;u<2;u++){
        $('mode').selectedIndex=u
        const m=u?10:32
        ck(new Set(seq(m).map(i=>{$(u?'pick':'mix').value=i;return probes()})).size===m)
      }
      for(let n=3;n<=13;n+=2){
        $('order').value=n;ring()
        for(let j=1;j<n;j++){
          $('other').value=j;$('tick').value=100
          let [a,b,c]=ring();ck(a==2*n&&b==-2*n&&c)
        }
      }
      for(let n of [5,9]){
        $('uni').value=n;scalar();$('stage').value=100
        let [m,c]=scalar();ck(c&&m==n*(n-1)/2)
      }
      return count
    }"""))
    assert not errors,errors
    b.close()
