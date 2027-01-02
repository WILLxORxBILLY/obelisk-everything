from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys
assert __debug__
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which("chromium"),args=["--no-sandbox"])
    page=b.new_page()
    errors=[]
    page.on("pageerror",lambda e:errors.append(str(e)))
    page.set_content(Path(__file__).with_name("atlas.html").read_text())
    assert not errors,errors
    for w in (1280,375):
        page.set_viewport_size({"width":w,"height":1024})
        page.click("#reset")
        assert page.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert page.locator("svg").count()==4
        if len(sys.argv)>1:page.screenshot(path=sys.argv[1]+str(w)+'.png',full_page=True)
        assert 'opposite' in page.inner_text('#two')
        page.click('#both')
        assert 'all orders agree' in page.inner_text('#one')
        page.click('#partial')
        assert 'rank 4' in page.inner_text('#one')
        page.click('#p52')
        assert '0 separating' in page.inner_text('#three')
        page.click('#p53')
        assert 'different here' in page.inner_text('#three')
        page.locator('#r').press('Home')
        assert 'agree here' in page.inner_text('#three')
        page.click('#critical')
        assert 'different here' in page.inner_text('#three')
        page.click('#full')
        assert 'separates at 50' in page.inner_text('#four')
        assert page.evaluate("""() => {
          for(let i=1;i<=52;i++){
            $('P').value=i;paths()
            if($('four').textContent.includes('collision')!==(i<52))return false
          }
          for(let i=0;i<256;i++){
             mask(i>>4,i&15)
             if(!$('one').textContent.includes('rank '+(2*count((i>>4)^(i&15)))))return false
          }
          for(let p of [52,53]){
             setPeriod(p)
             for(let i=0;i<p;i++){
               $('r').value=i;phases()
               if($('three').textContent.includes('different here')!==(p===53&&i===35))return false
             }
          }
          return true}""")
        page.click('#reset')
        for btn,slider,value in [('run','t',18),('sweep','r',35)]:
            page.click('#'+btn)
            page.wait_for_function(f"document.querySelector('#{slider}').value!='{value}'",timeout=4000)
            page.click('#'+btn)
        page.click('#reset')
        print(w,'px. 256 masks, 52 path clocks, 105 joint phases, keyboard, two animations and reset passed')
    assert not errors,errors
    b.close()
