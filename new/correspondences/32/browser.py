from playwright.sync_api import sync_playwright
import shutil,sys
from pathlib import Path
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport=dict(width=1220,height=940));errors=[]
    p.on('pageerror',lambda e:errors.append(e))
    p.set_content(Path('Atlas.html').read_text())
    assert p.evaluate("""()=>data.every(row=>row.slice(2).every(s=>{
    const q=decode(s,s.length); return q.ne===6&&q.out.length===2&&q.out.every(v=>v===row[1])&&q.A.every(x=>x[1]===0)
    }))""")
    if len(sys.argv)>1:
        p.screenshot(path=sys.argv[1]+'.png')
        p.locator('svg').screenshot(path=sys.argv[1]+'-plate.png')
    p.locator('#publish').click();assert p.evaluate('n===132')
    before=p.locator('#grid').inner_html()
    p.locator('#body').select_option(index=1)
    assert before==p.locator('#grid').inner_html()
    assert 'Substitution' in p.locator('#binding').inner_text()
    p.set_viewport_size(dict(width=390,height=830))
    p.locator('#mode').select_option(index=1);p.locator('#winner').select_option(index=1)
    p.locator('#start').click();p.locator('#sample').click()
    p.locator('#publish').click();assert p.evaluate('n===81')
    p.locator('#publish').click();assert p.evaluate('n===165')
    assert p.evaluate('document.documentElement.scrollWidth<=390')
    assert not errors,errors
    b.close()
print("PASS 112 two-lap paths, spare, desktop and mobile controls")
