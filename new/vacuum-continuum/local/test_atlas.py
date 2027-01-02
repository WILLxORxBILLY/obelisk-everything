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
        assert 'period 4' in page.inner_text('#one')
        page.select_option('#actor','1')
        assert 'period 1' in page.inner_text('#one')
        page.check('#left')
        page.select_option('#word','1234')
        page.locator('#turn').press('End')
        assert 'period 4' in page.inner_text('#one')
        assert '2,068,468,024' in page.inner_text('#two')
        page.locator('#h').press('End')
        assert '207,251,920,759' in page.inner_text('#two')
        page.fill('#k','0')
        assert '0 bits' in page.inner_text('#two')
        assert page.evaluate("""() => {
          for(let i=1;i<=51;i++){
            $('which').value=i;$('which').oninput()
            if(!$('four').textContent.includes('1 of 51'))return false
            $('pass').value=Math.floor((i-1)/3);witness()
            if(!$('four').textContent.includes('collision'))return false
          }
          for(let d=1;d<=8;d++){
            $('d').value=d;price();$('h').value=d-1;$('k').value=Math.ceil(17/d);price()
            if(!$('two').textContent.includes('38 bits'))return false
          }
          return true}""")
        page.click('#reset')
        for btn,slider,value in [('play','pass',17),('cycle','turn',2)]:
            page.click('#'+btn)
            page.wait_for_function(f"document.querySelector('#{slider}').value!='{value}'",timeout=4000)
            page.click('#'+btn)
        page.click('#reset')
        print(w,'px. 51 witnesses, eight lag thresholds, word directions, keyboard, animations and reset passed')
    assert not errors,errors
    b.close()
