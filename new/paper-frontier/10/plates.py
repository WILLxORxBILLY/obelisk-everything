from pathlib import Path
import contextlib,io,json,shutil,sys,xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path.cwd()))
data=json.loads(Path('evidence.json').read_text())
data['panels']=json.loads(Path('panels.json').read_text())
doc=Path('template.html').read_text().replace('__DATA__',json.dumps(data))
Path('atlas.html').write_text(doc)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1100,'height':940})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(doc)
    assert not errors,errors
    for name in ['wire','product','cuts','petals','price','info','receipt']:
        svg=pg.locator('#'+name).inner_html()
        ET.fromstring(svg)
        with pg.expect_download() as dl:pg.evaluate('save("'+name+'")')
        assert dl.value.path().read_text()==svg
        Path(name+'.svg').write_text(svg+'\n')
    pg.set_viewport_size({'width':360,'height':730})
    assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    print(pg.evaluate("""()=>{
      let counts=[0,0,0,0,0,0,0]
      function ck(v){if(!v)throw Error('failed '+counts)}
      function fit(){ck([...document.querySelectorAll('svg text')].every(t=>{let q=t.getBBox();return q.x>=0&&q.y>=0&&q.x+q.width<=940&&q.y+q.height<=432}))}
      fit()
      for(let i of ten)for(let j of ten){$('left').value=i;$('right').value=j;ck(wire().some(Boolean)==(i!=j));counts[0]++}
      for(let i=0;i<5;i++){
        $('list').selectedIndex=i;$('x').value=5;$('y').value=8
        let [z,w]=product();ck(z==T.block.models[i].first&&w==T.block.models[i].again)
        for(let j=0;j<64;j++){$('x').value=j;let [a,b]=product();ck(i>2||a==b);counts[1]++}
      }
      for(let i=6;i<=8;i++){
        $('rank').value=i;preset(1);ck(cuts()==0)
        for(let k of [...tests]){toggle(k);ck(cuts()>0);toggle(k);counts[2]++}
        preset(0);ck(cuts()==T.panels[i-6].obstructions)
      }
      for(let r of [3,5,7,9])for(let j=0;j<3;j++)for(let k=0;k<3;k++){
        $('length').value=r;$('mode').selectedIndex=j;$('seed').selectedIndex=k
        ck(petals()==(j==2?0:2));counts[3]++
      }
      for(let i=0;i<=12;i++)for(let j=0;j<=28;j++){
        $('tax').value=i;$('fine').value=j/4;ck(price()==Math.min(i,j/2));counts[4]++
      }
      for(let i=0;i<=100;i++){$('theta').value=i;ck((info()>0)==(i!=50));counts[5]++}
      for(let i=2;i<=16;i++)for(let j=0;j<=50;j++){ $("labels").value=i;$("error").value=j;let [a,b,c]=receipt();ck(a<=b+1e-10&&b<=c+1e-10);counts[6]++}
      fit();return counts
    }"""))
    assert not errors,errors
    b.close()
