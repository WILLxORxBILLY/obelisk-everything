"""Offline interaction, exact label and responsive layout checks."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from fractions import Fraction as F
import sys
import shutil
with sync_playwright() as pt:
    b=pt.chromium.launch(executable_path=shutil.which("chromium"))
    page=b.new_page(viewport={'width':1160,'height':820},offline=True)
    errors=[]
    page.on("pageerror",lambda e: errors.append(e))
    page.set_content(Path('atlas/index.html').read_text())
    assert not errors,errors
    assert page.locator(".plate svg").count()==5
    def snap(name,section=None):
        if len(sys.argv)>1:
            el=page.locator(section) if section else page
            el.screenshot(path=str(Path(sys.argv[1])/(name+'.png')))
    snap("start")
    snap("cell","#geometry")
    for i in range(97):
        page.locator('#mass').fill(str(i))
        assert F(page.locator('#postn').inner_text())==F(i,96)
        assert F(page.locator('#lamn').inner_text())==18*(F(i,288)-F(1,6))**2
        assert F(page.locator('#gaten').inner_text())==F(i,288)
        assert sum(F(x) for x in page.locator('td').all_inner_texts())==1
    page.get_by_text("Minus",exact=True).click()
    page.locator('#fold').click()
    snap("folded","#geometry")
    assert page.locator('#postn').inner_text()=='1/4'
    page.locator('#rotate').fill("120")
    page.get_by_text("Independent",exact=True).click()
    assert page.locator('#lamn').inner_text()=='0'
    snap("control",".plate:nth-of-type(1)")
    page.set_viewport_size({'width':390,'height':844})
    assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    snap("small","#geometry")
    assert not errors,errors
    print("PASS",b.version,"offline, 97 settings, 5 inline plates, both charts, 390px and 1160px")
    b.close()
