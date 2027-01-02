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
        assert "−2" in page.inner_text("#profile") and "-2.0000" in page.inner_text("#rates")
        page.check("#miss")
        assert float(page.locator("#rates b").last.inner_text())==0
        page.select_option("#width","3")
        assert float(page.locator("#rates b").last.inner_text()) < -1.9
        page.select_option("#state","pure")
        assert "diverges" in page.inner_text("#law")
        page.select_option("#host",index=2)
        assert "0.000" in page.inner_text("#bars")
        page.select_option("#bins","96")
        page.click("#play")
        page.wait_for_function("document.querySelector('#pos').value!='500'")
        page.click("#play")
        page.click("#refine")
        page.wait_for_function("document.querySelector('#bins').value=='16'")
        page.click("#reset")
        print(w,'px. Four panels, aperture, receipt, support, host and animations passed')
    assert not errors,errors
    b.close()
