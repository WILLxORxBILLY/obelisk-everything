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
        assert 'collision' in page.inner_text('#tag')
        page.select_option('#task','0')
        assert 'separated' in page.inner_text('#tag')
        page.uncheck('#erase')
        page.select_option('#task','1')
        assert 'separated' in page.inner_text('#tag')
        page.uncheck('#reveal')
        assert '8 paths' in page.inner_text('#bits')
        page.check('#reveal')
        replies=set()
        for c in (False,True):
            page.set_checked('#flip',c)
            for j in range(8):
                page.fill('#cut',str(j))
                replies.add(page.inner_text('#bits').split('reply ')[1][:4])
        assert len(replies)==16
        assert '207,251,920,759' in page.inner_text('#count')
        page.select_option('#wires','2')
        assert '3,882,372,750' in page.inner_text('#count')
        page.check('#idle')
        assert '8,590,065,664' in page.inner_text('#count')
        page.select_option('#n','8')
        assert 'first error 100.0% · opposite error 0.0%' in page.inner_text('#err')
        page.locator('#threshold').press('End')
        assert 'first error 0.0% · opposite error 100.0%' in page.inner_text('#err')
        assert 'NaN' not in page.content().split('<script>')[0]
        page.click('#reset')
        for btn,slider,value in [('play','step',8),('rotate','cut',3)]:
            page.click('#'+btn)
            page.wait_for_function(f"document.querySelector('#{slider}').value!='{value}'",timeout=4000)
            page.click('#'+btn)
        page.click('#reset')
        print(w,'px. Two disputes, all 16 calibrations, prices, idle, detector equality, two animations and reset passed')
    assert not errors,errors
    b.close()
