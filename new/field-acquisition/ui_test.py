from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil

with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which("chromium"),headless=True)
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('explorer.html').read_text())
    for width in [360,768,1200]:
        page.set_viewport_size(dict(width=width,height=850))
        page.locator('details').evaluate('(el)=>el.open=true')
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        page.click('#odd')
        assert '2' in page.inner_text('#local') and '199' in page.inner_text('#local')
        page.click('#reset')
        page.click('#faults button')
        assert 'recovered' in page.inner_text('#result')
        page.locator('#faults button').nth(4).click()
        assert 'outside guarantee' in page.inner_text('#result')
        page.click('#clear')
    assert page.evaluate("""() => {
      for(let k of $('menu').options){
        $('menu').value=k.value
        for(let t=0;t<64;t++){
          s=t;a=63-t;err=0;draw()
          if ($('answer').textContent.includes('blocked')!==!!parity(a&s))return false
          for(let i=0;i<10;i++){
            err=1<<i;draw()
            if(!$('result').textContent.includes('Distance 1 · nearest state '+s+' · recovered'))return false
          }
        }
      }
      return true
    }""")
    assert not errors,errors
    print('PASS three viewports, controls and 3200 single response errors')
    browser.close()
