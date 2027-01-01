from pathlib import Path
from base64 import b64encode
from playwright.sync_api import sync_playwright
import shutil,sys
html=Path('studio.html').read_text().replace('INSERTDATA',Path('data.json').read_text()).replace('INSERTSTATE',Path('state.json').read_text()).replace('ATLAS64',b64encode(Path('../14/Atlas.html').read_bytes()).decode())
Path('Lab.html').write_text(html)
out=Path(sys.argv[1])
with sync_playwright() as w:
 b=w.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--disable-webgl'])
 p=b.new_page(viewport={'width':1180,'height':900})
 p.set_default_timeout(4000)
 errors=[]
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(html)
 assert not errors,errors
 def plate(id,name):
    Path(name+'.svg').write_text(p.locator('#'+id).inner_html()+'\n')
    p.locator('#'+id).screenshot(path=out/(name+'.png'))
 p.select_option('#mode','2');plate('grid','Controller');plate('late','Switch');plate('mem','Record')
 for n in [6,8,9]:
    p.select_option('#n',str(n))
    for m in [1,0,2]:
        p.select_option('#mode',str(m))
        assert ('returns is −' in p.inner_text('#explain'))==bool(m)
        if m==2:
            assert '9 / 9' in p.inner_text('#grid')
            p.locator('[data-flip]').first.click()
            assert '7 / 9' in p.inner_text('#grid')
            p.click('#fix')
 for i in range(4,10):
    p.select_option('#size',str(i));p.click('#hard')
    assert 'Read ' in p.inner_text('#list')
 for id,k in [('safe',14),('cap',116),('mid',68)]:
    p.click('#'+id)
    for i in range(5):
        p.locator('[data-choose="'+str(i)+'"]').first.click()
        assert 'Minimum '+str(k)+' early' in p.inner_text('#plan')
 with p.expect_download() as d:p.click('[data-save=grid]')
 assert d.value.path().stat().st_size>3000
 p.set_viewport_size({'width':380,'height':820})
 assert p.evaluate('document.documentElement.scrollWidth<=380')
 p.click('#prior summary')
 p.wait_for_function("document.querySelector('#old').contentDocument.querySelector('#petersen svg')!==null")
 assert not errors,errors
 b.close()
print('plates, seam toggles, branches, mobile layout, download and embedded atlas passed')
