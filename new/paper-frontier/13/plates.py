from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
import json,shutil,sys,lzma
sys.path.insert(0,str(Path(__file__).resolve().parent))
data=[json.load(open(f+'.json'))for f in ('contact','words','prices')]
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
    for name in ['price','marks','holds']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    assert page.evaluate("""()=>{
        function set(id,k){$(id).value=k;$(id).dispatchEvent(new Event('input'))}
        for(let i=0;i<2;i++){
            set('rank',i)
            for(let j=0;j<18;j++){
                set('mask',j)
                if(!$('marks').textContent.includes('Rank '+(6+i*2)))return false
            }
        }
        for(let i=0;i<12;i++){
            set('vis',i)
            for(let j=0;j<12;j++){
                set('last',j)
                if(!$('holds').textContent.includes('Same visit    '+C.lag.table[j][Math.min(i,j)][2][0]+' /'))return false
            }
        }
        for(let i=0;i<9;i++){
            set('lag',i)
            for(let j=0;j<8;j++){
                set('stock',j)
                for(let d=0;d<3;d++){
                    set('duty',d)
                    let h=P.curves[j][i],m=Math.floor(h.length/3),a=[1,16,64][d]
                    let b=Math.ceil(Math.log2(m*a));set('bits',b)
                    if(!$('price').textContent.includes(pct(h[(2**b)/a-m])))return false
                }
            }
        }
        return true
    }""")
    fits()
    page.set_viewport_size({'width':375,'height':780})
    assert page.evaluate("document.body.scrollWidth<=375")
    browser.close()
print('3 SVG exports, 36 chart views, 144 schedules and 216 price settings passed.')
