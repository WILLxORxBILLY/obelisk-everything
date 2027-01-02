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
        assert 'opposite at half' in page.inner_text('#one')
        page.locator('#step').press('End')
        assert 'same charge 1' in page.inner_text('#one')
        page.select_option('#word','12345678')
        assert 'opposite at half' in page.inner_text('#one')
        assert '32 states · 16 / 256 left grades' in page.inner_text('#two')
        page.fill('#r','0')
        assert '512 states · 256 / 256 left grades' in page.inner_text('#two')
        page.fill('#r','4')
        page.fill('#grade','15')
        assert 'allowed' in page.inner_text('#two')
        for fixed in [False,True]:
            page.set_checked('#fixed',fixed)
            assert page.evaluate("""() => {
                for(let j=0;j<109;j++){
                    $('sig').value=j;probes();$('k').value=$('k').max;probes();
                    if(!$('three').textContent.endsWith('identified '+j))return false
                }return true}""")
        page.click('#dup')
        assert '1 / 109' in page.inner_text('#four')
        page.click('#unit')
        assert 'lossless' in page.inner_text('#four')
        page.locator('#sw00').press('Enter')
        assert 'collision' in page.inner_text('#four')
        page.click('#sw00')
        assert 'lossless' in page.inner_text('#four')
        page.click('#pool')
        assert 'collision' in page.inner_text('#four')
        page.click('#reset')
        for btn,slider,value in [('play','step',5),('walk','k',4)]:
            page.click('#'+btn)
            page.wait_for_function(f"document.querySelector('#{slider}').value!='{value}'",timeout=4000)
            page.click('#'+btn)
        page.click('#reset')
        print(w,'px. Echo, subgroup, all 109 adaptive and fixed paths, mixer, keyboard, two animations and reset passed')
    assert not errors,errors
    b.close()
