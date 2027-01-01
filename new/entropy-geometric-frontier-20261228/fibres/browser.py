from pathlib import Path
import os
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent/'atlas'
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    print('Chromium',b.version)
    for width in (1260,375):
        p=b.new_page(viewport={'width':width,'height':905},offline=True)
        p.set_default_timeout(4500)
        errs=[]
        p.on("pageerror",lambda err:errs.append(str(err)))
        p.on('request',lambda r:errs.append(r.url[:50]))
        p.set_content((root/"Atlas.html").read_text())
        def sel(id,k):p.select_option('#'+id,index=k)
        def txt(id):return p.locator('#'+id).inner_text()
        def slide(id,n):p.locator('#'+id).evaluate("(e,n)=>{e.value=n;e.dispatchEvent(new Event('input'))}",n)
        def click(id):p.locator('#'+id).click()
        def photo(id):
            assert not errs,errs
            if os.getenv('PROOFS'):p.locator('#'+id).screenshot(style="nav{visibility:hidden}",path=os.environ['PROOFS']+'/ui'+str(width)+id+'.png')
        assert not errs,errs
        assert '42671/42840' in txt('out')
        photo("wire");click("names");assert "1199351" in txt('out')
        sel("mode",1);sel("cut",1);assert '16/21' in txt('out')
        click("names");assert '16/21' in txt("stats")
        click("eq");assert '0.500000' in txt('stats')
        photo("root")
        for i in range(8):
            sel("mode",i);slide("phase",i*73)
            assert 'χ₅₁' in txt('pairResult')
        click("min");assert '4667639' in txt("exact")
        photo("receipt")
        click("keep");assert '42671/42840' in txt('exact')
        click("every");assert '16' in txt('cost')
        sel('flag',1);assert '1.000000' in txt('cost')
        click("mid");assert '462' in txt('lost');photo("bank")
        click("off");assert '4,546' in txt('callcost')
        click("orig");assert '72' in txt('callcost')
        click("large");assert '92,378' in txt('orders')
        click("present");assert '0 biased' in txt("readers")
        click("closed");assert '2/5' in txt('readers');photo("twists")
        photo("history")
        assert '42671/42840' in txt("cuttable")
        p.evaluate("""() => {
          for(let i=16;i<=496;i+=2){$('bill').value=i;invoice()}
          for(let h of slices.grid){$('size').value=h.N;$('occupy').max=h.N-1;$('occupy').value=h.p;bank()}
          for(let s of ['broad','flat','trade','phase'])for(let j=0;j<=9;j++){
            $('pop').value=s;$('time').value=j;atCut(true)
            for(let k=0;k<$('block').options.length;k++){$('block').value=k;atCut(false)}
          }
        }""")
        assert p.evaluate("document.body.scrollWidth<=innerWidth"),width
        assert p.locator("details img").count()==12
        p.evaluate("Promise.all(Array.from(document.images,x=>x.decode()))")
        assert not errs,errs
        p.close()
        print(width,'offline. Eight assignments, all 241 costs, all slices to 32, every completion block and 12 images')
    b.close()
