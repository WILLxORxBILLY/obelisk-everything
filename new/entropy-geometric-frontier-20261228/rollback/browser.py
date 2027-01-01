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
        assert '42671/42840' in txt('cross')
        photo('wire');click('all');photo('root')
        click('eq');assert '0.500000' in txt('stats')
        sel('view',1);assert 'retained' in txt('cross')
        click('seven');assert '36/49' in txt('cross')
        click('six');slide('phase',511);click('inspect');photo('undo')
        click('back');assert 'Undo returns E' in txt('edge')
        click('back');assert p.is_enabled('#callE');click('callE')
        sel('fault',1);assert 'W⁻¹' in txt('live')
        click('begin');assert p.is_disabled('#back')
        click('finish')
        assert p.evaluate("""()=>{
          let seen=new Set()
          for(let w of words){
            showWord(w,9)
            for(let n=9;n>=0;n--){
              let u=w.slice(0,n);seen.add(u)
              if(val('depthU')!=n||get('word').slice(0,n)!=u)return -1
              if(n)$('back').click()
            }
          }return seen.size
        }""")==231
        click('plan');assert '19981303/39536640' in txt('cross')
        photo('peak');click('pell');slide('loss',0);slide('split',0)
        slide('laps',512);assert 'NaN' not in txt('peak')
        assert '0.500000' in txt('growstats');photo('time');click('m6');sel('net',12)
        assert "120" in txt("rcost");photo("tokens");slide("distinct",25);assert "17295967" in txt("ropt");slide("distinct",512);assert "1536" in txt("rcost")
        assert p.locator('details').count()==11
        p.locator('summary').last.click()
        assert p.evaluate('Array.from(document.images).every(i=>i.naturalWidth>0)')
        assert p.evaluate("document.documentElement.scrollWidth")<=width
        assert not errs,errs
        print('Offline',width,'ten cuts, full 231-node undo, counted shell, joint optimum, service orders and plates verified')
        p.close()
    b.close()
