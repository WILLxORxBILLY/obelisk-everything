from pathlib import Path
import shutil,sys
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
with sync_playwright() as p:
 for gl in [True,False]:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader']+([]if gl else ['--disable-webgl']))
    page=b.new_page(viewport=dict(width=1380,height=1020),device_scale_factor=1)
    err=[]
    page.on('pageerror',lambda e:err.append(str(e)))
    page.set_content(Path('Atlas.html').read_text())
    page.wait_for_timeout(500)
    print(page.evaluate("document.body.dataset.ready"),err,flush=True)
    assert not err
    page.screenshot(path=out/('gl.png' if gl else 'soft.png'),full_page=True)
    if gl:
        Path('Petersen.svg').write_text(page.locator('#petersen').inner_html()+'\n')
        assert page.locator('[data-pair]').count()==15
        page.locator('[data-pair="6"]').evaluate("e=>e.dispatchEvent(new MouseEvent('click',{bubbles:true}))")
        assert '227 and 32' in page.locator('#pair').text_content()
        page.locator('[data-j="12"]').click()
        for i in range(5):
            page.select_option('#plan',index=i)
            if i:assert '512 / 512' in page.locator('#hist').text_content()
        with page.expect_download() as d:page.click('#save')
        assert d.value.path().stat().st_size>10000
        page.click('#base');page.locator('#space').screenshot(path=out/'base.png')
        page.click('#front');page.locator('#space').screenshot(path=out/'front.png')
    else:
        assert page.evaluate("""()=>{
         const set=(x,i)=>{let p=document.getElementById(x);p.selectedIndex=i;p.dispatchEvent(new Event('change'))}
         for(let i=0;i<3;i++){
          set('chart',i)
          for(let j=0;j<4;j++){
           set('mode',j)
           for(let l=0;l<15;l++){
            document.querySelectorAll('#matrix button')[l].click()
            if(document.querySelectorAll('.yes').length!==(j?15:14))return false
            document.querySelector('#sides button').click()
            if(document.querySelectorAll('.yes').length%2!==Number(j>0))return false
            document.querySelector('#reset').click()
            for(let m=0;m<4;m++)document.querySelector('#walk').click()
           }
          }
         }
         return true
        }""")
    page.set_viewport_size(dict(width=375,height=792))
    page.click('#arm');page.click('#shadow');page.click('#seed')
    assert '3' in page.locator('#status').text_content()
    print(page.evaluate('document.body.scrollWidth'),err)
    assert page.evaluate('document.body.scrollWidth<=375')
    page.click('#old summary')
    page.frame_locator('iframe').locator('#price svg').wait_for()
    page.evaluate('window.scrollTo(0,0)')
    page.screenshot(path=out/'narrow.png')
    assert not err
    b.close()
