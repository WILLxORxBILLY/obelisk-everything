"""Rebuild the shift plate and check the linked views and all plotted cells."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import sys,json,hashlib
def emit(name,b):
    p=Path(name)
    if '--write' in sys.argv:p.write_bytes(b)
    assert b==p.read_bytes()
    print(name,len(b),hashlib.sha256(b).hexdigest())
data=json.loads(Path('../probes/rigid.json').read_text())
s=Path('shift-template.html').read_text().replace('__CSS__',Path('page.html').read_text().split('<style>')[1].split('</style>')[0]).replace('__DATA__',json.dumps(data,separators=(',',':')))
emit('shifts.html',s.encode())
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=browser.new_page(viewport={'width':1200,'height':960})
    e=[]
    p.on('pageerror',lambda error:e.append(str(error)))
    p.set_content(s)
    ev=p.evaluate
    assert ev('D')==data
    emit('shifts.png',p.screenshot(full_page=True))
    assert ev("""M.every((m,i)=>{
        let j=4*((8*(i>>7)+4)*1024+8*(i%128)+4)
        return paint[m].slice(1)===Array.from(base.data.slice(j,j+3),x=>x.toString(16).padStart(2,'0')).join('')
    })""")
    for width in [1200,925,850,720,390,320]:
        p.set_viewport_size({'width':width,'height':810})
        for i,m in enumerate([1,7,11,13,15]):
            p.locator('#keys button').nth(i).click()
            assert ev('M[h]')==m
            assert ev("document.documentElement.scrollWidth<=innerWidth")
            for b in p.locator('#pairs button').all():
                b.click()
                assert ev("Array.from(document.querySelectorAll('#raw td:first-child'),v=>Number(v.textContent)).reduce((x,y)=>x^y)===h")
    ev('show(0)')
    for b in p.locator('#pick button').all():b.click()
    assert ev('h')==16383
    p.locator('#num').fill('1234')
    p.locator('#num').press('Enter')
    assert ev('h')==1234
    p.locator('#next').click()
    assert ev('h')==1235
    p.locator('#prev').click()
    p.locator('#plot').click()
    assert ev('h')!=1234
    assert not e,e
    browser.close()
print('PASS every mask pixel, all 5 classes and their witnesses at 6 widths, all bit toggles, numeric and chart controls')
