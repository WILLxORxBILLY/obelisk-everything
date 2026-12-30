"""Optional offline UI regression. Set PREVIEW=1 to keep the two screenshots."""
import os
import shutil
from pathlib import Path
from playwright.sync_api import sync_playwright

with sync_playwright() as app:
    browser=app.chromium.launch(executable_path=shutil.which("chromium"),headless=True)
    print("Chromium",browser.version)
    page=browser.new_page(viewport={"width":1280,"height":1000},offline=True)
    errors=[]
    page.on("pageerror",lambda err: errors.append(err))
    page.set_content(Path("domain.html").read_text())
    assert not errors,errors
    for i,expected in enumerate(["Residual","N · Near","B · All","Residual","Residual","B · All"]):
        button=page.locator("#examples button").nth(i)
        button.click()
        result=page.locator("#verdict").inner_text()
        state=page.locator("#type").inner_text()
        print(button.inner_text(),result,state,sep=' / ')
        assert result.startswith(expected),result
        if i==0:
            assert 'ξ = 1/200' in page.locator('#fractions').text_content()
            if os.getenv('PREVIEW'):
                page.screenshot(path="desktop.png",full_page=True)
        if i==4:
            assert "Double root" in state
            page.set_viewport_size({"width":390,"height":860})
            if os.getenv('PREVIEW'):
                page.screenshot(path="phone.png",full_page=True)
        if i==5:
            assert "Quadruple zero" in state
        assert page.evaluate("document.documentElement.scrollWidth<=innerWidth")
    print("Checked slider combinations",page.evaluate("""()=>{
      let count=0;
      for(const t0 of [-2247,0,3660])for(const t1 of [-2000,0,3100])
        for(const w0 of [0,5000,10000])for(const x0 of [0,1,10200])
          for(const s of [0,1,10000]){
             [t0,w0,x0,t1,10000-w0,10200-x0,s].forEach((v,j)=>$(ids[j]).value=v);
             render();count++;
          }
      return count;
    }"""))
    assert not errors,errors
    browser.close()
