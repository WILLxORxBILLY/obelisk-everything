from playwright.sync_api import sync_playwright
from pathlib import Path
import os
with sync_playwright() as w:
    b=w.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    p=b.new_page(offline=True)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    ev=p.evaluate
    assert not errors,errors
    assert ev('''()=>D.drift.tests.every(([x,y],j)=>{
       el("x").value=x;el("y").value=y;let [H,n,m]=showPair();
       return H.length===1 && H[0]===j && product(D.drift.frames[j],x,y)===(x&y)
    })''')
    p.locator('#single').click()
    assert ev('showPair()[2]')==0
    for width in (320,390,760,1160):
        p.set_viewport_size({'width':width,'height':1050})
        for mode in ['dark','light']:
            p.emulate_media(color_scheme=mode)
            for j in range(4):
                p.locator('nav button').nth(j).click()
                if j==1:
                    p.locator('[data-step="6"]').click()
                    assert 'Frame certified' in p.locator('main').inner_text()
                elif j==2:
                    ev('''()=>{for(let i=0;i<5;i++){el("ex").value=i;el("ex").oninput();el("call").value=i;el("call").onchange()}}''')
                elif j==3:
                    ev('''()=>{for(let i=4;i<=64;i++){el("r").value=i;el("r").oninput()}}''')
                assert ev("document.documentElement.scrollWidth<=innerWidth"),(width,j)
                if width==1160 and mode=='light' and os.getenv('SNAPS'):
                    p.screenshot(path=os.getenv('SNAPS')+'/q'+str(j)+'.png',full_page=True)
    assert not errors,errors
    print('Offline Chromium',b.version,'40 witnesses, 7-step trace, 5 menus and all 61 ranks. Light/dark, 320 to 1160.')
    b.close()
