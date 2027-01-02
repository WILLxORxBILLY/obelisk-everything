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
        assert 'Conflict' in page.inner_text('#one')
        page.select_option('#fault','3')
        assert 'Agree' in page.inner_text('#one') and '· 0 conflicts' not in page.inner_text('#one')
        page.select_option('#fault','0')
        assert '· 0 conflicts' in page.inner_text('#one')
        assert 'collision' in page.inner_text('#two')
        page.check('#keep')
        assert 'inverse identified' in page.inner_text('#two')
        page.fill('#cut','1')
        assert 'reads 0 / 1' in page.inner_text('#two')
        assert '0.107763' in page.inner_text('#three')
        assert '1,705,248' in page.inner_text('#four')
        page.select_option('#site','0')
        page.uncheck('#target')
        assert page.locator('#slots circle').count()==0
        page.fill('#depth','0')
        assert '23 → 25' in page.inner_text('#three') and 'total 250' in page.inner_text('#four')
        for i in range(8):
            page.select_option('#mark',str(i))
            assert 'NaN' not in page.inner_text('#three')
        page.click('#reset')
        for btn,slider,value in [('play','depth',12),('step','cut',2)]:
            page.click('#'+btn)
            page.wait_for_function(f"document.querySelector('#{slider}').value!='{value}'",timeout=4000)
            page.click('#'+btn)
        page.click('#reset')
        print(w,'px. Triple conflicts, actor loss, marked responses, internal labels, both animations and reset passed')
    assert not errors,errors
    b.close()
