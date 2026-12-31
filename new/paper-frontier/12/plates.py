from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
import json,shutil,sys,lzma
sys.path.insert(0,str(Path(__file__).resolve().parent))
data=[json.load(open(f+'.json'))for f in ('source','atlas','optimize')]
source=Path('studio.html').read_text().replace('DATA_HERE',json.dumps(data,separators=(',',':')))
Path('lab.html').write_text(source)
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page(viewport={'width':1100,'height':900})
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(source)
    def fits():
        assert not errors,errors
        assert page.evaluate("""() => Array.from(document.querySelectorAll('svg text')).every(x=>{
          const b=x.getBBox();return b.x>=0 && b.y>=0 && b.x+b.width<=960 && b.y+b.height<=x.ownerSVGElement.viewBox.baseVal.height
        })""")
        assert 'NaN' not in page.content()
    fits()
    for name in ['price','pack','game','pools']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    assert page.evaluate("""()=>{
        let count=0
        function set(id,k){$(id).value=k;$(id).dispatchEvent(new Event('input'))}
        for(let i=0;i<4;i++){
           set('duty',i)
           for(let a of L[K[i]]){
              set('budget',a.price)
              if(!$('price').textContent.includes(pct(a.prob)))return false
              count++
           }
        }
        for(let i=0;i<2;i++) {
          set('rank',i);set('bank',i)
          for(let j=0;j<9;j++) {
            set('tap',j)
            let m=A.W[0][i][j].m
            for(let n of [1,m,2*m,3*m,4*m]){
              set('cap',n)
              if(n>=m&&!$('decode').textContent.includes(pct(pass*A.W[0][i][j].curve[n-m])))return false
            }
          }
          for(let j=0;j<512;j++){
            set('phase',j)
            if(!$('pools').textContent.includes('X = '+S.phases[j]%(2**(6+i*2))+' '))return false
          }
        }
        for(let [a,b,n,v,z] of A.Z){
           set('age',a0.indexOf(a));set('precision',b0.indexOf(b));set('draw',n0.indexOf(n));set('vote',v)
           if(!$('game').textContent.includes(pct(z[3])))return false
        }
        return count
    }""")==sum(map(len,data[2].values()))
    fits()
    page.set_viewport_size({'width':375,'height':780})
    assert page.evaluate("document.body.scrollWidth<=375")
    browser.close()
print('All four SVG exports, four cost frontiers, 90 memory views, 1024 phase views and 150 channel views passed.')
