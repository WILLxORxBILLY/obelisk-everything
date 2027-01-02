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
        assert page.locator("svg").count()==6
        if len(sys.argv)>1:page.screenshot(path=sys.argv[1]+str(w)+'.png',full_page=True)
        assert '0 errors' in page.inner_text('#one')
        page.click('#bad')
        assert '96 errors' in page.inner_text('#one')
        assert '64 / 120' in page.inner_text('#two')
        page.check('#fix')
        assert '0 / 256' in page.inner_text('#two')
        page.locator('#tests5').press('Space')
        assert 'no bypass' in page.inner_text('#three')
        assert 'pair collides' in page.inner_text('#four')
        page.click('#full')
        assert '109 / 109' in page.inner_text('#four')
        assert page.evaluate("""() => {
           for(let j=0;j<38;j++){
             $('map').value=j
             for(let inv of [true,false]){
                $('inverse').checked=inv;geometry()
                if(!((census.words[j]^census.words[secret])===(inv?4095:0)))return false
             }
             for(let f of [true,false]){
                $('fixed').checked=f;heard=f?7:6;identify()
                if(!$('six').textContent.endsWith('identified map '+(j+1)))return false
             }
           }
           for(let [s,p,e] of orders.samples){
             $('order').value=s;trace()
             if(!$('one').textContent.endsWith(' '+e+' errors'))return false
           }
           for(let k=0;k<136;k++){
             $('err').value=k;plane()
             if(!$('two').textContent.includes('0 / 256'))return false
           }
           for(let k=0;k<64;k++){
             toggles('tests',6,k);syndrome()
             if($('three').textContent.includes('no bypass')!==(k===63))return false
           }
           for(let k=1;k<128;k++){
             menu(k)
             if(!$('four').textContent.includes('· '+data.hist[4][k]+' / 109'))return false
           }
           return true}""")
        page.click('#reset')
        for btn,slider,value in [('play','tick',8),('scan','r',3)]:
            page.click('#'+btn)
            page.wait_for_function(f"document.querySelector('#{slider}').value!='{value}'",timeout=4000)
            page.click('#'+btn)
        page.click('#reset')
        print(w,'px. 38 maps, both menus and inverses, six sweep orders, 136 repairs, 64 calibration menus, 127 nonempty hit menus, animations and reset passed')
    assert not errors,errors
    b.close()
