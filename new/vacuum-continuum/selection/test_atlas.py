from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys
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
        assert '−1 · exchanged' in page.inner_text('#sign')
        page.uncheck('#bit')
        assert '+1 · exchanged' in page.inner_text('#sign')
        page.check('#bit')
        page.select_option('#graph','ring')
        assert '−1 · exchanged' in page.inner_text('#sign')
        page.select_option('#graph','path')
        assert '+1 · same order' in page.inner_text('#sign')
        assert '2772253587770036232873984' in page.inner_text('#score')
        page.check('#miss')
        assert '1/9' in page.inner_text('#score')
        page.select_option('#n','16')
        page.locator('#alpha').press('End')
        page.locator('#precision').press('End')
        page.check('#reverse')
        assert 'n = 16 · r = 7 · remove' in page.inner_text('#bound')
        assert 'm = 159' in page.inner_text('#dist')
        assert 'NaN' not in page.content().split('<script>')[0]
        for btn,slider,value in [('play','step',6),('refine','depth',8)]:
            page.click('#'+btn)
            page.wait_for_function(f"document.querySelector('#{slider}').value!='{value}'")
            page.click('#'+btn)
        page.click('#reset')
        print(w,'px. Exchange, transport, stutter, precision, depth, reverse, two animations and reset passed')
    assert not errors,errors
    b.close()
