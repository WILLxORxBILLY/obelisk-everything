from pathlib import Path
import shutil,sys,json
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    pg=browser.new_page(viewport={'width':1410,'height':1100},device_scale_factor=1.5)
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(Path('atlas.html').read_text())
    assert not errors,errors
    assert pg.evaluate('verify.gl')
    def image(key,name):
        pg.locator('#'+key).screenshot(path=out/(name+'.png'))
    def vector(key,name):
        (out/(name+'.svg')).write_text(pg.locator('#'+key).inner_html()+'\n')
    pg.screenshot(path=out/'desktop.png')
    image('stage','volume')
    vector('front','frontier');vector('snap','sectionA');vector('scale','scaling')
    image('rail','transport')
    for j in range(2):
        pg.select_option('#case',str(j))
        if j:vector('snap','sectionB')
        pg.evaluate("""() =>{for(let i=0;i<=75;i++){const t=document.getElementById('time');t.value=i;t.dispatchEvent(new Event('input'))}}""")
        pg.click('#off');assert 'Off orbit' in pg.inner_text('#status')
        pg.click('#live');assert 'mask 0' in pg.inner_text('#status')
    for i in range(17):
        pg.select_option('#size',str(i))
        assert pg.evaluate('verify.phi')==(4*i+1)*(4*i+2)//2
    for k in ['top','side','reset']:pg.click('#'+k)
    pg.select_option('#row','4')
    for k in ['download','csv','png']:
        with pg.expect_download() as dl:pg.click('#'+k)
        assert dl.value.path().stat().st_size>500
    pg.set_viewport_size({'width':389,'height':850})
    pg.evaluate('scrollTo(0,0)')
    pg.screenshot(path=out/'mobile.png')
    assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    browser.close()
print('152 prefix slices, 17 path words, downloads and mobile width passed')
