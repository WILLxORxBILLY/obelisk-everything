from playwright.sync_api import sync_playwright
from pathlib import Path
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
        assert '4 active' in page.inner_text('#active')
        page.check('#dup')
        assert '1 incorrect' in page.inner_text('#active')
        page.uncheck('#motion')
        assert '1.660196 − 0 = 1.660196' in page.inner_text('#ratio')
        page.select_option('#ell','0')
        assert '0.917905' in page.inner_text('#ratio')
        page.select_option('#degree','3')
        page.locator('#size').press('End')
        assert '3.6193e-26' in page.inner_text('#err')
        page.locator('#loss').press('Home')
        assert 'limit 0.0000' in page.inner_text('#dist')
        for btn,slider,value in [('scan','cut',2),('refine','size',16)]:
            page.click('#'+btn)
            page.wait_for_function(f"document.querySelector('#{slider}').value!='{value}'")
            page.click('#'+btn)
        page.click('#reset')
        assert not page.locator('#dup').is_checked()
        print(w,'px. Native fault, motion, block size, correction, attenuation, both animations, reset passed')
    assert not errors,errors
    b.close()
